/// Photographing a receipt, checking what was read, and saving it.
///
/// The bank channel fills the list on its own and the manual sheet covers the
/// cash purchase nobody was notified about. This is the third way in: the paper
/// in the customer's hand.
///
/// Every reading is shown before it is written. The model is good at receipts
/// and still wrong sometimes, and the two fields it gets wrong in ways that
/// matter — the total and the category — are the two this sheet lets the
/// customer correct in place.
library;

import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
// `hide TextDirection`: intl exports one of its own, and the amount field
// needs dart:ui's — digits read left to right inside a right-to-left sheet.
import 'package:intl/intl.dart' hide TextDirection;
import 'package:zad/core/data/providers.dart';
import 'package:zad/core/design/components/zad_empty_state.dart';
import 'package:zad/core/design/foundation/squircle.dart';
import 'package:zad/core/design/tokens/zad_colors.dart';
import 'package:zad/core/design/tokens/zad_icons.dart';
import 'package:zad/core/design/tokens/zad_spacing.dart';
import 'package:zad/core/design/tokens/zad_typography.dart';
import 'package:zad/core/l10n/l10n.dart';
import 'package:zad/core/money/money.dart';
import 'package:zad/features/scan/application/receipt_purchase.dart';
import 'package:zad/features/scan/application/scan_controller.dart';
import 'package:zad/features/scan/presentation/scan_scene.dart';
import 'package:zad/shared/ads/application/interstitials.dart';
import 'package:zad/shared/ads/presentation/ai_wait_ad.dart';
import 'package:zad/shared/ads/presentation/native_ad.dart';
import 'package:zad/shared/inventory/application/pantry_intake.dart';
import 'package:zad/shared/market/application/account_time_zone.dart';
import 'package:zad/shared/market/domain/market_examples.dart';
import 'package:zad/shared/navigation/zad_screens.dart';
import 'package:zad/shared/pharmacy/domain/pharmacy_intake.dart';
import 'package:zad/shared/quota/application/retry_after_ad.dart';
import 'package:zad/shared/quota/domain/ad_kind.dart';
import 'package:zad/shared/quota/domain/server_refusal.dart';
import 'package:zad/shared/quota/presentation/ad_or_premium_actions.dart';
import 'package:zad/shared/quota/presentation/out_of_attempts_sheet.dart';
import 'package:zad/shared/quota/presentation/photo_fallback.dart';
import 'package:zad/shared/scan/data/receipt_scanner.dart';
import 'package:zad/shared/scan/domain/bank_twin.dart';
import 'package:zad/shared/scan/domain/scanned_receipt.dart';
import 'package:zad/shared/sound/ui_sounds.dart';
import 'package:zad/shared/transactions/data/cash_left.dart';
import 'package:zad/shared/transactions/domain/transaction.dart';

/// The one question about the bank's record; it names the day when the charge
/// was not today's.
String bankQuestion(ZadL10n l, BankCandidate bank, DateTime now) {
  final at = bank.at.toLocal();
  final today = now.toLocal();
  final amount = _plain(bank.amount);
  return at.year == today.year && at.month == today.month && at.day == today.day
      ? l.scanBankQuestion(amount, bank.merchant)
      : l.scanBankDayQuestion(amount, bank.merchant, '${at.day}/${at.month}');
}

/// Opens the scanner.
///
/// With [image] (a picture shared to Zad from another app) the sheet opens
/// already reading it, instead of asking for the camera.
Future<void> showReceiptScanSheet(
  BuildContext context,
  WidgetRef ref, {
  Uint8List? image,
  String mimeType = 'image/jpeg',
}) {
  // A sheet left open from a previous scan would show that receipt again.
  final controller = ref.read(scanControllerProvider.notifier)..reset();
  if (image != null) {
    unawaited(controller.scanImage(image, mimeType: mimeType));
  }

  return showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    useSafeArea: true,
    backgroundColor: ZadColors.surface,
    shape: zadSquircle(ZadRadii.sheet),
    builder: (_) => const ReceiptScanSheet(),
  );
}

