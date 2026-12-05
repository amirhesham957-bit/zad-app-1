/// Kotlin's `CameraScreen` (`ui/screens/CameraScreen.kt`): «الماسح الذكي» —
/// photograph the pantry, a receipt or a medicine box, read it, review it in
/// a dialog, and only then write anything.
///
/// The reads are the same edge actions Kotlin calls (`analyze_inventory_image`,
/// `analyze_receipt`, `analyze_medicine_image`); the writes go through this
/// client's intake ([CameraActions]). Kotlin's personal Gemini key dialog is
/// left out by the owner's decision, and so is its settings button: it opened
/// nothing here either (a dead gear in the app bar until 2026-10-11).
library;

import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart' show NumberFormat;
import 'package:lottie/lottie.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:zad/core/data/providers.dart';
import 'package:zad/core/design/tokens/zad_extended_colors.dart';
import 'package:zad/core/l10n/l10n.dart';
import 'package:zad/features/scan/application/camera_actions.dart';
import 'package:zad/features/scan/presentation/camera_choice_sheet.dart';
import 'package:zad/features/scan/presentation/document_scan_sheet.dart';
import 'package:zad/features/scan/presentation/receipt_scan_sheet.dart';
import 'package:zad/shared/ads/presentation/ai_wait_ad.dart';
import 'package:zad/shared/ads/presentation/inline_ad.dart';
import 'package:zad/shared/companion/application/pet_stage_provider.dart';
import 'package:zad/shared/companion/presentation/pet_stage.dart';
import 'package:zad/shared/inventory/domain/receipt_intake.dart';
import 'package:zad/shared/market/domain/market.dart';
import 'package:zad/shared/navigation/destinations.dart';
import 'package:zad/shared/quota/application/retry_after_ad.dart';
import 'package:zad/shared/quota/domain/ad_kind.dart';
import 'package:zad/shared/quota/domain/server_refusal.dart';
import 'package:zad/shared/quota/presentation/ad_or_premium_actions.dart';
import 'package:zad/shared/quota/presentation/attempts_chip.dart';
import 'package:zad/shared/quota/presentation/out_of_attempts_sheet.dart';
import 'package:zad/shared/scan/application/barcode_shortcut.dart';
import 'package:zad/shared/scan/data/receipt_scanner.dart';
import 'package:zad/shared/scan/data/vision_scanner.dart';
import 'package:zad/shared/scan/domain/barcode.dart';
import 'package:zad/shared/scan/domain/scanned_document.dart';
import 'package:zad/shared/scan/domain/scanned_receipt.dart';
import 'package:zad/shared/settings/data/settings_repository.dart';

/// Opens the screen on [mode] — Kotlin's `camera/{mode}` route.
Future<void> showCameraScreen(BuildContext context, CameraMode mode) =>
    Navigator.of(context).push<void>(
      MaterialPageRoute<void>(builder: (_) => CameraScreen(initialMode: mode)),
    );

/// Kotlin's `showCameraSheet = true`: the camera sheet's choice, then the
/// screen on that mode.
Future<void> openZadCamera(BuildContext context) async {
  final choice = await showZadCameraSheet(context);
  if (!context.mounted || choice == null) return;
  switch (choice) {
    case ZadCameraChoice.prescription:
      await showDocumentScanSheet(context, DocumentKind.prescription);
    case ZadCameraChoice.timetable:
      await showDocumentScanSheet(context, DocumentKind.timetable);
    case ZadCameraChoice.receipt:
      await showCameraScreen(context, CameraMode.receipt);
    case ZadCameraChoice.inventory:
      await showCameraScreen(context, CameraMode.inventory);
  }
}

const List<(ReceiptType, String)> _receiptTypes = <(ReceiptType, String)>[
  (ReceiptType.pharmacy, 'صيدلية'),
  (ReceiptType.grocery, 'سوبرماركت'),
  (ReceiptType.general, 'مصاريف عامة'),
];

const List<String> _units = <String>[
  'قطعة',
  'كجم',
  'لتر',
  'حبة',
  'علبة',
  'كرتون',
  'زجاجة',
  'كيس',
];

const List<String> _manualCategories = <String>[
  'خضار',
  'فواكه',
  'ألبان',
  'لحوم',
  'بقالة',
  'مشروبات',
  'منظفات',
  'معلبات',
  'عام',
];

/// Shown while the photo is being analysed (one place, two call sites).
const String _analyzingText = 'جاري تحليل الصورة بالذكاء الاصطناعي...';

/// The screen.
class CameraScreen extends ConsumerStatefulWidget {
  /// Creates the screen.
  const new({this.initialMode = CameraMode.inventory, super.key});

  /// Preselected by the camera sheet's two buttons, or the pharmacy.
  final CameraMode initialMode;

