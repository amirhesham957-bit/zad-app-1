/// «تقرير عن مدة» (item 54): a week, a month or three months, for the whole
/// account or for one person money was spent for. Every figure is counted
/// from the rows on the phone; with too few of them it says so instead.
///
/// Sharing the PDF is an ad break for a free account only
/// ([InterstitialBreak.reportExport]); the pacer and the plan decide.
library;

import 'dart:async';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart' show rootBundle;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart' show NumberFormat;
import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';
import 'package:timezone/timezone.dart' as tz;
import 'package:zad/core/data/providers.dart';
import 'package:zad/core/design/tokens/zad_spacing.dart';
import 'package:zad/core/design/tokens/zad_typography.dart';
import 'package:zad/core/l10n/l10n.dart';
import 'package:zad/features/intelligence/application/period_topics.dart';
import 'package:zad/features/intelligence/data/monthly_report_pdf.dart'
    show monthlyReportFontAsset;
import 'package:zad/features/intelligence/data/period_report_pdf.dart';
import 'package:zad/features/intelligence/domain/period_report.dart';
import 'package:zad/shared/ads/application/interstitials.dart';
import 'package:zad/shared/budget/application/budget_controller.dart';
import 'package:zad/shared/inventory/application/pantry_controller.dart';
import 'package:zad/shared/market/application/account_time_zone.dart';
import 'package:zad/shared/transactions/application/transactions_controller.dart';

/// Opens the screen.
Future<void> showPeriodReport(BuildContext context) => Navigator.of(context)
    .push<void>(
      MaterialPageRoute<void>(builder: (_) => const PeriodReportScreen()),
    );

/// The screen.
class PeriodReportScreen extends ConsumerStatefulWidget {
  /// Creates it.
  const new({super.key});

  @override
  ConsumerState<PeriodReportScreen> createState() => _PeriodReportState();
}

/// What the report is about.
enum ReportTopic {
  /// Money spent.
  spending,

  /// The pantry as it stands.
  pantry,

  /// Doses recorded.
  pharmacy,

  /// The family members who share their spending.
  family,
}

typedef _View = ({
  bool ready,
  List<String> lines,
  List<(String, List<ReportBar>)> sections,
});

class _PeriodReportState extends ConsumerState<PeriodReportScreen> {
  ReportTopic _topic = ReportTopic.spending;
  int _days = 30;
  String? _person;
  bool _sharing = false;

  /// The report as text lines and bar lists, shared by screen and PDF.
  ({
    PeriodReport report,
    List<String> lines,
    List<(String, List<ReportBar>)> sections,
  })
  _read(BuildContext context) {
    final l = context.l10n;
    final zone = tz.getLocation(ref.watch(accountTimeZoneProvider));
    final now = tz.TZDateTime.from(ref.watch(nowProvider)().toUtc(), zone);
    final report = PeriodReport.of(
      ref.watch(transactionsControllerProvider).rows,
      today: DateTime.utc(now.year, now.month, now.day),
      local: (t) => tz.TZDateTime.from(t.toUtc(), zone),
      days: _days,
      person: _person,
    );
    final currency = ref.watch(budgetControllerProvider).snapshot?.currency;
    String money(double v) =>
        '${NumberFormat('#,##0.##', 'en').format(v)} ${currency ?? ''}'.trim();
    String day(DateTime d) => '${d.day}/${d.month}';
    final change = report.changePct;
    final lines = <String>[
      l.periodReportRange(day(report.from), day(report.to)),
      ?_person,
      '${l.periodReportTotal}: ${money(report.total)}',
      l.periodReportCount(report.count),
      if (!report.enough)
        l.periodReportTooFew
      else if (change != null)
        l.periodReportChange(change > 0 ? '+$change' : '$change'),
    ];
    final peak = report.daily.fold<double>(
      0,
      (max, d) => d.$2 > max ? d.$2 : max,
    );
    final sections = <(String, List<ReportBar>)>[
      if (report.enough)
        (
          l.periodReportByCategory,
          <ReportBar>[
            for (final (name, amount) in report.categories)
              (
                '$name · ${money(amount)} · ${report.share(amount)}%',
                amount / report.total,
              ),
          ],
        ),
      if (peak > 0)
        (
          l.periodReportByDay,
          <ReportBar>[
            // Days with nothing spent are left out of the list.
            for (final (date, amount) in report.daily)
              if (amount > 0)
                ('${day(date)} · ${money(amount)}', amount / peak),
          ],
        ),
    ];
    return (report: report, lines: lines, sections: sections);
  }