/// The scanner.
class ReceiptScanSheet extends ConsumerWidget {
  /// Creates the sheet.
  const new({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final view = ref.watch(scanControllerProvider);

    // Out of attempts: the ad sheet opens by itself, and the same picture is
    // read again once the reward is in.
    ref.listen(scanControllerProvider.select((v) => v.error), (_, error) {
      final controller = ref.read(scanControllerProvider.notifier);
      if (controller.retriedAfterAd) return;
      if (!(serverRefusal(error)?.outOfAttempts ?? false)) return;
      unawaited(
        offerAdThenRetry(context, AdKind.scan, controller.retryRefused),
      );
    });
    // The balance or the pace, said as the server said it (meter.ts).
    final refusal = serverRefusal(view.error);
    return Padding(
      padding: EdgeInsets.only(bottom: MediaQuery.viewInsetsOf(context).bottom),
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(ZadSpacing.xl),
        child: switch (view.stage) {
          ScanStage.idle => const _Pick(),
          ScanStage.working => const _Working(),
          ScanStage.unreadable => const Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: <Widget>[
              ScanScene(phase: ScanPhase.empty),
              _Retry(
                title: 'مقدرتش أقرا الفاتورة',
                message:
                    'جرب صورة أوضح — الورقة مفرودة، الإضاءة كويسة، والمبلغ '
                    'الأخير ظاهر في الصورة.',
                tone: ZadEmptyTone.waiting,
              ),
            ],
          ),
          ScanStage.failed => Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: <Widget>[
              _Retry(
                title: refusal == null
                    ? 'مقدرتش أوصل للسيرفر'
                    : refusalTitle(context.l10n, refusal),
                message:
                    (refusal == null
                        ? null
                        : refusalMessage(context.l10n, refusal)) ??
                    'الصورة لسه معاك. جرب تاني لما النت يرجع.',
                tone: refusal != null
                    ? ZadEmptyTone.waiting
                    : ZadEmptyTone.problem,
              ),
              if (offersPhotoFallback(refusal))
                PhotoFallbackActions(
                  onType: () =>
                      unawaited(ZadScreens.showQuickExpenseSheet(context)),
                ),
              // The balance ran out: an ad can bring an attempt (٨ب.٢).
              if (refusal?.outOfAttempts ?? false) ...<Widget>[
                const SizedBox(height: ZadSpacing.md),
                AdOrPremiumActions(
                  kind: AdKind.scan,
                  onEarned: () {
                    final controller = ref.read(
                      scanControllerProvider.notifier,
                    );
                    final container = ProviderScope.containerOf(
                      context,
                      listen: false,
                    );
                    unawaited(
                      retryStateAfterAd(
                        run: controller.retryRefused,
                        error: () =>
                            container.read(scanControllerProvider).error,
                      ),
                    );
                  },
                ),
              ],
            ],
          ),
          ScanStage.ready => _Reading(receipt: view.receipt!),
        },
      ),
    );
  }
}

/// Which camera to open.
class _Pick extends ConsumerWidget {
  const new();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final controller = ref.read(scanControllerProvider.notifier);

    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        const Text('صوّر الفاتورة', style: ZadType.titleMedium),
        const SizedBox(height: ZadSpacing.sm),
        Text(
          'هقرا المحل والمبلغ والأصناف، وأوريهملك تتأكد منهم قبل ما أسجّل '
          'أي حاجة.',
          style: ZadType.bodySmall.copyWith(color: ZadColors.inkMuted),
        ),
        const SizedBox(height: ZadSpacing.xl),
        FilledButton.icon(
          onPressed: () => controller.scan(ReceiptImageSource.camera),
          icon: const Icon(ZadIcons.scan),
          label: const Text('افتح الكاميرا'),
        ),
        const SizedBox(height: ZadSpacing.md),
        OutlinedButton.icon(
          onPressed: () => controller.scan(ReceiptImageSource.gallery),
          icon: const Icon(ZadIcons.inventory),
          label: const Text('اختار من الصور'),
        ),
        const SizedBox(height: ZadSpacing.sm),
        Text(
          // Said here because it is the non-obvious half: the same reader
          // handles a screenshot of a bank notification, and offers to make it
          // the budget rather than an expense.
          'تقدر كمان تختار صورة إشعار رصيد أو راتب، وهعرض عليك تخليه ميزانيتك.',
          style: ZadType.labelSmall.copyWith(color: ZadColors.inkMuted),
        ),
      ],
    );
  }
}