  @override
  ConsumerState<CameraScreen> createState() => _CameraScreenState();
}

class _CameraScreenState extends ConsumerState<CameraScreen> {
  late CameraMode _mode = widget.initialMode;
  Uint8List? _image;
  String _status =
      'التقط صورة للثلاجة أو أكياس البقالة أو الفاتورة وسيستخرجها الذكاء '
      'الاصطناعي!';
  bool _analyzing = false;
  bool _flash = false;
  bool _permanentlyDenied = false;

  /// The photo the server refused for want of attempts, kept so an ad can pay
  /// for it and it is read again without a second shot.
  Uint8List? _refusedImage;
  CameraMode? _refusedMode;

  String _money(double v) {
    final country = ref.read(settingsRepositoryProvider).cached()?.country;
    final symbol = marketFor(country)?.currencySymbol ?? '';
    final n = NumberFormat('#,##0.##', 'en').format(v);
    return symbol.isEmpty ? n : '$n $symbol';
  }

  void _say(String s) {
    if (mounted) setState(() => _status = s);
  }

  Future<void> _shoot(CameraMode mode) async {
    setState(() => _mode = mode);
    final status = await Permission.camera.request();
    if (!mounted) return;
    if (!status.isGranted) {
      final blocked = status.isPermanentlyDenied;
      setState(() {
        _permanentlyDenied = blocked;
        _status = blocked
            ? 'صلاحية الكاميرا ممنوعة نهائياً — افتح الإعدادات وفعّلها عشان '
                  'تقدر تصوّر'
            : 'نحتاج صلاحية الكاميرا للمسح. يمكنك الإضافة يدوياً';
      });
      return;
    }
    _permanentlyDenied = false;
    Uint8List? bytes;
    try {
      bytes = await ref
          .read(receiptCameraProvider)
          .capture(ReceiptImageSource.camera);
    } on Object {
      _say('تعذر فتح الكاميرا. ثبّت تطبيق كاميرا أو استخدم الإدخال اليدوي');
      return;
    }
    if (bytes == null || !mounted) return;
    setState(() {
      _image = bytes;
      _flash = true;
      _analyzing = true;
      _status = _analyzingText;
    });
    Future<void>.delayed(const Duration(milliseconds: 700), () {
      if (mounted) setState(() => _flash = false);
    });
    await _analyze(bytes);
    if (mounted) setState(() => _analyzing = false);
  }

  Future<void> _analyze(Uint8List bytes) async {
    _refusedImage = null;
    try {
      await _read(bytes);
    } on Object catch (error) {
      _failed(error, bytes);
      // Not awaited: the retry waits for this read to be over.
      if (_refusedImage != null && mounted) {
        unawaited(
          offerAdThenRetry(
            context,
            AdKind.scan,
            () => _retryRefused(delays: const <Duration>[Duration.zero]),
          ),
        );
      }
    }
  }

  /// The balance ran out: the server's own words, and the ad that pays for
  /// this photo. Any other failure keeps the generic line.
  void _failed(Object error, Uint8List bytes) {
    final refusal = serverRefusal(error);
    if (refusal != null && refusal.outOfAttempts) {
      if (!mounted) return;
      setState(() {
        _refusedImage = bytes;
        _refusedMode = _mode;
        _status = refusal.message;
      });
      return;
    }
    _say('حدث خطأ أثناء التحليل. جرب مرة أخرى');
  }

  /// After the ad: reads the kept photo again, once the reward has landed.
  Future<void> _retryRefused({List<Duration> delays = adRetryDelays}) async {
    final bytes = _refusedImage;
    final mode = _refusedMode;
    if (bytes == null || mode == null || _analyzing) return;
    setState(() {
      _mode = mode;
      _refusedImage = null;
      _analyzing = true;
      _status = _analyzingText;
    });
    try {
      await retryAfterAd<void>(delays: delays, run: () => _read(bytes));
    } on Object catch (error) {
      _failed(error, bytes);
    }
    if (mounted) setState(() => _analyzing = false);
  }

