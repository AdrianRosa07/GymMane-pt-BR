import 'dart:async';
import 'dart:convert';
import 'dart:io';

import '../models/nutrition.dart';
import 'meal_ai.dart';

const openFoodFactsName = 'Open Food Facts';
const openFoodFactsUrl = 'https://world.openfoodfacts.org';
const _userAgent = 'Repforja/2.5.6 (https://github.com/AdrianRosa07/Repforja)';

String? normalizeFoodBarcode(String raw) {
  final code = raw.trim();
  if (!RegExp(r'^(?:[0-9]{8}|[0-9]{12,14})$').hasMatch(code)) return null;
  // UPC-A and its zero-prefixed EAN representation identify the same item.
  if (code.length == 13 && code.startsWith('0')) return code.substring(1);
  return code;
}

enum FoodBarcodeStatus { cached, found, manual, notFound, unavailable }

typedef FoodBarcodeResult = ({FoodBarcodeStatus status, AiFoodPick? pick, FoodItem? saved});

class FoodBarcodeLookup {
  FoodBarcodeLookup({Future<Object?> Function(Uri uri)? fetch}) : _fetch = fetch ?? _getProduct;

  final Future<Object?> Function(Uri uri) _fetch;

  Future<FoodBarcodeResult> lookup(
    String code, {
    required FoodItem? saved,
    required Future<bool> Function() confirmOnline,
    bool Function()? active,
  }) async {
    if (saved != null) return (status: FoodBarcodeStatus.cached, pick: null, saved: saved);
    final barcode = normalizeFoodBarcode(code);
    if (barcode == null || !await confirmOnline()) {
      return (status: FoodBarcodeStatus.manual, pick: null, saved: null);
    }
    var status = FoodBarcodeStatus.unavailable;
    for (final host in ['br.openfoodfacts.org', 'world.openfoodfacts.org']) {
      if (active?.call() == false) break;
      final uri = Uri.https(host, '/api/v2/product/$barcode.json', {
        'fields':
            'product_name,product_name_pt,serving_size,serving_quantity,serving_quantity_unit,nutriments',
      });
      try {
        final data = await _fetch(uri).timeout(const Duration(seconds: 3));
        final pick = parseOpenFoodFactsProduct(data);
        if (pick != null) return (status: FoodBarcodeStatus.found, pick: pick, saved: null);
        if (data is Map && (data['status'] == 0 || data['status'] == 1)) {
          status = FoodBarcodeStatus.notFound;
        }
      } on Exception {
        // Keep the form usable if one or both endpoints fail.
      }
    }
    return (status: status, pick: null, saved: null);
  }

  static Future<Object?> _getProduct(Uri uri) async {
    final client = HttpClient()..connectionTimeout = const Duration(seconds: 3);
    try {
      return await (() async {
        final request = await client.getUrl(uri);
        request.followRedirects = false;
        request.headers.set(HttpHeaders.userAgentHeader, _userAgent);
        request.headers.set(HttpHeaders.acceptHeader, 'application/json');
        final response = await request.close();
        if (response.statusCode != HttpStatus.ok && response.statusCode != HttpStatus.notFound) {
          throw HttpException('Open Food Facts returned ${response.statusCode}', uri: uri);
        }
        return jsonDecode(await utf8.decoder.bind(response).join());
      })().timeout(const Duration(seconds: 3));
    } finally {
      client.close(force: true);
    }
  }
}

AiFoodPick? parseOpenFoodFactsProduct(Object? response) {
  if (response is! Map || response['status'] != 1) return null;
  final product = response['product'];
  if (product is! Map) return null;
  String clean(Object? value) => value is String ? value.trim() : '';
  final localName = clean(product['product_name_pt']);
  final name = localName.isEmpty ? clean(product['product_name']) : localName;
  if (name.isEmpty) return null;

  final serving = clean(product['serving_size']);
  final size = RegExp(r'(\d+(?:[.,]\d+)?)\s*(ml|g)\b', caseSensitive: false).allMatches(serving).lastOrNull;
  final measure = clean(product['serving_quantity_unit']).toLowerCase();
  final liquid = (size?.group(2)?.toLowerCase() ?? measure) == 'ml';
  final quantity =
      _number(size?.group(1)) ??
      (const {'', 'g', 'ml'}.contains(measure) ? _number(product['serving_quantity']) : null);
  final grams = quantity != null && quantity > 0 && quantity <= 5000 ? quantity : null;
  final raw = product['nutriments'];
  final nutrients = raw is Map ? raw : const {};
  double? value(String key) {
    final per100 = _number(nutrients['${key}_100g']);
    if (per100 != null) return per100;
    final portion = _number(nutrients['${key}_serving']);
    return portion != null && grams != null ? portion * 100 / grams : null;
  }

  final kj = value('energy-kj') ?? value('energy');
  final sodium = value('sodium');
  final salt = value('salt');
  final food = AiFood(
    name: name,
    grams: grams,
    liquid: liquid,
    per100: true,
    kcal: value('energy-kcal') ?? (kj == null ? null : kj / 4.184),
    protein: value('proteins'),
    carbs: value('carbohydrates'),
    fat: value('fat'),
    fiber: value('fiber'),
    sugar: value('sugars'),
    // OFF expresses normalized sodium/salt in grams. The form uses mg.
    sodium: sodium != null ? sodium * 1000 : (salt == null ? null : salt * 400),
  );
  return AiFoodPick(food, serving: serving, liquid: liquid);
}

double? _number(Object? raw) {
  final number = raw is num ? raw.toDouble() : double.tryParse('$raw'.replaceAll(',', '.'));
  return number != null && number.isFinite && number >= 0 ? number : null;
}