class _Working extends StatelessWidget {
  const new();

  @override
  Widget build(BuildContext context) => const Column(
    mainAxisSize: MainAxisSize.min,
    children: <Widget>[
      SizedBox(height: ZadSpacing.xl),
      ScanScene(phase: ScanPhase.waiting),
      SizedBox(height: ZadSpacing.lg),
      // One ad with every scan (owner 11/11), while the customer waits and
      // there is nothing on this screen to tap.
      ZadAiWaitAd(),
      SizedBox(height: ZadSpacing.lg),
    ],
  );
}

class _Retry extends ConsumerWidget {
  const new({required this.title, required this.message, required this.tone});

  final String title;
  final String message;
  final ZadEmptyTone tone;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final accent = tone == ZadEmptyTone.problem
        ? ZadColors.terracottaRust
        : ZadColors.mustardOchre;

    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Row(
          children: <Widget>[
            Icon(ZadIcons.failed, color: accent, size: 20),
            const SizedBox(width: ZadSpacing.md),
            Expanded(child: Text(title, style: ZadType.titleSmall)),
          ],
        ),
        const SizedBox(height: ZadSpacing.md),
        Text(
          message,
          style: ZadType.bodySmall.copyWith(color: ZadColors.inkMuted),
        ),
        const SizedBox(height: ZadSpacing.xl),
        FilledButton(
          onPressed: () => ref
              .read(scanControllerProvider.notifier)
              .scan(ReceiptImageSource.camera),
          child: const Text('صوّر تاني'),
        ),
      ],
    );
  }
}

/// What was read, and what to do with it.
class _Reading extends ConsumerStatefulWidget {
  const new({required this.receipt});

  final ScannedReceipt receipt;

  @override
  ConsumerState<_Reading> createState() => _ReadingState();
}

class _ReadingState extends ConsumerState<_Reading> {
  late final TextEditingController _total = TextEditingController(
    text: _plain(widget.receipt.total),
  );

  @override
  void dispose() {
    _total.dispose();
    super.dispose();
  }

  double? get _parsedTotal => parseMoneyInput(_total.text);

