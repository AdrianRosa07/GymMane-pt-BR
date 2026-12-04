import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:barcode/barcode.dart';

import 'package:flutter_test/flutter_test.dart';
import 'package:repforja/models/nutrition.dart';
import 'package:repforja/screens/nutrition/food_barcode_camera.dart';
import 'package:repforja/services/food_barcode.dart';
import 'package:repforja/services/local_store.dart';
import 'package:repforja/state/fit_state.dart';
import 'package:shared_preferences/shared_preferences.dart';

const _code = '7891000100103';
const _label = '''
{
  "status": 1,
  "product": {
    "product_name": "Oat drink",
    "product_name_pt": "Bebida de aveia",
    "serving_size": "1 copo (200 ml)",
    "serving_quantity": 200,
    "serving_quantity_unit": "ml",
    "nutriments": {
      "energy-kcal_100g": 48,
      "proteins_100g": "1.2",
      "carbohydrates_100g": 7,
      "fat_100g": 1.5,
      "fiber_100g": 0.8,
      "sugars_100g": 3.4,
      "sodium_100g": 0.06,
      "sodium_serving": 0.12
    }
  }
}
''';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test('decodes a shelf barcode from a padded camera frame entirely offline', () {
    const width = 430, height = 48, stride = width + 8;
    final bytes = Uint8List(stride * height)..fillRange(0, stride * height, 255);
    for (final bar
        in Barcode.ean13()
            .make(_code, width: 380, height: height.toDouble(), drawText: false)
            .whereType<BarcodeBar>()
            .where((bar) => bar.black)) {
      for (var y = 0; y < height; y++) {
        bytes.fillRange(y * stride + 25 + bar.left.round(), y * stride + 25 + bar.right.round(), 0);
      }
    }
    final frame = (bytes: bytes, width: width, height: height, stride: stride, bgra: false);
    expect(decodeFoodBarcodeFrame(frame), _code);
  });

  test('a confirmed lookup stops before fallback if the editor leaves the foreground', () async {
    var active = true;
    var requests = 0;
    final lookup = FoodBarcodeLookup(
      fetch: (_) async {
        requests++;
        active = false;
        return {'status': 0};
      },
    );
    final result = await lookup.lookup(
      _code,
      saved: null,
      confirmOnline: () async => true,
      active: () => active,
    );
    expect(result.status, FoodBarcodeStatus.notFound);
    expect(requests, 1);
  });

  test('maps the Brazilian label with a 200 ml serving and values per 100 ml', () {
    final pick = parseOpenFoodFactsProduct(jsonDecode(_label))!;
    final food = pick.food;
    expect(food.name, 'Bebida de aveia');
    expect(pick.serving, '1 copo (200 ml)');
    expect(pick.liquid, isTrue);
    expect(food.grams, 200);
    expect(food.per100, isTrue);
    expect(food.kcal, 48);
    expect(food.protein, 1.2);
    expect(food.carbs, 7);
    expect(food.fat, 1.5);
    expect(food.fiber, 0.8);
    expect(food.sugar, 3.4);
    expect(food.sodium, 60);
  });

  test('converts per-serving fields, kilojoules and salt to the form units', () {
    final pick = parseOpenFoodFactsProduct({
      'status': 1,
      'product': {
        'product_name': 'Biscoito',
        'serving_size': '3 unidades (30,5 g)',
        'nutriments': {'energy-kj_serving': 418.4, 'salt_serving': 0.2, 'fiber_100g': -1},
      },
    })!;
    expect(pick.food.grams, 30.5);
    expect(pick.food.kcal, closeTo(100 / 0.305, 0.001));
    expect(pick.food.sodium, closeTo(80 / 0.305, 0.001));
    expect(pick.food.fiber, isNull);
    expect(pick.liquid, isFalse);
  });

  test('falls back from the Brazilian database to the global host', () async {
    final requests = <Uri>[];
    final lookup = FoodBarcodeLookup(
      fetch: (uri) async {
        requests.add(uri);
        return requests.length == 1 ? {'status': 0} : jsonDecode(_label);
      },
    );
    final result = await lookup.lookup(_code, saved: null, confirmOnline: () async => true);
    expect(result.status, FoodBarcodeStatus.found);
    expect(requests.map((uri) => uri.host), ['br.openfoodfacts.org', 'world.openfoodfacts.org']);
    expect(
      requests.every((uri) => uri.scheme == 'https' && uri.path == '/api/v2/product/$_code.json'),
      isTrue,
    );
    expect(requests.first.queryParameters['fields'], contains('nutriments'));
  });

  test('offline or missing product leaves the barcode available for manual entry', () async {
    final offline = FoodBarcodeLookup(fetch: (_) async => throw const SocketException('offline'));
    final missing = FoodBarcodeLookup(fetch: (_) async => {'status': 0});
    for (final (lookup, status) in [
      (offline, FoodBarcodeStatus.unavailable),
      (missing, FoodBarcodeStatus.notFound),
    ]) {
      final result = await lookup.lookup(_code, saved: null, confirmOnline: () async => true);
      expect(result.status, status);
      expect(result.pick, isNull);
      expect(result.saved, isNull);
    }
  });

  test('declined consent and invalid code never fetch anything', () async {
    final lookup = FoodBarcodeLookup(fetch: (_) async => fail('unexpected network request'));
    expect(
      (await lookup.lookup(_code, saved: null, confirmOnline: () async => false)).status,
      FoodBarcodeStatus.manual,
    );
    expect(
      (await lookup.lookup(
        'https://example.com',
        saved: null,
        confirmOnline: () async => fail('invalid code'),
      )).status,
      FoodBarcodeStatus.manual,
    );
  });

  test('a manually saved barcode survives edits and reloads and skips the online lookup', () async {
    SharedPreferences.setMockInitialValues({});
    await Store.instance.init();
    fit.resetAllData();
    final saved = fit.saveFood(name: 'Rótulo conferido', barcode: _code, grams: 30);
    fit.saveFood(id: saved.id, name: 'Rótulo revisado', grams: 50);
    fit.persistNow();
    fit.loadFromStore();

    final local = fit.foodByBarcode(_code)!;
    final lookup = FoodBarcodeLookup(fetch: (_) async => fail('cache should skip the network'));
    final result = await lookup.lookup(
      _code,
      saved: local,
      confirmOnline: () async => fail('cache should skip consent'),
    );
    expect(result.status, FoodBarcodeStatus.cached);
    expect(result.saved!.id, saved.id);
    expect(result.saved!.name, 'Rótulo revisado');
    expect(result.saved!.grams, 50);
    expect(FoodItem.fromJson({'n': 'antigo'}).barcode, isEmpty);
    expect(normalizeFoodBarcode('0036000291452'), '036000291452');
  });
}
