// The disclosure before notification access: what Play wants seen before the
// yes is on screen without opening anything; the long text is folded.

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:zad/core/l10n/generated/zad_l10n.dart';
import 'package:zad/shared/bank/presentation/bank_disclosure.dart';

void main() {
  testWidgets('the essentials are visible, the detail opens on a tap', (
    tester,
  ) async {
    bool? agreed;
    await tester.pumpWidget(
      MaterialApp(
        locale: const Locale('en'),
        supportedLocales: ZadL10n.supportedLocales,
        localizationsDelegates: ZadL10n.localizationsDelegates,
        home: Builder(
          builder: (context) => TextButton(
            onPressed: () async => agreed = await discloseBankReading(context),
            child: const Text('go'),
          ),
        ),
      ),
    );
    await tester.tap(find.text('go'));
    await tester.pumpAndSettle();

    final l = lookupZadL10n(const Locale('en'));
    for (final line in <String>[
      l.bankDiscloseReads,
      l.bankDiscloseSends,
      l.bankDiscloseWhy,
      l.bankDiscloseOtp,
      l.bankDiscloseOff,
      l.bankDiscloseTls,
    ]) {
      expect(find.text(line), findsOneWidget);
    }
    expect(find.text(l.bankDiscloseBody), findsNothing);

    await tester.ensureVisible(find.text(l.bankDiscloseMore));
    await tester.tap(find.text(l.bankDiscloseMore));
    await tester.pumpAndSettle();
    expect(find.text(l.bankDiscloseBody), findsOneWidget);

    await tester.tap(find.text(l.locationDiscloseDecline));
    await tester.pumpAndSettle();
    expect(agreed, isFalse);
  });
}