  @override
  Widget build(BuildContext context) {
    final receipt = widget.receipt;
    final view = ref.watch(scanControllerProvider);
    final controller = ref.read(scanControllerProvider.notifier);
    final busy = view.isSaving;

    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        const ScanScene(phase: ScanPhase.result),
        Text(
          receipt.type.isPurchase ? 'اتأكد من الفاتورة' : 'دي مش فاتورة شراء',
          style: ZadType.titleMedium,
        ),
        const SizedBox(height: ZadSpacing.sm),
        Text(
          receipt.type.isPurchase
              ? 'راجع المبلغ والفئة قبل ما تحفظ. لسه ماتسجّلش حاجة.'
              // The distinction that stops a salary notice being recorded as
              // spending — which is what the Kotlin screen does today.
              : 'دي شكلها صورة رصيد أو راتب، مش حاجة اتصرفت. أقدر أخلي الرقم '
                    'ده ميزانيتك بدل ما أسجّله مصروف.',
          style: ZadType.bodySmall.copyWith(color: ZadColors.inkMuted),
        ),
        const SizedBox(height: ZadSpacing.lg),

        if (receipt.storeName.isNotEmpty) ...<Widget>[
          Text(receipt.storeName, style: ZadType.titleSmall),
          const SizedBox(height: ZadSpacing.md),
        ],
        if (receipt.type.isPurchase && receipt.purchasedOn != null) ...<Widget>[
          Text(
            'تاريخ الفاتورة ${receipt.purchasedOn!.day}/'
            '${receipt.purchasedOn!.month}/${receipt.purchasedOn!.year} — '
            'هتتسجل على يومها وشهرها.',
            style: ZadType.bodySmall.copyWith(color: ZadColors.inkMuted),
          ),
          const SizedBox(height: ZadSpacing.md),
        ],

        TextField(
          controller: _total,
          keyboardType: const TextInputType.numberWithOptions(decimal: true),
          textDirection: TextDirection.ltr,
          style: ZadType.figure(26),
          decoration: InputDecoration(
            labelText: receipt.type.isPurchase ? 'المبلغ' : 'الرصيد',
          ),
          onChanged: (_) {
            setState(() {});
            final parsed = _parsedTotal;
            if (parsed != null) controller.correct(total: parsed);
          },
        ),

        if (receipt.type.isPurchase) ...<Widget>[
          const SizedBox(height: ZadSpacing.lg),
          Text(
            'الفئة',
            style: ZadType.labelMedium.copyWith(color: ZadColors.inkMuted),
          ),
          const SizedBox(height: ZadSpacing.sm),
          // The eleven, offered rather than typed. Every breakdown in the app
          // buckets by exact match, so a free-text field here would be a way
          // to create an orphan bucket by hand.
          Wrap(
            spacing: ZadSpacing.sm,
            runSpacing: ZadSpacing.sm,
            children: <Widget>[
              for (final category in kStandardCategories)
                ChoiceChip(
                  label: Text(category),
                  selected: category == receipt.category,
                  onSelected: busy
                      ? null
                      : (_) => controller.correct(category: category),
                ),
            ],
          ),

          const SizedBox(height: ZadSpacing.lg),
          Text(
            receipt.paidWith == null
                ? 'اتدفعت إزاي؟ (الفاتورة مش مكتوب عليها)'
                : 'اتدفعت',
            style: ZadType.labelMedium.copyWith(color: ZadColors.inkMuted),
          ),
          const SizedBox(height: ZadSpacing.sm),
          Wrap(
            spacing: ZadSpacing.sm,
            children: <Widget>[
              for (final (wallet, label) in receiptWallets(
                context.l10n,
                ref.watch(accountCountryProvider),
              ))
                ChoiceChip(
                  label: Text(label),
                  selected: wallet == receipt.paidWith,
                  onSelected: busy
                      ? null
                      : (_) => controller.correct(paidWith: wallet),
                ),
            ],
          ),

          if (view.hasBankMatch) ...<Widget>[
            const SizedBox(height: ZadSpacing.lg),
            // One payment, two messages: the bank's and this paper. Saved
            // twice, it would be counted twice, so it is asked, whatever the
            // receipt was said to be paid with. The server's suggestion is
            // the one selected until the customer picks.
            _questionBox(
              text: bankQuestion(
                context.l10n,
                view.bankCandidate!,
                ref.watch(nowProvider)(),
              ),
              choices: <Widget>[
                for (final (action, label) in <(BankAction, String)>[
                  (
                    BankAction.link,
                    view.offersPantry || view.offersPharmacy
                        ? context.l10n.scanStockOnlySame
                        : context.l10n.scanBankSame,
                  ),
                  if (view.bankCandidate!.canTreatAsWithdrawal)
                    (BankAction.treatAsWithdrawal, context.l10n.scanBankCash),
                  (
                    BankAction.separate,
                    view.offersPantry || view.offersPharmacy
                        ? context.l10n.scanStockAndExpense
                        : context.l10n.scanBankOther,
                  ),
                ])
                  ChoiceChip(
                    label: Text(label),
                    selected: view.bankAction == action,
                    onSelected: busy
                        ? null
                        : (_) => controller.setBankChoice(action),
                  ),
              ],
            ),
            if (view.bankAction == BankAction.treatAsWithdrawal)
              Padding(
                padding: const EdgeInsets.only(top: ZadSpacing.xs),
                child: Text(
                  context.l10n.scanBankCashHint,
                  style: ZadType.labelSmall.copyWith(color: ZadColors.inkMuted),
                ),
              ),
          ] else if (view.offersRecordOnly) ...<Widget>[
            const SizedBox(height: ZadSpacing.lg),
            _questionBox(
              text: context.l10n.scanDeductQuestion(_plain(receipt.total)),
              choices: <Widget>[
                ChoiceChip(
                  label: Text(context.l10n.scanDeductYes),
                  selected: view.deductFromBalance,
                  onSelected: busy
                      ? null
                      : (_) => controller.setDeductFromBalance(value: true),
                ),
                ChoiceChip(
                  label: Text(context.l10n.scanDeductLinesOnly),
                  selected: !view.deductFromBalance,
                  onSelected: busy
                      ? null
                      : (_) => controller.setDeductFromBalance(value: false),
                ),
              ],
            ),
          ],

          if (view.offersPantry) ...<Widget>[
            const SizedBox(height: ZadSpacing.md),
            SwitchListTile(
              contentPadding: EdgeInsets.zero,
              value: view.addToPantry,
              onChanged: busy
                  ? null
                  : (v) => controller.setAddToPantry(value: v),
              title: Text(
                'ضيف الأصناف للمخزن '
                '(${receipt.items.length - view.excludedItems.length})',
                style: ZadType.titleSmall,
              ),
              subtitle: Text(
                medicineLinesOf(receipt).isEmpty
                    ? 'اللي موجود هتزيد كميته، واللي في قايمة المشتريات '
                          'هيتشال منها.'
                    : context.l10n.scanPantryWithMedicines,
                style: ZadType.labelSmall.copyWith(color: ZadColors.inkMuted),
              ),
            ),
            ConstrainedBox(
              constraints: const BoxConstraints(maxHeight: 200),
              child: SingleChildScrollView(
                child: Column(
                  children: <Widget>[
                    for (final (i, item) in receipt.items.indexed)
                      _ItemRow(
                        item: item,
                        toPharmacy: medicineLinesOf(receipt).contains(i),
                        checked: !view.excludedItems.contains(i),
                        onChanged: busy || !view.addToPantry
                            ? null
                            : () => controller.toggleItem(i),
                      ),
                  ],
                ),
              ),
            ),
          ] else if (view.offersPharmacy) ...<Widget>[
            const SizedBox(height: ZadSpacing.md),
            SwitchListTile(
              contentPadding: EdgeInsets.zero,
              value: view.addToPharmacy,
              onChanged: busy
                  ? null
                  : (v) => controller.setAddToPharmacy(value: v),
              title: Text(
                'ضيف الأدوية للصيدلية '
                '(${receipt.items.length - view.excludedItems.length})',
                style: ZadType.titleSmall,
              ),
              subtitle: Text(
                // Said because it is the one thing that surprises: the count
                // is in what a dose takes, not in boxes.
                'اللي عندك هيزيد رصيده بالحباية مش بالعلبة، والجديد هيتسجل. '
                'دوس على العدد لو عايز تعدّله.',
                style: ZadType.labelSmall.copyWith(color: ZadColors.inkMuted),
              ),
            ),
            ConstrainedBox(
              constraints: const BoxConstraints(maxHeight: 240),
              child: SingleChildScrollView(
                child: Column(
                  children: <Widget>[
                    for (final (i, proposal) in view.pharmacyWithCounts.indexed)
                      _MedicineRow(
                        proposal: proposal,
                        checked: !view.excludedItems.contains(i),
                        onChanged: busy || !view.addToPharmacy
                            ? null
                            : () => controller.toggleItem(i),
                        onCount: busy || !view.addToPharmacy
                            ? null
                            : () => _askCount(i, proposal),
                      ),
                  ],
                ),
              ),
            ),
          ] else if (receipt.items.isNotEmpty) ...<Widget>[
            const SizedBox(height: ZadSpacing.lg),
            Text(
              // Groceries go into the pantry and medicines into the
              // pharmacy; a restaurant bill's lines are meals.
              'الأصناف اللي قريتها (${receipt.items.length}) — للمراجعة بس',
              style: ZadType.labelSmall.copyWith(color: ZadColors.inkMuted),
            ),
            const SizedBox(height: ZadSpacing.sm),
            ConstrainedBox(
              constraints: const BoxConstraints(maxHeight: 160),
              child: SingleChildScrollView(
                child: Column(
                  children: <Widget>[
                    for (final item in receipt.items) _ItemRow(item: item),
                  ],
                ),
              ),
            ),
          ],
        ],

        const SizedBox(height: ZadSpacing.xl),
        if (receipt.type.isPurchase)
          FilledButton(
            onPressed: busy || _parsedTotal == null
                ? null
                : () => _save(controller.saveAsTransaction),
            child: busy
                ? const _ButtonSpinner()
                : Text(switch (view) {
                    _ when view.excludedItems.length >= receipt.items.length =>
                      'احفظ كمصروف',
                    _ when view.offersPantry && view.addToPantry =>
                      'احفظ وضيف للمخزن',
                    _ when view.offersPharmacy && view.addToPharmacy =>
                      'احفظ وضيف للصيدلية',
                    _ => 'احفظ كمصروف',
                  }),
          )
        else
          FilledButton(
            onPressed: busy || _parsedTotal == null
                ? null
                : () => _save(controller.useAsMonthlyLimit),
            child: busy ? const _ButtonSpinner() : const Text('خليها ميزانيتي'),
          ),
        const SizedBox(height: ZadSpacing.sm),
        TextButton(
          onPressed: busy ? null : controller.reset,
          child: const Text('صوّر تاني'),
        ),
        // One small native ad, below every action with clear space so it is
        // never tapped for a button. It takes no room until an ad loads, and
        // there is none in kids mode or where ads are off.
        if (receipt.type.isPurchase) const ZadNativeAd(gap: ZadSpacing.xxl),
      ],
    );
  }

  Future<void> _save(Future<bool> Function() write) async {
    final messenger = ScaffoldMessenger.maybeOf(context);
    final saved = await write();
    if (!mounted) return;
    if (saved) {
      // Said on the screen underneath, which outlives this sheet.
      final after = ref.read(scanControllerProvider);
      final stocked = after.savedQueued
          ? 'اتسجل المصروف، والأصناف هتدخل أول ما النت يرجع.'
          : _intakeMessage(after.lastIntake) ??
                _pharmacyMessage(after.lastPharmacyIntake);
      final left = after.cashLeft;
      final said = <String>[
        ?stocked,
        if (left != null) context.l10n.cashLeftRecorded(cashFigure(left)),
      ].join('\n');
      if (said.isNotEmpty) {
        messenger?.showSnackBar(SnackBar(content: Text(said)));
      }
      ref.read(uiSoundsProvider.notifier).play(UiSound.scan);
      await HapticFeedback.mediumImpact();
      final interstitials = ref.read(interstitialsProvider);
      if (mounted) Navigator.of(context).pop();
      // After the sheet is gone, never over the reading (owner 11/11).
      unawaited(interstitials.atBreak(InterstitialBreak.scanSaved));
    }
  }

  /// What the pantry got, in one line — or that it got nothing.
  static String? _intakeMessage(PantryIntakeResult? intake) {
    if (intake == null) return null;
    final parts = <String>[
      if (intake.added > 0) '${intake.added} جديد',
      if (intake.toppedUp > 0) '${intake.toppedUp} زادت كميته',
      if (intake.ticked > 0) '${intake.ticked} اتشال من المشتريات',
    ];
    if (parts.isEmpty) return null;
    return 'اتسجل المصروف — المخزن: ${parts.join('، ')}.';
  }

  /// What the pharmacy got, in one line — including what it did not.
  static String? _pharmacyMessage(PharmacyIntakeResult? intake) {
    if (intake == null) return null;
    if (intake.failed) {
      return 'المصروف اتسجل، بس مش كل الأدوية دخلت الصيدلية. راجعها من البيت.';
    }
    final parts = <String>[
      if (intake.added > 0) '${intake.added} جديد',
      if (intake.toppedUp > 0) '${intake.toppedUp} زاد رصيده',
      if (intake.ticked > 0) '${intake.ticked} اتشال من المشتريات',
      if (intake.uncounted > 0) '${intake.uncounted} من غير عدد مازادش',
    ];
    if (parts.isEmpty) return null;
    return 'اتسجل المصروف — الصيدلية: ${parts.join('، ')}.';
  }

  /// Asks how many units a line adds, and keeps the answer.
  Future<void> _askCount(int index, RestockProposal proposal) async {
    final count = await showDialog<int>(
      context: context,
      builder: (_) => _CountDialog(proposal: proposal),
    );
    if (count != null && mounted) {
      ref.read(scanControllerProvider.notifier).setPharmacyCount(index, count);
    }
  }
}

