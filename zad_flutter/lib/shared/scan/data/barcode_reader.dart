/// Barcodes and QR codes in a still picture, decoded on the phone by ML Kit
/// (the unbundled model from Google Play services, see gradle.properties).
library;

import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mobile_scanner/mobile_scanner.dart';
import 'package:path_provider/path_provider.dart';

/// Reads the codes in a picture.
abstract interface class BarcodeReader {
  /// The raw values found; empty when none, or when it cannot read.
  Future<List<String>> read(Uint8List image);
}

/// Tests, and anything before `bootstrap()`.
class NoBarcodeReader implements BarcodeReader {
  /// Creates it.
  const new();

  @override
  Future<List<String>> read(Uint8List image) async => const <String>[];
}

/// The real one. The plugin reads a file, so the picture is written to the
/// cache for the length of the read.
class PluginBarcodeReader implements BarcodeReader {
  /// Creates it.
  const new();

  @override
  Future<List<String>> read(Uint8List image) async {
    File? file;
    final scanner = MobileScannerController(autoStart: false);
    try {
      final dir = await getTemporaryDirectory();
      file = File('${dir.path}/barcode_read.jpg');
      await file.writeAsBytes(image, flush: true);
      final found = await scanner
          .analyzeImage(file.path)
          // A model still downloading must not hold the scan up.
          .timeout(const Duration(seconds: 4));
      return <String>[
        for (final b in found?.barcodes ?? const <Barcode>[]) ?b.rawValue,
      ];
    } on Object catch (e) {
      debugPrint('[barcode] not read: $e');
      return const <String>[];
    } finally {
      await scanner.dispose();
      try {
        await file?.delete();
      } on Object {
        // The system clears the cache anyway.
      }
    }
  }
}

/// The reader; reads nothing unless `bootstrap()` installed the real one.
final barcodeReaderProvider = Provider<BarcodeReader>(
  (ref) => const NoBarcodeReader(),
);
