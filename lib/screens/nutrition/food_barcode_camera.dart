import 'dart:async';

import 'package:camera/camera.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:zxing_lib/common.dart';
import 'package:zxing_lib/oned.dart';
import 'package:zxing_lib/zxing.dart';

import '../../l10n/l10n.dart';
import '../../services/food_barcode.dart';

bool get foodBarcodeCameraSupported =>
    !kIsWeb && const {TargetPlatform.android, TargetPlatform.iOS}.contains(defaultTargetPlatform);

class FoodBarcodeCamera extends StatefulWidget {
  const FoodBarcodeCamera({super.key});

  @override
  State<FoodBarcodeCamera> createState() => _FoodBarcodeCameraState();
}

class _FoodBarcodeCameraState extends State<FoodBarcodeCamera> with WidgetsBindingObserver {
  CameraController? _controller;
  bool _failed = false;
  bool _opening = false;
  bool _decoding = false;
  bool _done = false;
  Future<void>? _closing;
  final _decodeInterval = Stopwatch()..start();

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    unawaited(_open());
  }

  Future<void> _open() async {
    if (_opening || _controller != null || _done || _failed) return;
    _opening = true;
    try {
      await _closing;
      if (!mounted) return;
      final cameras = await availableCameras();
      if (!mounted) return;
      if (cameras.isEmpty) {
        setState(() => _failed = true);
        return;
      }
      final back = cameras.where((camera) => camera.lensDirection == CameraLensDirection.back);
      final controller = CameraController(
        back.firstOrNull ?? cameras.first,
        ResolutionPreset.high,
        enableAudio: false,
        imageFormatGroup: defaultTargetPlatform == TargetPlatform.iOS
            ? ImageFormatGroup.bgra8888
            : ImageFormatGroup.yuv420,
      );
      _controller = controller;
      await controller.initialize();
      if (!mounted || controller != _controller) return;
      await controller.startImageStream(_onFrame);
      if (mounted && controller == _controller) setState(() {});
    } on CameraException {
      unawaited(_close());
      if (mounted) setState(() => _failed = true);
    } finally {
      _opening = false;
    }
  }

  Future<void> _close() async {
    final controller = _controller;
    _controller = null;
    if (controller == null) return;
    final closing = controller.dispose();
    _closing = closing;
    try {
      await closing;
    } on CameraException {
      // The camera may have already been released by the operating system.
    } finally {
      if (identical(_closing, closing)) _closing = null;
    }
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) {
      unawaited(_open());
    } else if (_controller?.value.isInitialized == true) {
      // A permission prompt can make the app inactive during initialization.
      unawaited(_close());
      setState(() {});
    }
  }

  Future<void> _onFrame(CameraImage image) async {
    if (!mounted || _done || _decoding || _decodeInterval.elapsedMilliseconds < 250 || image.planes.isEmpty) {
      return;
    }
    _decoding = true;
    _decodeInterval.reset();
    final controller = _controller;
    final plane = image.planes.first;
    final frame = (
      bytes: plane.bytes,
      width: image.width,
      height: image.height,
      stride: plane.bytesPerRow,
      bgra: image.format.group == ImageFormatGroup.bgra8888,
    );
    try {
      final code = await compute(decodeFoodBarcodeFrame, frame);
      if (code == null || !mounted || _done || controller != _controller) return;
      _finish(code);
    } finally {
      _decoding = false;
    }
  }

  void _finish(String? value) {
    if (_done || ModalRoute.of(context)?.isCurrent != true) return;
    _done = true;
    Navigator.of(context).pop(value);
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    unawaited(_close());
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final camera = _controller;
    return Scaffold(
      appBar: AppBar(title: Text(t.scanRow)),
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: Center(
                child: _failed
                    ? Padding(
                        padding: const EdgeInsets.all(24),
                        child: Text(t.scanCameraUnavailable, textAlign: TextAlign.center),
                      )
                    : camera?.value.isInitialized == true
                    ? CameraPreview(camera!)
                    : const CircularProgressIndicator(),
              ),
            ),
            if (!_failed)
              Padding(
                padding: const EdgeInsets.fromLTRB(24, 16, 24, 8),
                child: Text(t.scanCameraHint, textAlign: TextAlign.center),
              ),
            TextButton(onPressed: () => _finish(''), child: Text(t.scanTypeBarcode)),
            const SizedBox(height: 12),
          ],
        ),
      ),
    );
  }
}

typedef FoodBarcodeFrame = ({Uint8List bytes, int width, int height, int stride, bool bgra});

@visibleForTesting
String? decodeFoodBarcodeFrame(FoodBarcodeFrame frame) {
  final (:bytes, :width, :height, :stride, :bgra) = frame;
  final pixelSize = bgra ? 4 : 1;
  if (width < 1 ||
      height < 1 ||
      stride < width * pixelSize ||
      bytes.length < (height - 1) * stride + width * pixelSize) {
    return null;
  }
  final luma = Uint8List(width * height);
  for (var y = 0; y < height; y++) {
    for (var x = 0; x < width; x++) {
      final i = y * stride + x * pixelSize;
      luma[y * width + x] = bgra ? (bytes[i] + (bytes[i + 1] << 1) + bytes[i + 2]) >> 2 : bytes[i];
    }
  }
  final reader = MultiFormatReader();
  const hints = DecodeHint(
    tryHarder: true,
    possibleFormats: [
      BarcodeFormat.ean13,
      BarcodeFormat.ean8,
      BarcodeFormat.upcA,
      BarcodeFormat.upcE,
      BarcodeFormat.itf,
    ],
  );
  String? read(Uint8List pixels, int w, int h) {
    try {
      final image = BinaryBitmap(HybridBinarizer(PlanarYUVLuminanceSource(pixels, w, h)));
      final result = reader.decode(image, hints);
      return normalizeFoodBarcode(
        result.barcodeFormat == BarcodeFormat.upcE ? UPCEReader.convertUPCEtoUPCA(result.text) : result.text,
      );
    } on ReaderException {
      return null;
    }
  }

  final direct = read(luma, width, height);
  if (direct != null) return direct;
  final rotated = Uint8List(luma.length);
  for (var y = 0; y < height; y++) {
    for (var x = 0; x < width; x++) {
      rotated[x * height + (height - 1 - y)] = luma[y * width + x];
    }
  }
  return read(rotated, height, width);
}