/// One medicine line: where it goes, and how many it adds.
class _MedicineRow extends StatelessWidget {
  const new({
    required this.proposal,
    required this.checked,
    this.onChanged,
    this.onCount,
  });

  final RestockProposal proposal;
  final bool checked;
  final VoidCallback? onChanged;
  final VoidCallback? onCount;

  @override
  Widget build(BuildContext context) {
    final needsCount = proposal.needsCount;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: ZadSpacing.xs),
      child: Row(
        children: <Widget>[
          Checkbox(
            value: checked,
            onChanged: onChanged == null ? null : (_) => onChanged!(),
          ),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Text(
                  proposal.line.name,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: ZadType.bodySmall.copyWith(color: ZadColors.slate),
                ),
                Text(
                  // Which medicine it adds to, so a wrong match can be
                  // unticked before it changes somebody's count.
                  switch (proposal.medicine) {
                    final m? => 'يزيد: ${m.name}',
                    null => 'جديد في الصيدلية',
                  },
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: ZadType.labelSmall.copyWith(color: ZadColors.inkMuted),
                ),
              ],
            ),
          ),
          const SizedBox(width: ZadSpacing.sm),
          TextButton(
            onPressed: checked ? onCount : null,
            style: TextButton.styleFrom(
              foregroundColor: needsCount
                  ? ZadColors.mustardOchre
                  : ZadColors.green700,
            ),
            child: Text(
              needsCount
                  ? 'كام ${proposal.unit}؟'
                  : '+${proposal.count} ${proposal.unit}',
            ),
          ),
        ],
      ),
    );
  }
}

