// The barcode before the model: an unknown code is read by the model and
// learned once the customer saves; the same code then needs no model.

import 'dart:io';
import 'dart:typed_data';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hive_ce/hive.dart';
import 'package:zad/core/data/local/boxes.dart';
import 'package:zad/core/data/providers.dart';
import 'package:zad/features/scan/application/photo_scan_controller.dart';
import 'package:zad/features/scan/application/scan_controller.dart';
import 'package:zad/shared/scan/application/barcode_shortcut.dart';
import 'package:zad/shared/scan/data/barcode_reader.dart';
import 'package:zad/shared/scan/data/receipt_scanner.dart';
import 'package:zad/shared/scan/data/vision_scanner.dart';

class _Camera implements ReceiptCamera {
  @override
  Future<Uint8List?> capture(ReceiptImageSource source) async =>
      Uint8List.fromList(<int>[1]);
}

class _Reader implements BarcodeReader {
  @override
  Future<List<String>> read(Uint8List image) async => <String>['6285096000842'];
}

class _Model implements VisionScanner {
  int calls = 0;

  @override
  Future<ScannedMedicine?> medicine({
    required String userId,
    required Uint8List image,
  }) async {
    calls++;
    return (
      name: 'بنادول',
      activeIngredient: 'paracetamol',
      dosage: '500mg',
      category: 'مسكنات',
      quantity: 24,
      unit: 'قرص',
      expiryDate: null,
      dailyDoseCount: 3,
      doseTimes: '08:00',
    );
  }

  @override
  Future<List<ScannedPantryItem>> pantry({
    required String userId,
    required Uint8List image,
  }) async => const <ScannedPantryItem>[];
}

void main() {
  test('unknown: the model; saved: never the model again', () async {
    final dir = Directory.systemTemp.createTempSync('barcode');
    Hive.init(dir.path);
    addTearDown(() async {
      await Hive.close();
      dir.deleteSync(recursive: true);
    });
    final store = await ZadLocalStore.open();
    final model = _Model();
    final container = ProviderContainer(
      overrides: [
        localStoreProvider.overrideWithValue(store),
        signedInUserIdProvider.overrideWithValue(() => 'u1'),
        receiptCameraProvider.overrideWithValue(_Camera()),
        barcodeReaderProvider.overrideWithValue(_Reader()),
        visionScannerProvider.overrideWithValue(model),
      ],
    );
    addTearDown(container.dispose);
    final scan = container.read(photoScanControllerProvider.notifier);
    final shortcut = container.read(barcodeShortcutProvider);

    await scan.scan(PhotoKind.medicine, ReceiptImageSource.camera);
    expect(model.calls, 1);
    expect(shortcut.pendingMedicineCode, '6285096000842');

    await shortcut.rememberMedicine(
      '6285096000842',
      name: 'بنادول إكسترا',
      category: 'مسكنات',
      quantity: 24,
      unit: 'قرص',
    );
    scan.reset();
    await scan.scan(PhotoKind.medicine, ReceiptImageSource.camera);
    final view = container.read(photoScanControllerProvider);
    expect(model.calls, 1);
    expect(view.stage, ScanStage.ready);
    expect(view.medicine!.name, 'بنادول إكسترا');
    // The doctor's schedule is never taken from a barcode.
    expect(view.medicine!.doseTimes, isNull);
  });
}