  /// Reads [bytes] in the current mode; throws what the server refused with.
  Future<void> _read(Uint8List bytes) async {
    final userId = ref.read(signedInUserIdProvider)() ?? '';
    // The codes on the picture are read on the phone before any model.
    final shortcut = ref.read(barcodeShortcutProvider);
    final codes = await shortcut.read(bytes);
    if (!mounted) return;
    final product = codes.product;
    switch (_mode) {
      case CameraMode.pharmacy:
        var med = product == null ? null : shortcut.medicine(product);
        final known = med != null;
        med ??= await ref
            .read(visionScannerProvider)
            .medicine(userId: userId, image: bytes);
        if (med != null) med = withExpiry(med, product?.expiry);
        if (med != null && med.name.trim().isNotEmpty) {
          unawaited(HapticFeedback.mediumImpact());
          _say('تم التعرف على: ${med.name}');
          if (mounted) {
            unawaited(
              _confirmMedicine(med, code: known ? null : product?.code),
            );
          }
        } else {
          _say('تعذر قراءة العلبة بدقة، يرجى المحاولة بزاوية أوضح');
        }
      case CameraMode.inventory:
        final item = product == null ? null : shortcut.pantry(product);
        final items = item != null
            ? <ScannedPantryItem>[item]
            : await ref
                  .read(visionScannerProvider)
                  .pantry(userId: userId, image: bytes);
        if (items.isNotEmpty) {
          unawaited(HapticFeedback.mediumImpact());
          _say('تم استخراج ${items.length} منتج! راجعها وأكّد');
          // One item and one code: saving it teaches the code.
          if (mounted) {
            unawaited(
              _confirmPantry(
                items,
                code: item == null && items.length == 1 ? product?.code : null,
              ),
            );
          }
        } else {
          _say(
            'لم يتعرف AI على منتجات واضحة. جرب تصوير أقرب أو بإضاءة أفضل، '
            'أو أضفها يدوياً',
          );
        }
      case CameraMode.receipt:
        // A Saudi e-invoice's QR carries the total: offered before the model.
        if (codes.invoice case final invoice?) {
          final onlyTotal = await _askInvoiceQr(invoice);
          if (!mounted || onlyTotal == null) return;
          if (onlyTotal) {
            _say(context.l10n.scanQrTotalRead);
            unawaited(
              _confirmReceipt(
                ScannedReceipt(
                  total: invoice.total,
                  category: '',
                  storeName: invoice.seller,
                  type: ReceiptType.general,
                  purchasedOn: invoice.issuedAt,
                ),
              ),
            );
            return;
          }
        }
        final receipt = await ref
            .read(receiptScannerProvider)
            .scan(userId: userId, image: bytes);
        // A silent "0" save is worse than an error.
        if (receipt.total > 0 || receipt.items.isNotEmpty) {
          unawaited(HapticFeedback.mediumImpact());
          _say('تم استخراج فاتورة ${receipt.storeName}! راجعها وأكّد');
          if (mounted) unawaited(_confirmReceipt(receipt));
        } else {
          _say('لم نتمكن من قراءة الفاتورة، يرجى المحاولة بصورة أوضح');
          if (mounted) unawaited(_receiptError());
        }
    }
  }

  /// True: the total from the QR; false: read the items; null: dismissed.
  Future<bool?> _askInvoiceQr(ZatcaInvoice invoice) => showDialog<bool>(
    context: context,
    builder: (dialog) => AlertDialog(
      icon: const Icon(Icons.qr_code_2),
      content: Text(
        dialog.l10n.scanQrFound(invoice.seller, _money(invoice.total)),
      ),
      actions: <Widget>[
        TextButton(
          onPressed: () => Navigator.of(dialog).pop(false),
          child: Text(dialog.l10n.scanQrReadItems),
        ),
        FilledButton(
          onPressed: () => Navigator.of(dialog).pop(true),
          child: Text(dialog.l10n.scanQrTotalOnly),
        ),
      ],
    ),
  );

  Future<void> _confirmPantry(
    List<ScannedPantryItem> parsed, {
    String? code,
  }) async {
    final kept = await showDialog<List<ScannedPantryItem>>(
      context: context,
      builder: (_) => _PantryConfirmDialog(items: parsed),
    );
    if (!mounted) return;
    if (kept == null) {
      _say('تم إلغاء الإضافة');
      return;
    }
    setState(() {
      _image = null;
      _status = 'جاري حقن ${kept.length} منتجات في المخزون...';
    });
    final summary = await ref.read(cameraActionsProvider.notifier).injectPantry(
      <IntakeLine>[
        for (final i in kept)
          IntakeLine(
            name: i.name,
            quantity: i.quantity < 1 ? 1 : i.quantity,
            unit: i.unit,
            category: i.category,
          ),
      ],
    );
    if (code != null && kept.length == 1) {
      await ref.read(barcodeShortcutProvider).rememberPantry(code, kept.single);
    }
    _say('تم الحقن: $summary');
  }

  Future<void> _confirmMedicine(ScannedMedicine med, {String? code}) async {
    final save = await showDialog<bool>(
      context: context,
      builder: (_) => _MedicineConfirmDialog(med: med),
    );
    if (!mounted) return;
    if (save != true) {
      _say('تم إلغاء الإضافة');
      return;
    }
    await ref.read(cameraActionsProvider.notifier).addMedicine(med);
    if (!mounted) return;
    if (code != null) {
      await ref
          .read(barcodeShortcutProvider)
          .rememberMedicine(
            code,
            name: med.name,
            category: med.category,
            quantity: med.quantity,
            unit: med.unit,
            activeIngredient: med.activeIngredient,
            dosage: med.dosage,
          );
      if (!mounted) return;
    }
    setState(() => _image = null);
    _say('تم التعرف على: ${med.name}');
  }

