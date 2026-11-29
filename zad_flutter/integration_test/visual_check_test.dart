// Opens the screens the owner reviews by eye — the welcome, then الرئيسية،
// فلوسي، بيتي، عيلتي — on a real Android emulator and screenshots each.
// Runs only in .github/workflows/emulator-visual-check.yml (cloud); never
// build or run an emulator in the codespace. No server: same offline world as
// test/app/shell_walkthrough_test.dart.

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:timezone/data/latest_all.dart' as tz_data;
import 'package:zad/app/shell/zad_bottom_nav_bar.dart';
import 'package:zad/app/wiring/zad_wiring.dart';
import 'package:zad/core/design/components/zad_idle_motion.dart';
import 'package:zad/core/design/components/zad_network_image.dart';
import 'package:zad/shared/inventory/presentation/item_photo.dart';
import 'package:zad/app/zad_shell.dart';
import 'package:zad/core/design/zad_theme.dart';
import 'package:zad/features/onboarding/presentation/intro_screen.dart';

import '../test/support/shell_harness.dart';

void main() {
  final binding = IntegrationTestWidgetsFlutterBinding.ensureInitialized();
  final harness = ShellHarness();

  setUpAll(() async {
    // What bootstrap() does on the phone and test/flutter_test_config.dart does
    // in tests: without it the late ZadSlots are unset and Home throws.
    wireZad();
    ZadNetworkImage.diskCache = false;
    ZadItemPhoto.loops = false;
    ZadIdleMotion.loops = false;
    tz_data.initializeTimeZones();
    await initializeDateFormatting('ar');
    await harness.open();
  });

  Future<void> shot(WidgetTester tester, String name) async {
    for (var i = 0; i < 8; i++) {
      await tester.pump(const Duration(milliseconds: 150));
    }
    await binding.takeScreenshot(name);
  }

  Widget app(ProviderContainer container, Widget home) =>
      UncontrolledProviderScope(
        container: container,
        child: MaterialApp(
          theme: ZadTheme.light(),
          locale: const Locale('ar'),
          home: Directionality(textDirection: TextDirection.rtl, child: home),
        ),
      );

  testWidgets('welcome, الرئيسية، فلوسي، بيتي، عيلتي', (tester) async {
    await binding.convertFlutterSurfaceToImage();

    final container = harness.container('user-1');
    addTearDown(container.dispose);

    // The welcome: what a phone that has never seen Zad is shown first.
    await tester.pumpWidget(app(container, const IntroScreen()));
    await shot(tester, '00_welcome');
    for (var page = 1; page <= 3; page++) {
      final next = find.byType(FilledButton);
      if (next.evaluate().isEmpty) break;
      await tester.tap(next.first, warnIfMissed: false);
      await shot(tester, '0${page}_welcome_page_$page');
    }

    await tester.pumpWidget(app(container, const ZadShell()));
    await shot(tester, '10_home');

    ZadBottomNavBar bar() =>
        tester.widget<ZadBottomNavBar>(find.byType(ZadBottomNavBar));
    var n = 11;
    for (final (tab, name) in <(ZadNavDestination, String)>[
      (ZadNavDestination.money, 'money'),
      (ZadNavDestination.inventory, 'inventory'),
      (ZadNavDestination.family, 'family'),
    ]) {
      bar().onNavigate(tab);
      await shot(tester, '${n++}_$name');
    }
  });
}