/// How many units a line adds, typed by the customer.
class _CountDialog extends StatefulWidget {
  const new({required this.proposal});

  final RestockProposal proposal;

  @override
  State<_CountDialog> createState() => _CountDialogState();
}

class _CountDialogState extends State<_CountDialog> {
  late final TextEditingController _count = TextEditingController(
    text: widget.proposal.count?.toString() ?? '',
  );

  @override
  void dispose() {
    _count.dispose();
    super.dispose();
  }

  /// A whole count from 1 to the server's ceiling, in either digit set —
  /// an Arabic keyboard types ٣٠.
  int? get _parsed {
    final value = parseMoneyInput(_count.text);
    if (value == null || value != value.roundToDouble()) return null;
    final n = value.toInt();
    return n <= 10000 ? n : null;
  }

  @override
  Widget build(BuildContext context) {
    final p = widget.proposal;
    return AlertDialog(
      title: Text('كام ${p.unit}؟', style: ZadType.titleMedium),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Text(
            '${p.line.name} — عدد العلب × اللي في العلبة الواحدة.',
            style: ZadType.bodySmall.copyWith(color: ZadColors.inkMuted),
          ),
          const SizedBox(height: ZadSpacing.md),
          TextField(
            controller: _count,
            autofocus: true,
            keyboardType: TextInputType.number,
            textDirection: TextDirection.ltr,
            decoration: InputDecoration(suffixText: p.unit),
            onChanged: (_) => setState(() {}),
          ),
        ],
      ),
      actions: <Widget>[
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: const Text('إلغاء'),
        ),
        FilledButton(
          onPressed: _parsed == null
              ? null
              : () => Navigator.of(context).pop(_parsed),
          child: const Text('تمام'),
        ),
      ],
    );
  }
}

