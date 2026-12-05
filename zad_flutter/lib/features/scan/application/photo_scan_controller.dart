/// The two photo reads besides the receipt — a pantry shelf and a medicine
/// box, Kotlin's `INVENTORY` and `PHARMACY` camera modes.
///
/// Same rule as the receipt: nothing is written until the customer has seen
/// the reading. A pantry photo's items are listed with a tick each and go in
/// through the receipt's own [intakeIntoPantry] — the same name matching, the
/// same shopping-list loop, the same before-and-after readings. A medicine
/// box's reading is handed to the add form, filled in, and saved from there.
library;

import 'dart:typed_data';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:zad/core/data/providers.dart';
import 'package:zad/features/scan/application/scan_controller.dart';
import 'package:zad/shared/inventory/application/pantry_intake.dart';
import 'package:zad/shared/inventory/domain/receipt_intake.dart';
import 'package:zad/shared/scan/application/barcode_shortcut.dart';
import 'package:zad/shared/scan/data/receipt_scanner.dart';
import 'package:zad/shared/scan/data/vision_scanner.dart';

/// What was photographed.
enum PhotoKind {
  /// A shelf, a fridge, a bag of shopping.
  pantry,

  /// One medicine box.
  medicine,
}

/// What the photo sheet draws.
class PhotoScanView {
  /// Creates a view.
  const new({
    this.stage = ScanStage.idle,
    this.items = const <ScannedPantryItem>[],
    this.excluded = const <int>{},
    this.medicine,
    this.isSaving = false,
    this.error,
    this.lastIntake,
  });

  /// Where things stand.
  final ScanStage stage;

  /// A pantry photo's items.
  final List<ScannedPantryItem> items;

  /// Items the customer unticked, by index into [items].
  final Set<int> excluded;

  /// A medicine box's reading.
  final ScannedMedicine? medicine;

  /// Whether a save is in flight.
  final bool isSaving;

  /// The transport failure behind [ScanStage.failed].
  final Object? error;

  /// What the last save did to the pantry.
  final PantryIntakeResult? lastIntake;

  /// The items still ticked.
  List<ScannedPantryItem> get ticked => <ScannedPantryItem>[
    for (final (i, item) in items.indexed)
      if (!excluded.contains(i)) item,
  ];

  /// Whether the screen is waiting on the camera or the model.
  bool get isWorking => stage == ScanStage.working;
}

/// Drives one photo from shutter to saved rows.
class PhotoScanController extends Notifier<PhotoScanView> {
  @override
  PhotoScanView build() => const PhotoScanView();

  /// The picture whose reading failed, kept so an ad can pay for it.
  ({PhotoKind kind, Uint8List image})? _failed;

  /// Whether the reading on screen was already sent again after an ad.
  bool get retriedAfterAd => _retried;
  bool _retried = false;

  /// The barcode of a one-item shelf picture, kept until it is saved.
  String? _pantryCode;

  /// Takes a photograph and has it read as [kind].
  Future<void> scan(PhotoKind kind, ReceiptImageSource source) =>
      _scan(kind, () => ref.read(receiptCameraProvider).capture(source));

  /// Reads the picture that failed again; nothing without one.
  Future<void> retryRefused() async {
    final failed = _failed;
    if (failed == null || state.stage != ScanStage.failed) return;
    await _scan(failed.kind, () async => failed.image, afterAd: true);
  }

  Future<void> _scan(
    PhotoKind kind,
    Future<Uint8List?> Function() take, {
    bool afterAd = false,
  }) async {
    if (!ref.mounted || state.isWorking) return;
    _failed = null;
    _retried = afterAd;

    final userId = ref.read(signedInUserIdProvider)();
    if (userId == null || userId.isEmpty) {
      state = PhotoScanView(
        stage: ScanStage.failed,
        error: StateError('no signed-in user to read a photo for'),
      );
      return;
    }

    state = const PhotoScanView(stage: ScanStage.working);
    Uint8List? image;
    try {
      image = await take();
      if (!ref.mounted) return;
      if (image == null) {
        state = const PhotoScanView();
        return;
      }

      // The barcode first: a code this phone already knows needs no model.
      final shortcut = ref.read(barcodeShortcutProvider)
        ..pendingMedicineCode = null;
      _pantryCode = null;
      final product = (await shortcut.read(image)).product;
      if (!ref.mounted) return;
      if (product != null) {
        final item = kind == PhotoKind.pantry ? shortcut.pantry(product) : null;
        final known = kind == PhotoKind.medicine
            ? shortcut.medicine(product)
            : null;
        if (item != null || known != null) {
          state = PhotoScanView(
            stage: ScanStage.ready,
            items: <ScannedPantryItem>[?item],
            medicine: known,
          );
          return;
        }
      }

      final scanner = ref.read(visionScannerProvider);
      switch (kind) {
        case PhotoKind.pantry:
          final items = await scanner.pantry(userId: userId, image: image);
          if (!ref.mounted) return;
          // One item and one code: the code is that item's.
          if (items.length == 1) _pantryCode = product?.code;
          state = PhotoScanView(
            stage: items.isEmpty ? ScanStage.unreadable : ScanStage.ready,
            items: items,
          );
        case PhotoKind.medicine:
          var medicine = await scanner.medicine(userId: userId, image: image);
          if (!ref.mounted) return;
          if (medicine != null) {
            medicine = withExpiry(medicine, product?.expiry);
            shortcut.pendingMedicineCode = product?.code;
          }
          state = PhotoScanView(
            stage: medicine == null ? ScanStage.unreadable : ScanStage.ready,
            medicine: medicine,
          );
      }
    } on Object catch (error) {
      if (!ref.mounted) return;
      if (image != null) _failed = (kind: kind, image: image);
      state = PhotoScanView(stage: ScanStage.failed, error: error);
    }
  }

  /// Ticks or unticks one pantry item.
  void toggleItem(int index) {
    if (!ref.mounted || index < 0 || index >= state.items.length) return;
    final next = <int>{...state.excluded};
    if (!next.remove(index)) next.add(index);
    state = PhotoScanView(
      stage: state.stage,
      items: state.items,
      excluded: next,
    );
  }

  /// Puts the ticked items into the pantry. True when they went in.
  Future<bool> savePantry() async {
    final ticked = state.ticked;
    if (!ref.mounted || state.isSaving || ticked.isEmpty) return false;

    state = PhotoScanView(
      stage: state.stage,
      items: state.items,
      excluded: state.excluded,
      isSaving: true,
    );
    final intake = await intakeIntoPantry(ref, <IntakeLine>[
      for (final item in ticked)
        IntakeLine(
          name: item.name,
          quantity: item.quantity,
          unit: item.unit,
          category: item.category,
        ),
    ]);
    final code = _pantryCode;
    if (!intake.failed && code != null && ticked.length == 1) {
      await ref
          .read(barcodeShortcutProvider)
          .rememberPantry(code, ticked.single);
    }
    // Cleared either way. A failure can land after some rows were already
    // written, so keeping the reading for a second tap would add those twice.
    if (ref.mounted) state = PhotoScanView(lastIntake: intake);
    return !intake.failed;
  }

  /// Throws the reading away.
  void reset() {
    if (ref.mounted) state = const PhotoScanView();
  }
}

/// One photo read.
final photoScanControllerProvider =
    NotifierProvider<PhotoScanController, PhotoScanView>(
      PhotoScanController.new,
    );