  Future<void> _receiptError() => showDialog<void>(
    context: context,
    builder: (c) {
      final scheme = Theme.of(c).colorScheme;
      return AlertDialog(
        icon: Icon(Icons.error_outline, color: scheme.error),
        title: const Text(
          'تعذّرت قراءة الفاتورة',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        content: const Text(
          'لم نتمكن من قراءة الفاتورة، يرجى المحاولة بصورة أوضح',
        ),
        actions: <Widget>[
          FilledButton(
            onPressed: () {
              Navigator.of(c).pop();
              setState(() => _image = null);
            },
            child: const Text('حسناً'),
          ),
        ],
      );
    },
  );

  Future<void> _confirmReceipt(ScannedReceipt parsed) async {
    final receipt = await showDialog<ScannedReceipt>(
      context: context,
      builder: (_) => _ReceiptConfirmDialog(receipt: parsed, money: _money),
    );
    if (!mounted) return;
    if (receipt == null) {
      _say('تم إلغاء الفاتورة');
      return;
    }
    setState(() => _image = null);
    final actions = ref.read(cameraActionsProvider.notifier);
    final total = _money(receipt.total);
    // A bank charge from an earlier day: asked once. Dismissed means «the
    // same payment» — when in doubt, nothing is charged.
    var separate = false;
    final older = await actions.olderBankCharge(receipt.total);
    if (!mounted) return;
    if (older != null) {
      final same = await showDialog<bool>(
        context: context,
        builder: (dialog) => AlertDialog(
          content: Text(
            bankQuestion(dialog.l10n, older, ref.read(nowProvider)()),
          ),
          actions: <Widget>[
            TextButton(
              onPressed: () => Navigator.of(dialog).pop(false),
              child: Text(dialog.l10n.scanStockAndExpense),
            ),
            FilledButton(
              onPressed: () => Navigator.of(dialog).pop(true),
              child: Text(dialog.l10n.scanStockOnlySame),
            ),
          ],
        ),
      );
      if (!mounted) return;
      separate = same == false;
    }
    if (receipt.type == ReceiptType.pharmacy) {
      await actions.savePharmacyReceipt(receipt, separate: separate);
      _say('تم تسجيل فاتورة ${receipt.storeName} ($total) في الصيدلية!');
    } else if (isHouseholdReceipt(receipt)) {
      _say('تم تسجيل فاتورة ${receipt.storeName} ($total) وتحديث المخزون!');
      final summary = await actions.saveHouseholdReceipt(
        receipt,
        separate: separate,
      );
      _say('فاتورة ${receipt.storeName}: $summary');
    } else {
      _say(
        'تم تسجيل فاتورة ${receipt.storeName} بقيمة $total والمنتجات في '
        'المخزون!',
      );
      final summary = await actions.saveReceipt(receipt, separate: separate);
      _say('فاتورة ${receipt.storeName} ($total): $summary');
    }
  }

  Future<void> _manual() async {
    final items = await showDialog<List<IntakeLine>>(
      context: context,
      builder: (_) => const _ManualInventoryDialog(),
    );
    if (items == null || items.isEmpty || !mounted) return;
    await ref.read(cameraActionsProvider.notifier).injectPantry(items);
    _say('تمت إضافة ${items.length} منتجات يدوياً!');
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final bg = Theme.of(context).scaffoldBackgroundColor;
    final pharmacy =
        _mode == CameraMode.pharmacy ||
        widget.initialMode == CameraMode.pharmacy;
    final buttonShape = RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(16),
    );

    return PetFreePage(
      stage: ref.watch(petStageProvider),
      child: Stack(
        children: <Widget>[
          Scaffold(
            backgroundColor: bg,
            appBar: AppBar(
              backgroundColor: bg,
              title: const Text(
                '  الماسح الذكي',
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              // A scan costs two attempts; the balance is where the cost is
              // paid (ZAD_PLAN ٠.٤).
              actions: const <Widget>[AttemptsChip()],
            ),
            body: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                children: <Widget>[
                  ClipRRect(
                    borderRadius: BorderRadius.circular(20),
                    child: Container(
                      height: 300,
                      width: double.infinity,
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          colors: <Color>[
                            scheme.surfaceContainerHighest,
                            scheme.surfaceContainerLow,
                          ],
                        ),
                      ),
                      child: Stack(
                        fit: StackFit.expand,
                        children: <Widget>[
                          if (_image != null)
                            Image.memory(
                              _image!,
                              fit: BoxFit.contain,
                              semanticLabel: 'الصورة الملتقطة',
                            )
                          else
                            Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: <Widget>[
                                Icon(
                                  Icons.camera_alt,
                                  size: 72,
                                  color: scheme.onSurfaceVariant.withValues(
                                    alpha: 0.5,
                                  ),
                                ),
                                const SizedBox(height: 12),
                                Text(
                                  'التقط صورة للمخزون أو الفاتورة',
                                  style: TextStyle(
                                    fontSize: 14,
                                    color: scheme.onSurfaceVariant,
                                  ),
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  'سيقوم AI باستخراج المنتجات تلقائياً',
                                  style: TextStyle(
                                    fontSize: 12,
                                    color: scheme.onSurfaceVariant.withValues(
                                      alpha: 0.6,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          if (_analyzing)
                            ColoredBox(
                              color: Colors.black.withValues(alpha: 0.4),
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: <Widget>[
                                  Lottie.asset(
                                    'assets/lottie/lottie_scan_receipt.json',
                                    width: 96,
                                    height: 96,
                                  ),
                                  const SizedBox(height: 12),
                                  const Text(
                                    'جاري التحليل...',
                                    style: TextStyle(
                                      color: Colors.white,
                                      fontSize: 16,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 20),
                  Row(
                    children: <Widget>[
                      if (pharmacy)
                        Expanded(
                          child: SizedBox(
                            height: 60,
                            child: FilledButton.icon(
                              style: FilledButton.styleFrom(shape: buttonShape),
                              onPressed: _analyzing
                                  ? null
                                  : () => _shoot(CameraMode.pharmacy),
                              icon: const Icon(Icons.medication, size: 22),
                              label: const Text(
                                '   مسح علبة دواء',
                                style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 14,
                                ),
                              ),
                            ),
                          ),
                        )
                      else ...<Widget>[
                        Expanded(
                          child: SizedBox(
                            height: 60,
                            child: FilledButton.icon(
                              style: FilledButton.styleFrom(shape: buttonShape),
                              onPressed: _analyzing
                                  ? null
                                  : () => _shoot(CameraMode.inventory),
                              icon: const Icon(Icons.camera_alt, size: 22),
                              label: const Text(
                                '   مسح المخزون',
                                style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 14,
                                ),
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: SizedBox(
                            height: 60,
                            child: OutlinedButton.icon(
                              style: OutlinedButton.styleFrom(
                                shape: buttonShape,
                              ),
                              onPressed: _analyzing
                                  ? null
                                  : () => _shoot(CameraMode.receipt),
                              icon: const Icon(Icons.receipt, size: 22),
                              label: const Text(
                                '   مسح الفاتورة',
                                style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 14,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ],
                  ),
                  const SizedBox(height: 16),
                  SizedBox(
                    height: 48,
                    width: double.infinity,
                    child: OutlinedButton.icon(
                      style: OutlinedButton.styleFrom(
                        foregroundColor: scheme.onSurface,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      onPressed: _manual,
                      icon: const Icon(Icons.edit, size: 18),
                      label: const Text(
                        '   إضافة منتجات يدوياً',
                        style: TextStyle(
                          fontWeight: FontWeight.w500,
                          fontSize: 14,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                  AnimatedSwitcher(
                    duration: const Duration(milliseconds: 250),
                    child: _status.isEmpty
                        ? const SizedBox.shrink()
                        : Container(
                            key: ValueKey<String>(_status),
                            width: double.infinity,
                            padding: const EdgeInsets.all(16),
                            decoration: BoxDecoration(
                              color: scheme.surfaceContainerHighest,
                              borderRadius: BorderRadius.circular(16),
                            ),
                            child: Column(
                              children: <Widget>[
                                Text(
                                  _status,
                                  textAlign: TextAlign.center,
                                  style: Theme.of(context).textTheme.bodyMedium
                                      ?.copyWith(color: scheme.onSurface),
                                ),
                                // The way out of the dead end: a refused
                                // permission never shows the system dialog
                                // again.
                                if (_permanentlyDenied) ...<Widget>[
                                  const SizedBox(height: 12),
                                  FilledButton.icon(
                                    style: FilledButton.styleFrom(
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(12),
                                      ),
                                    ),
                                    onPressed: () async {
                                      await openAppSettings();
                                      final s = await Permission.camera.status;
                                      if (mounted) {
                                        setState(
                                          () =>
                                              _permanentlyDenied = !s.isGranted,
                                        );
                                      }
                                    },
                                    icon: const Icon(Icons.settings, size: 18),
                                    label: const Text(
                                      'افتح إعدادات التطبيق',
                                      style: TextStyle(
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ),
                                ],
                              ],
                            ),
                          ),
                  ),
                  // The balance ran out: an ad pays for the photo already
                  // taken.
                  if (_refusedImage != null) ...<Widget>[
                    const SizedBox(height: 12),
                    AdOrPremiumActions(
                      kind: AdKind.scan,
                      onEarned: () => unawaited(_retryRefused()),
                    ),
                  ],
                  // One ad with every photo scan (owner 15/11), while the
                  // customer waits; the buttons above are disabled meanwhile.
                  if (_analyzing) ...<Widget>[
                    const SizedBox(height: 16),
                    const ZadAiWaitAd(),
                  ],
                  // The empty room under the buttons (owner 2/12): one inline ad
                  // while nothing is being read, set apart from the buttons so
                  // it
                  // is never tapped by mistake. Not on the medicine scanner.
                  if (!_analyzing && !pharmacy) ...<Widget>[
                    const SizedBox(height: 32),
                    const ZadInlineAd(),
                  ],
                  const SizedBox(height: 24),
                ],
              ),
            ),
          ),
          // The capture flash: Lottie's shutter, the moment the photo lands.
          IgnorePointer(
            child: AnimatedOpacity(
              opacity: _flash ? 1 : 0,
              duration: const Duration(milliseconds: 200),
              child: _flash
                  ? Lottie.asset(
                      'assets/lottie/lottie_camera_capture.json',
                      repeat: false,
                      fit: BoxFit.contain,
                    )
                  : const SizedBox.shrink(),
            ),
          ),
        ],
      ),
    );
  }
}

class _PantryConfirmDialog extends StatefulWidget {
  const new({required this.items});

  final List<ScannedPantryItem> items;

  @override
  State<_PantryConfirmDialog> createState() => _PantryConfirmDialogState();
}

class _PantryConfirmDialogState extends State<_PantryConfirmDialog> {
  late final List<ScannedPantryItem> _list = <ScannedPantryItem>[
    ...widget.items,
  ];

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return AlertDialog(
      icon: const Text('  ', style: TextStyle(fontSize: 24)),
      title: const Text(
        'تأكيد المخزون المستخرج',
        style: TextStyle(fontWeight: FontWeight.bold),
      ),
      content: ConstrainedBox(
        constraints: const BoxConstraints(maxHeight: 400),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: <Widget>[
            Text(
              'تم استخراج المنتجات التالية. يمكنك مراجعتها قبل الحفظ:',
              style: Theme.of(context).textTheme.bodySmall,
            ),
            const SizedBox(height: 12),
            Flexible(
              child: SingleChildScrollView(
                child: Column(
                  children: <Widget>[
                    for (final item in _list) ...<Widget>[
                      _ItemTile(
                        title: item.name,
                        subtitle:
                            '${item.quantity} ${item.unit}  •  '
                            '${item.category ?? ''}',
                        onDelete: () => setState(() => _list.remove(item)),
                      ),
                      const SizedBox(height: 8),
                    ],
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
      actions: <Widget>[
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: const Text('إلغاء'),
        ),
        FilledButton.icon(
          style: FilledButton.styleFrom(backgroundColor: scheme.primary),
          onPressed: () => Navigator.of(context).pop(_list),
          icon: const Icon(Icons.check, size: 18),
          label: const Text('   حقن في المخزون'),
        ),
      ],
    );
  }
}

class _ItemTile extends StatelessWidget {
  const new({
    required this.title,
    required this.subtitle,
    required this.onDelete,
    this.trailing = const <Widget>[],
  });

  final String title;
  final String subtitle;
  final VoidCallback onDelete;
  final List<Widget> trailing;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: scheme.surfaceContainerHighest,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: <Widget>[
          Icon(Icons.inventory_2, size: 20, color: scheme.primary),
          const SizedBox(width: 8),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Text(
                  title,
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 14,
                  ),
                ),
                Text(subtitle, style: Theme.of(context).textTheme.bodySmall),
              ],
            ),
          ),
          ...trailing,
          IconButton(
            tooltip: 'حذف',
            onPressed: onDelete,
            icon: Icon(Icons.delete, color: scheme.error),
          ),
        ],
      ),
    );
  }
}

class _MedicineConfirmDialog extends StatelessWidget {
  const new({required this.med});

  final ScannedMedicine med;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;
    final expiry = med.expiryDate;
    return AlertDialog(
      icon: Icon(Icons.medication, size: 28, color: scheme.primary),
      title: Text(
        'مسح علبة دواء',
        style: text.titleMedium?.copyWith(fontWeight: FontWeight.bold),
      ),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Text(
            med.name,
            style: text.titleMedium?.copyWith(fontWeight: FontWeight.bold),
          ),
          if (med.activeIngredient?.trim().isNotEmpty ?? false) ...<Widget>[
            const SizedBox(height: 8),
            Text(
              med.activeIngredient!,
              style: text.bodySmall?.copyWith(color: scheme.onSurfaceVariant),
            ),
          ],
          const SizedBox(height: 8),
          Text(
            '${med.quantity} ${med.unit}  •  ${med.category}',
            style: text.bodySmall,
          ),
          if (med.dosage?.trim().isNotEmpty ?? false) ...<Widget>[
            const SizedBox(height: 8),
            Text(med.dosage!, style: text.bodySmall),
          ],
          // Saving these sets reminders, so they are shown before the tap.
          if (med.doseTimes case final times?) ...<Widget>[
            const SizedBox(height: 8),
            Text(
              '${context.l10n.phFieldTimesOptional}: '
              '${times.replaceAll(',', '، ')}',
              style: text.bodySmall,
            ),
          ],
          if (expiry != null) ...<Widget>[
            const SizedBox(height: 8),
            Text(
              'تاريخ الانتهاء: ${expiry.year.toString().padLeft(4, '0')}-'
              '${expiry.month.toString().padLeft(2, '0')}-'
              '${expiry.day.toString().padLeft(2, '0')}',
              style: text.labelSmall?.copyWith(
                color: context.zadExt.textTertiary,
              ),
            ),
          ],
        ],
      ),
      actions: <Widget>[
        TextButton(
          onPressed: () => Navigator.of(context).pop(false),
          child: const Text('إلغاء'),
        ),
        FilledButton.icon(
          onPressed: () => Navigator.of(context).pop(true),
          icon: const Icon(Icons.check, size: 18),
          label: const Text('   حفظ في الصيدلية'),
        ),
      ],
    );
  }
}

class _ReceiptConfirmDialog extends StatefulWidget {
  const new({required this.receipt, required this.money});

  final ScannedReceipt receipt;
  final String Function(double) money;

  @override
  State<_ReceiptConfirmDialog> createState() => _ReceiptConfirmDialogState();
}

class _ReceiptConfirmDialogState extends State<_ReceiptConfirmDialog> {
  late ReceiptType _type = widget.receipt.type;
  late final List<ScannedReceiptItem> _items = <ScannedReceiptItem>[
    ...widget.receipt.items,
  ];

  ScannedReceiptItem _withQty(ScannedReceiptItem i, double q) =>
      ScannedReceiptItem(
        name: i.name,
        price: i.price,
        quantity: q,
        unit: i.unit,
        category: i.category,
      );

  @override
  Widget build(BuildContext context) {
    final r = widget.receipt;
    final scheme = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;
    return AlertDialog(
      icon: const Icon(Icons.receipt),
      title: const Text(
        'تأكيد الفاتورة المستخرجة',
        style: TextStyle(fontWeight: FontWeight.bold),
      ),
      content: ConstrainedBox(
        constraints: const BoxConstraints(maxHeight: 420),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: <Widget>[
            Text(
              '${r.storeName}  •  ${widget.money(r.total)}',
              style: text.titleMedium?.copyWith(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 4),
            Text(
              'راجع المنتجات قبل التسجيل في المصروفات والمخزون:',
              style: text.bodySmall,
            ),
            const SizedBox(height: 12),
            Text(
              'نوع الفاتورة (زاد صنّفها تلقائياً، وتقدر تغيّرها):',
              style: text.labelSmall?.copyWith(color: scheme.onSurfaceVariant),
            ),
            const SizedBox(height: 6),
            Wrap(
              spacing: 6,
              children: <Widget>[
                for (final (value, label) in _receiptTypes)
                  FilterChip(
                    selected: _type == value,
                    onSelected: (_) => setState(() => _type = value),
                    label: Text(label, style: text.labelSmall),
                  ),
              ],
            ),
            const SizedBox(height: 12),
            Flexible(
              child: SingleChildScrollView(
                child: Column(
                  children: <Widget>[
                    for (var idx = 0; idx < _items.length; idx++) ...<Widget>[
                      _ItemTile(
                        title: _items[idx].name,
                        subtitle:
                            '${_items[idx].unit}  •  '
                            '${widget.money(_items[idx].price)}',
                        onDelete: () => setState(() => _items.removeAt(idx)),
                        trailing: <Widget>[
                          SizedBox.square(
                            dimension: 32,
                            child: IconButton(
                              padding: EdgeInsets.zero,
                              tooltip: 'إنقاص الكمية',
                              onPressed: () => setState(() {
                                final q = _items[idx].quantity - 1;
                                _items[idx] = _withQty(
                                  _items[idx],
                                  q < 1 ? 1 : q,
                                );
                              }),
                              icon: const Icon(Icons.remove, size: 18),
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 4),
                            child: Text(
                              '${_items[idx].quantity.toInt()}',
                              style: const TextStyle(
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                          SizedBox.square(
                            dimension: 32,
                            child: IconButton(
                              padding: EdgeInsets.zero,
                              tooltip: 'زيادة الكمية',
                              onPressed: () => setState(() {
                                _items[idx] = _withQty(
                                  _items[idx],
                                  _items[idx].quantity + 1,
                                );
                              }),
                              icon: const Icon(Icons.add, size: 18),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 8),
                    ],
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
      actions: <Widget>[
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: const Text('إلغاء'),
        ),
        FilledButton.icon(
          onPressed: () =>
              Navigator.of(context).pop(r.copyWith(type: _type, items: _items)),
          icon: const Icon(Icons.check, size: 18),
          label: const Text('   تسجيل الفاتورة'),
        ),
      ],
    );
  }
}

class _ManualRow {
  String name = '';
  int quantity = 1;
  String unit = 'قطعة';
  String category = 'عام';
}

class _ManualInventoryDialog extends StatefulWidget {
  const new();

  @override
  State<_ManualInventoryDialog> createState() => _ManualInventoryDialogState();
}

class _ManualInventoryDialogState extends State<_ManualInventoryDialog> {
  final List<_ManualRow> _rows = <_ManualRow>[_ManualRow()];

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final valid = _rows.where((r) => r.name.trim().isNotEmpty).toList();
    return AlertDialog(
      icon: const Text('  ', style: TextStyle(fontSize: 24)),
      title: const Text(
        'إضافة منتجات يدوياً',
        style: TextStyle(fontWeight: FontWeight.bold),
      ),
      content: ConstrainedBox(
        constraints: const BoxConstraints(maxHeight: 500),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: <Widget>[
            Flexible(
              child: SingleChildScrollView(
                child: Column(
                  children: <Widget>[
                    for (var idx = 0; idx < _rows.length; idx++) ...<Widget>[
                      _row(idx, scheme),
                      const SizedBox(height: 12),
                    ],
                  ],
                ),
              ),
            ),
            TextButton.icon(
              onPressed: () => setState(() => _rows.add(_ManualRow())),
              icon: const Icon(Icons.add),
              label: const Text('   إضافة منتج آخر'),
            ),
          ],
        ),
      ),
      actions: <Widget>[
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: const Text('إلغاء'),
        ),
        FilledButton.icon(
          onPressed: valid.isEmpty
              ? null
              : () => Navigator.of(context).pop(<IntakeLine>[
                  for (final r in valid)
                    IntakeLine(
                      name: r.name.trim(),
                      quantity: r.quantity < 1 ? 1 : r.quantity,
                      unit: r.unit,
                      category: r.category,
                    ),
                ]),
          icon: const Icon(Icons.check, size: 18),
          label: Text('حفظ (${valid.length})'),
        ),
      ],
    );
  }

  Widget _row(int idx, ColorScheme scheme) {
    final row = _rows[idx];
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: scheme.surfaceContainerHighest,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        children: <Widget>[
          Row(
            children: <Widget>[
              SizedBox(
                width: 24,
                child: Text(
                  '${idx + 1}.',
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
              ),
              Expanded(
                child: TextFormField(
                  initialValue: row.name,
                  decoration: const InputDecoration(
                    labelText: 'اسم المنتج',
                    border: OutlineInputBorder(),
                  ),
                  onChanged: (v) => setState(() => row.name = v),
                ),
              ),
              if (_rows.length > 1)
                IconButton(
                  tooltip: 'حذف',
                  onPressed: () => setState(() => _rows.removeAt(idx)),
                  icon: Icon(Icons.close, color: scheme.error),
                ),
            ],
          ),
          const SizedBox(height: 8),
          Row(
            children: <Widget>[
              SizedBox(
                width: 80,
                child: TextFormField(
                  initialValue: '${row.quantity}',
                  keyboardType: TextInputType.number,
                  decoration: const InputDecoration(
                    labelText: 'الكمية',
                    border: OutlineInputBorder(),
                  ),
                  onChanged: (v) => row.quantity = int.tryParse(v) ?? 0,
                ),
              ),
              const SizedBox(width: 8),
              SizedBox(
                width: 100,
                child: DropdownButtonFormField<String>(
                  initialValue: row.unit,
                  isExpanded: true,
                  decoration: const InputDecoration(
                    labelText: 'الوحدة',
                    border: OutlineInputBorder(),
                  ),
                  items: <DropdownMenuItem<String>>[
                    for (final u in _units)
                      DropdownMenuItem<String>(value: u, child: Text(u)),
                  ],
                  onChanged: (u) => row.unit = u ?? row.unit,
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: DropdownButtonFormField<String>(
                  initialValue: row.category,
                  isExpanded: true,
                  decoration: const InputDecoration(
                    labelText: 'التصنيف',
                    border: OutlineInputBorder(),
                  ),
                  items: <DropdownMenuItem<String>>[
                    for (final c in _manualCategories)
                      DropdownMenuItem<String>(value: c, child: Text(c)),
                  ],
                  onChanged: (c) => row.category = c ?? row.category,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
