// The bank scene (E7): one phase per health reading plus the guide step,
// in ar, ar_SA and en.

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:zad/core/l10n/l10n.dart';
import 'package:zad/features/bank/presentation/bank_scene.dart';
import 'package:zad/shared/bank/application/bank_access_controller.dart';
import 'package:zad/shared/orb/presentation/companion_orb.dart';

import '../../support/quiet_household.dart';

final RegExp _emoji = RegExp(
  r'[\u{1F300}-\u{1FAFF}\u{2600}-\u{27BF}]',
  unicode: true,
);

Future<void> _pump(
  WidgetTester tester,
  BankPhase phase, {
  Locale locale = const Locale('ar'),
}) async {
  await tester.pumpWidget(
    ProviderScope(
      overrides: quietOrbOverrides,
      child: MaterialApp(
        locale: locale,
        supportedLocales: ZadL10n.supportedLocales,
        localizationsDelegates: ZadL10n.localizationsDelegates,
        home: Scaffold(
          body: Center(
            child: SizedBox(width: 280, child: BankScene(phase: phase)),
          ),
        ),
      ),
    ),
  );
  await tester.pump(const Duration(milliseconds: 500));
}

String _line(WidgetTester tester, BankPhase phase) => tester
    .widget<Text>(
      find.descendant(
        of: find.byKey(ValueKey<String>('bank-scene-${phase.name}')),
        matching: find.byType(Text),
      ),
    )
    .data!;

void main() {
  testWidgets('notGranted: egyptian, Saudi override, english', (tester) async {
    await _pump(tester, BankPhase.notGranted);
    expect(find.textContaining('اسمح لي أقرا'), findsOneWidget);
    await _pump(tester, BankPhase.notGranted, locale: const Locale('ar', 'SA'));
    expect(find.textContaining('اسمح لي أقرأ'), findsOneWidget);
    await _pump(tester, BankPhase.notGranted, locale: const Locale('en'));
    expect(find.textContaining('read your bank notifications'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('silent: waiting, not a fault, in each language', (tester) async {
    await _pump(tester, BankPhase.silent);
    expect(find.textContaining('في انتظار أول إشعار'), findsOneWidget);
    await _pump(tester, BankPhase.silent, locale: const Locale('ar', 'SA'));
    expect(find.textContaining('في انتظار أول إشعار'), findsOneWidget);
    await _pump(tester, BankPhase.silent, locale: const Locale('en'));
    expect(
      find.textContaining('waiting for the first notification'),
      findsOneWidget,
    );
    expect(tester.takeException(), isNull);
  });

  testWidgets('stalled: egyptian, Saudi override, english', (tester) async {
    await _pump(tester, BankPhase.stalled);
    expect(find.textContaining('وقفت أشوف'), findsOneWidget);
    await _pump(tester, BankPhase.stalled, locale: const Locale('ar', 'SA'));
    expect(find.textContaining('وقفت أشوف'), findsOneWidget);
    await _pump(tester, BankPhase.stalled, locale: const Locale('en'));
    expect(find.textContaining('stopped seeing'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('flowing: egyptian, Saudi override, english', (tester) async {
    await _pump(tester, BankPhase.flowing);
    expect(find.textContaining('واصلة وأنا بسجّل معاك'), findsOneWidget);
    await _pump(tester, BankPhase.flowing, locale: const Locale('ar', 'SA'));
    expect(find.textContaining('أسجّل معك'), findsOneWidget);
    await _pump(tester, BankPhase.flowing, locale: const Locale('en'));
    expect(find.textContaining('coming in'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('guideStep: egyptian, Saudi override, english', (tester) async {
    await _pump(tester, BankPhase.guideStep);
    expect(find.textContaining('خطوة خطوة وأنا معاك'), findsOneWidget);
    await _pump(tester, BankPhase.guideStep, locale: const Locale('ar', 'SA'));
    expect(find.textContaining('وأنا معك'), findsOneWidget);
    await _pump(tester, BankPhase.guideStep, locale: const Locale('en'));
    expect(find.textContaining('One step at a time'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  test('every health reading has its own phase', () {
    expect(
      BankAccessHealth.values.map(bankPhaseOf).toSet().length,
      BankAccessHealth.values.length,
    );
  });

  testWidgets('no emoji, no ad, RTL: the orb leads on the right', (
    tester,
  ) async {
    for (final phase in BankPhase.values) {
      await _pump(tester, phase);
      expect(_emoji.hasMatch(_line(tester, phase)), isFalse);
    }
    expect(find.byKey(const ValueKey<String>('zad-scene-ad')), findsNothing);
    final orb = tester.getCenter(find.byType(CompanionOrb));
    final text = tester.getCenter(find.byType(Text));
    expect(orb.dx, greaterThan(text.dx));
    expect(tester.takeException(), isNull);
  });
}