  /// The pantry now: counts, then what is out or running low.
  _View _pantry(BuildContext context) {
    final l = context.l10n;
    final pantry = ref.watch(pantryControllerProvider);
    final items = pantry.items;
    if (items.isEmpty) {
      return (
        ready: false,
        lines: <String>[l.periodPantryEmpty],
        sections: const <(String, List<ReportBar>)>[],
      );
    }
    final low = pantry.lowStock;
    return (
      ready: true,
      lines: <String>[
        l.periodPantryNow,
        l.periodPantryCounts(items.length, low.length),
        for (final item in low) '• ${item.itemName}',
      ],
      sections: <(String, List<ReportBar>)>[
        (
          l.periodPantryShare,
          <ReportBar>[
            ('${low.length}/${items.length}', low.length / items.length),
          ],
        ),
      ],
    );
  }

  /// Doses recorded over the period; a count, not a judgement.
  _View _pharmacy(BuildContext context) {
    final l = context.l10n;
    final doses = ref.watch(periodDosesProvider(_days)).value;
    if (doses == null || doses.isEmpty) {
      return (
        ready: false,
        lines: <String>[l.periodPharmacyEmpty],
        sections: const <(String, List<ReportBar>)>[],
      );
    }
    final most = doses.fold<int>(0, (m, d) => d.taken > m ? d.taken : m);
    return (
      ready: true,
      lines: <String>[
        l.periodDosesNote,
        for (final d in doses)
          if (d.out) l.periodMedicineOut(d.name),
      ],
      sections: <(String, List<ReportBar>)>[
        (
          l.periodTopicPharmacy,
          <ReportBar>[
            for (final d in doses)
              (
                l.periodDosesLine(d.name, d.taken),
                most == 0 ? 0 : d.taken / most,
              ),
          ],
        ),
      ],
    );
  }

  /// This account and the members who agreed, over thirty days.
  _View _family(BuildContext context, String Function(double) money) {
    final l = context.l10n;
    final shared = ref.watch(familySpendingProvider).value;
    if (shared == null || shared.isEmpty) {
      return (
        ready: false,
        lines: <String>[l.periodFamilyEmpty],
        sections: const <(String, List<ReportBar>)>[],
      );
    }
    final mine = _spendingReport(context, days: 30, person: null).total;
    final people = <(String, double)>[
      (l.periodFamilyMe, mine),
      for (final m in shared) (m.name, m.spent),
    ];
    final total = people.fold<double>(0, (sum, p) => sum + p.$2);
    return (
      ready: true,
      lines: <String>[l.periodFamilyNote, l.periodFamilyTotal(money(total))],
      sections: <(String, List<ReportBar>)>[
        (
          l.periodTopicFamily,
          <ReportBar>[
            for (final (name, spent) in people)
              ('$name · ${money(spent)}', total > 0 ? spent / total : 0),
          ],
        ),
      ],
    );
  }

  PeriodReport _spendingReport(
    BuildContext context, {
    required int days,
    required String? person,
  }) {
    final zone = tz.getLocation(ref.watch(accountTimeZoneProvider));
    final now = tz.TZDateTime.from(ref.watch(nowProvider)().toUtc(), zone);
    return PeriodReport.of(
      ref.watch(transactionsControllerProvider).rows,
      today: DateTime.utc(now.year, now.month, now.day),
      local: (t) => tz.TZDateTime.from(t.toUtc(), zone),
      days: days,
      person: person,
    );
  }

