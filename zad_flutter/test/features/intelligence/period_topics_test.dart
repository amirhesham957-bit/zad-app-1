// The period report's other topics: the pantry as it stands, recorded doses,
// and the family members who agreed to share their spending.

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:timezone/data/latest_all.dart' as tz_data;
import 'package:zad/core/data/providers.dart';
import 'package:zad/core/design/zad_theme.dart';
import 'package:zad/core/l10n/l10n.dart';
import 'package:zad/features/intelligence/application/period_topics.dart';
import 'package:zad/features/intelligence/presentation/period_report_screen.dart';
import 'package:zad/shared/budget/application/budget_controller.dart';
import 'package:zad/shared/inventory/application/pantry_controller.dart';
import 'package:zad/shared/market/application/account_time_zone.dart';
import 'package:zad/shared/transactions/application/transactions_controller.dart';

import '../../support/quiet_household.dart';

class _Txns extends TransactionsController {
  @override
  TransactionsView build() => const TransactionsView();
}

class _Budget extends BudgetController {
  @override
  BudgetView build() => const BudgetView();
}

void main() {
  setUpAll(tz_data.initializeTimeZones);

  testWidgets('each topic says its own, and only shared members count', (
    tester,
  ) async {
    tester.view
      ..physicalSize = const Size(1080, 2400)
      ..devicePixelRatio = 2.5;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          nowProvider.overrideWithValue(() => DateTime.utc(2026, 12, 5)),
          accountTimeZoneProvider.overrideWithValue('Africa/Cairo'),
          transactionsControllerProvider.overrideWith(_Txns.new),
          budgetControllerProvider.overrideWith(_Budget.new),
          pantryControllerProvider.overrideWith(QuietPantry.new),
          periodDosesProvider.overrideWith(
            (ref, days) async => <MedicineDoses>[
              (name: 'شراب', taken: 4, out: true),
            ],
          ),
          familySpendingProvider.overrideWith(
            (ref) async => <SharedSpending>[
              (name: 'ماما', spent: 300, top: const []),
            ],
          ),
        ],
        child: MaterialApp(
          theme: ZadTheme.light(),
          locale: const Locale('ar'),
          supportedLocales: ZadL10n.supportedLocales,
          localizationsDelegates: ZadL10n.localizationsDelegates,
          home: const PeriodReportScreen(),
        ),
      ),
    );
    await tester.pumpAndSettle();

    await tester.tap(find.widgetWithText(ChoiceChip, 'المخزن'));
    await tester.pumpAndSettle();
    expect(find.text('المخزن فاضي.'), findsOneWidget);

    await tester.tap(find.widgetWithText(ChoiceChip, 'الصيدلية'));
    await tester.pumpAndSettle();
    expect(find.text('شراب: 4 جرعة مسجّلة'), findsOneWidget);
    expect(find.text('شراب خلص.'), findsOneWidget);

    await tester.tap(find.widgetWithText(ChoiceChip, 'العيلة'));
    await tester.pumpAndSettle();
    expect(find.textContaining('ماما · 300'), findsOneWidget);
    expect(find.text('آخر ٣٠ يوم. اللي شارك مصروفه معاك بس.'), findsOneWidget);
  });
}
