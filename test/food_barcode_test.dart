import 'dart:convert';
import 'dart:io';

import 'package:barcode/barcode.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:repforja/l10n/l10n.dart';
import 'package:repforja/models/nutrition.dart';
import 'package:repforja/screens/nutrition/food_barcode_camera.dart';
import 'package:repforja/screens/nutrition_screen.dart';
import 'package:repforja/services/food_barcode.dart';
import 'package:repforja/services/local_store.dart';
import 'package:repforja/state/fit_state.dart';
import 'package:repforja/theme/app_theme.dart';
import 'package:repforja/widgets/ui_kit.dart' show PrimaryButton;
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

Future<void> _openScanner(WidgetTester tester, FoodBarcodeLookup lookup) async {
  await tester.binding.setSurfaceSize(const Size(420, 900));
  addTearDown(() => tester.binding.setSurfaceSize(null));
  const channel = MethodChannel('plugins.flutter.io/camera');
  final messenger = TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger;
  messenger.setMockMethodCallHandler(channel, (call) async {
    expect(call.method, 'availableCameras');
    return <Map<String, Object>>[];
  });
  addTearDown(() => messenger.setMockMethodCallHandler(channel, null));
  late BuildContext context;
  await tester.pumpWidget(
    MaterialApp(
      theme: AppTheme.light,
      home: Builder(
        builder: (ctx) {
          context = ctx;
          return const Scaffold();
        },
      ),
    ),
  );
  showFoodEditor(context, startBarcode: true, barcodeLookup: lookup);
  await tester.pump();
  await tester.pump(const Duration(milliseconds: 450));
  await tester.pump();
  await tester.pumpAndSettle();
  expect(find.byType(FoodBarcodeCamera), findsOneWidget);
  await tester.tap(find.text(t.scanTypeBarcode));
  await tester.pumpAndSettle();
}

Future<void> _saveScannedFood(WidgetTester tester) async {
  final save = find.byWidgetPredicate((widget) => widget is PrimaryButton && widget.label == t.save);
  await tester.ensureVisible(save);
  await tester.pumpAndSettle();
  await tester.tap(save);
  await tester.pumpAndSettle();
}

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

    const rotatedStride = height * 4 + 8;
    final bgra = Uint8List(rotatedStride * width)..fillRange(0, rotatedStride * width, 255);
    for (var y = 0; y < height; y++) {
      for (var x = 0; x < width; x++) {
        final pixel = x * rotatedStride + (height - 1 - y) * 4;
        bgra.fillRange(pixel, pixel + 3, bytes[y * stride + x]);
      }
    }
    expect(
      decodeFoodBarcodeFrame((bytes: bgra, width: height, height: width, stride: rotatedStride, bgra: true)),
      _code,
    );
  });

  group('internal barcode workflow', () {
    setUp(() async {
      SharedPreferences.setMockInitialValues({});
      await Store.instance.init();
      fit.resetAllData();
      fit.setLanguage('pt');
      fit.setUnits('kg');
    });

    tearDown(() => setAppLanguage('en'));

    testWidgets('typed barcode uses the product lookup after consent and saves reviewed values', (
      tester,
    ) async {
      var requests = 0;
      final lookup = FoodBarcodeLookup(
        fetch: (uri) async {
          requests++;
          expect(uri.path, '/api/v2/product/$_code.json');
          return jsonDecode(_label);
        },
      );
      await _openScanner(tester, lookup);
      final field = find.byType(TextField);
      await tester.enterText(field, '123');
      await tester.tap(find.text(t.continueBtn));
      await tester.pumpAndSettle();
      expect(find.text(t.scanInvalid), findsOneWidget);
      await tester.enterText(field, _code);
      await tester.tap(find.text(t.continueBtn));
      await tester.pumpAndSettle();

      expect(requests, 0);
      expect(fit.foodByBarcode(_code), isNull);
      await tester.tap(find.text(t.scanSearchOnline).last);
      await tester.pumpAndSettle();
      expect(requests, 1);
      expect(find.text('Bebida de aveia'), findsOneWidget);
      expect(fit.foodByBarcode(_code), isNull);
      await _saveScannedFood(tester);

      final food = fit.foodByBarcode(_code)!;
      expect(food.grams, 200);
      expect(food.liquid, isTrue);
      expect(food.macros.kcal, 96);
      expect(food.macros.sodium, 120);
    });

    testWidgets('typing a saved barcode reuses that food without opening an online lookup', (tester) async {
      final saved = fit.saveFood(name: 'Produto salvo', barcode: _code, grams: 80);
      await _openScanner(tester, FoodBarcodeLookup(fetch: (_) async => fail('unexpected network request')));
      await tester.enterText(find.byType(TextField), _code);
      await tester.tap(find.text(t.continueBtn));
      await tester.pumpAndSettle();

      expect(find.text('Produto salvo'), findsOneWidget);
      expect(find.text(t.scanSearchOnline), findsNothing);
      await _saveScannedFood(tester);
      expect(fit.foods.single.id, saved.id);
    });

    testWidgets('an unavailable product keeps its code in the editor and can be retried', (tester) async {
      var requests = 0;
      await _openScanner(
        tester,
        FoodBarcodeLookup(
          fetch: (_) async {
            requests++;
            return {'status': 0};
          },
        ),
      );
      await tester.enterText(find.byType(TextField), _code);
      await tester.tap(find.text(t.continueBtn));
      await tester.pumpAndSettle();
      await tester.tap(find.text(t.scanSearchOnline).last);
      await tester.pumpAndSettle();
      expect(requests, 2);
      expect(find.text(_code), findsOneWidget);

      final retry = find.text(t.scanSearchOnline);
      await tester.ensureVisible(retry);
      await tester.pumpAndSettle();
      await tester.tap(retry);
      await tester.pumpAndSettle();
      expect(requests, 2);
      await tester.tap(find.text(t.cancel).last);
      await tester.pumpAndSettle();
      expect(requests, 2);
      expect(find.text(_code), findsOneWidget);
    });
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