  Future<void> _share(
    List<String> lines,
    List<(String, List<ReportBar>)> sections,
  ) async {
    if (_sharing) return;
    setState(() => _sharing = true);
    final l = context.l10n;
    final messenger = ScaffoldMessenger.of(context);
    try {
      await ref
          .read(interstitialsProvider)
          .atBreak(InterstitialBreak.reportExport);
      final bytes = await buildPeriodReportPdf(
        font: await rootBundle.load(monthlyReportFontAsset),
        title: l.periodReportTitle,
        lines: lines,
        sections: sections,
      );
      final dir = await getTemporaryDirectory();
      final file = File('${dir.path}/zad_period_report.pdf');
      await file.writeAsBytes(bytes, flush: true);
      await SharePlus.instance.share(
        ShareParams(
          files: <XFile>[XFile(file.path, mimeType: 'application/pdf')],
          title: l.periodReportTitle,
        ),
      );
    } on Object catch (e) {
      debugPrint('period report share failed: $e');
      messenger.showSnackBar(SnackBar(content: Text(l.periodReportFailed)));
    } finally {
      if (mounted) setState(() => _sharing = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final people = reportPeople(ref.watch(transactionsControllerProvider).rows);
    final spending = _read(context);
    final currency = ref.watch(budgetControllerProvider).snapshot?.currency;
    String money(double v) =>
        '${NumberFormat('#,##0.##', 'en').format(v)} ${currency ?? ''}'.trim();
    final view = switch (_topic) {
      ReportTopic.spending => (
        ready: spending.report.count > 0,
        lines: spending.lines,
        sections: spending.sections,
      ),
      ReportTopic.pantry => _pantry(context),
      ReportTopic.pharmacy => _pharmacy(context),
      ReportTopic.family => _family(context, money),
    };
    return Scaffold(
      appBar: AppBar(title: Text(l.periodReportTitle)),
      body: ListView(
        padding: const EdgeInsets.all(ZadSpacing.gutter),
        children: <Widget>[
          Wrap(
            spacing: ZadSpacing.sm,
            children: <Widget>[
              for (final (topic, label) in <(ReportTopic, String)>[
                (ReportTopic.spending, l.periodTopicSpending),
                (ReportTopic.pantry, l.periodTopicPantry),
                (ReportTopic.pharmacy, l.periodTopicPharmacy),
                (ReportTopic.family, l.periodTopicFamily),
              ])
                ChoiceChip(
                  label: Text(label),
                  selected: _topic == topic,
                  onSelected: (_) => setState(() => _topic = topic),
                ),
            ],
          ),
          // The pantry is as it stands and the family figure is 30 days:
          // only spending and doses follow a period.
          if (_topic == ReportTopic.spending || _topic == ReportTopic.pharmacy)
            Wrap(
              spacing: ZadSpacing.sm,
              children: <Widget>[
                for (final (days, label) in <(int, String)>[
                  (7, l.periodReportWeek),
                  (30, l.periodReportMonth),
                  (90, l.periodReportQuarter),
                ])
                  ChoiceChip(
                    label: Text(label),
                    selected: _days == days,
                    onSelected: (_) => setState(() => _days = days),
                  ),
              ],
            ),
          if (_topic == ReportTopic.spending && people.isNotEmpty)
            Wrap(
              spacing: ZadSpacing.sm,
              children: <Widget>[
                for (final person in <String?>[null, ...people])
                  ChoiceChip(
                    label: Text(person ?? l.periodReportEveryone),
                    selected: _person == person,
                    onSelected: (_) => setState(() => _person = person),
                  ),
              ],
            ),
          const SizedBox(height: ZadSpacing.lg),
          for (final line in view.lines) Text(line, style: ZadType.bodyLarge),
          for (final (heading, bars) in view.sections) ...<Widget>[
            const SizedBox(height: ZadSpacing.lg),
            Text(heading, style: ZadType.titleMedium),
            for (final (label, fill) in bars)
              Padding(
                padding: const EdgeInsets.only(top: ZadSpacing.sm),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: <Widget>[
                    Text(label, style: ZadType.bodySmall),
                    const SizedBox(height: ZadSpacing.xs),
                    LinearProgressIndicator(value: fill, minHeight: 8),
                  ],
                ),
              ),
          ],
          const SizedBox(height: ZadSpacing.lg),
          FilledButton.icon(
            onPressed: _sharing || !view.ready
                ? null
                : () => unawaited(_share(view.lines, view.sections)),
            icon: const Icon(Icons.ios_share),
            label: Text(l.periodReportShare),
          ),
        ],
      ),
    );
  }
}