class _ItemRow extends StatelessWidget {
  const new({
    required this.item,
    this.checked,
    this.onChanged,
    this.toPharmacy = false,
  });

  final ScannedReceiptItem item;

  /// A medicine on a shop's receipt: it goes to the pharmacy, not the pantry.
  final bool toPharmacy;

  /// Whether the line goes into the pantry; null for a review-only row.
  final bool? checked;

  /// Ticks or unticks it; null when it cannot be changed right now.
  final VoidCallback? onChanged;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.symmetric(vertical: ZadSpacing.xs),
    child: Row(
      children: <Widget>[
        if (checked case final value?)
          Checkbox(
            value: value,
            onChanged: onChanged == null ? null : (_) => onChanged!(),
          ),
        Expanded(
          child: Text(
            item.name,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: ZadType.bodySmall.copyWith(color: ZadColors.slate),
          ),
        ),
        if (toPharmacy) ...<Widget>[
          const SizedBox(width: ZadSpacing.sm),
          Text(
            context.l10n.scanLineToPharmacy,
            style: ZadType.labelSmall.copyWith(color: ZadColors.inkMuted),
          ),
        ],
        const SizedBox(width: ZadSpacing.sm),
        Text(
          _plain(item.price),
          style: ZadType.figure(13).copyWith(color: ZadColors.inkMuted),
        ),
      ],
    ),
  );
}

