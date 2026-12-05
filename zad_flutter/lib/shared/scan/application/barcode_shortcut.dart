/// The code first, the model only when the phone does not already know it.
///
/// What a code stands for is learned from what the customer confirmed after a
/// reading, and kept on this phone under their account: there is no product
/// catalogue and nothing new is sent anywhere.
library;

import 'dart:convert';
import 'dart:typed_data';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:zad/core/data/providers.dart';
import 'package:zad/shared/scan/data/barcode_reader.dart';
import 'package:zad/shared/scan/data/vision_scanner.dart';
import 'package:zad/shared/scan/domain/barcode.dart';

/// What one picture's codes said.
typedef PictureCodes = ({
  /// The one product code in the picture; null with none, or with several.
  ProductCode? product,

  /// A ZATCA invoice QR.
  ZatcaInvoice? invoice,
});

/// Reads codes and remembers what they are.
class BarcodeShortcut {
  /// Creates it.
  new(this._ref);

  final Ref _ref;

  /// The code of the last medicine picture the phone did not know, waiting for
  /// the customer to save what it was.
  String? pendingMedicineCode;

  /// The codes in [image]. Never throws.
  Future<PictureCodes> read(Uint8List image) async {
    final raw = await _ref.read(barcodeReaderProvider).read(image);
    final products = <String, ProductCode>{};
    ZatcaInvoice? invoice;
    for (final value in raw) {
      if (parseProductCode(value) case final p?) {
        products[p.code] = p;
      } else {
        invoice ??= parseZatcaQr(value);
      }
    }
    return (
      product: products.length == 1 ? products.values.single : null,
      invoice: invoice,
    );
  }

  String? _key(String kind, String code) {
    final user = _ref.read(signedInUserIdProvider)();
    return user == null || user.isEmpty ? null : 'barcode:$user:$kind:$code';
  }

  Map<String, dynamic>? _known(String kind, String code) {
    try {
      final key = _key(kind, code);
      if (key == null) return null;
      final raw = _ref.read(localStoreProvider).device.get(key);
      return raw == null ? null : jsonDecode(raw) as Map<String, dynamic>;
    } on Object {
      return null;
    }
  }

  Future<void> _remember(
    String kind,
    String code,
    Map<String, dynamic> value,
  ) async {
    try {
      final key = _key(kind, code);
      if (key == null) return;
      await _ref.read(localStoreProvider).device.put(key, jsonEncode(value));
    } on Object {
      // Not remembered: the next picture is read by the model again.
    }
  }

  /// The medicine this code was saved as, with the box's own expiry when the
  /// code carries one. No dose times: those are the doctor's, not the box's.
  ScannedMedicine? medicine(ProductCode p) {
    final m = _known('med', p.code);
    if (m == null) return null;
    return (
      name: m['name'] as String,
      activeIngredient: m['ingredient'] as String?,
      dosage: m['dosage'] as String?,
      category: m['category'] as String,
      quantity: m['quantity'] as int,
      unit: m['unit'] as String,
      expiryDate: p.expiry,
      dailyDoseCount: null,
      doseTimes: null,
    );
  }

  /// After the customer saved a medicine read from a box with [code].
  Future<void> rememberMedicine(
    String code, {
    required String name,
    required String category,
    required int quantity,
    required String unit,
    String? activeIngredient,
    String? dosage,
  }) => _remember('med', code, <String, dynamic>{
    'name': name,
    'ingredient': activeIngredient,
    'dosage': dosage,
    'category': category,
    'quantity': quantity,
    'unit': unit,
  });

  /// The pantry item this code was saved as.
  ScannedPantryItem? pantry(ProductCode p) {
    final m = _known('item', p.code);
    if (m == null) return null;
    return (
      name: m['name'] as String,
      quantity: 1,
      unit: m['unit'] as String,
      category: m['category'] as String?,
    );
  }

  /// After the customer saved the one item a coded picture showed.
  Future<void> rememberPantry(String code, ScannedPantryItem item) =>
      _remember('item', code, <String, dynamic>{
        'name': item.name,
        'unit': item.unit,
        'category': item.category,
      });
}

/// One per app run.
final barcodeShortcutProvider = Provider<BarcodeShortcut>(BarcodeShortcut.new);

/// A reading with the box's own expiry where the model found none.
ScannedMedicine withExpiry(ScannedMedicine m, DateTime? expiry) =>
    m.expiryDate != null || expiry == null
    ? m
    : (
        name: m.name,
        activeIngredient: m.activeIngredient,
        dosage: m.dosage,
        category: m.category,
        quantity: m.quantity,
        unit: m.unit,
        expiryDate: expiry,
        dailyDoseCount: m.dailyDoseCount,
        doseTimes: m.doseTimes,
      );