class _ButtonSpinner extends StatelessWidget {
  const new();

  @override
  Widget build(BuildContext context) => const SizedBox(
    width: 18,
    height: 18,
    child: CircularProgressIndicator(strokeWidth: 2),
  );
}

/// A tinted question with its choices.
Widget _questionBox({required String text, required List<Widget> choices}) =>
    DecoratedBox(
      decoration: BoxDecoration(
        color: ZadColors.mustardOchre.withValues(alpha: 0.10),
        borderRadius: BorderRadius.circular(ZadRadii.card),
      ),
      child: Padding(
        padding: const EdgeInsets.all(ZadSpacing.md),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Text(text, style: ZadType.bodyMedium),
            const SizedBox(height: ZadSpacing.sm),
            Wrap(spacing: ZadSpacing.sm, children: choices),
          ],
        ),
      ),
    );

/// A figure with no grouping separators, for an editable field.
String _plain(double value) {
  final rounded = value.asMoney;
  return rounded == rounded.roundToDouble()
      ? rounded.toStringAsFixed(0)
      : NumberFormat('0.##', 'en').format(rounded);
}

/// The three ways a receipt is paid, as the sheet offers them. A mobile
/// wallet or a bank transfer is a payment from the bank account; its name
/// is the account's market's (InstaPay in Egypt, STC Pay in Saudi Arabia).
List<(Wallet, String)> receiptWallets(ZadL10n l, String? country) =>
    <(Wallet, String)>[
      (Wallet.card, 'فيزا / بطاقة'),
      (Wallet.cash, 'كاش'),
      (Wallet.bank, bankWalletLabel(l, country)),
    ];
