/// Kotlin's `MainScreen` chrome: the header on top, the screen, the floating
/// pill at the bottom, the drawer behind the menu square — drawn once here
/// and never by a screen.
///
/// The shell has four tabs — الرئيسية, فلوسي, بيتي, عيلتي. The bar shows three
/// of them and «القائمة» (the drawer) in فلوسي's old place (owner, 2026-12-04),
/// with the mic orb and the camera in the middle; فلوسي opens from the drawer
/// and Home. عقل زاد and every other section open over the shell from زاد's
/// brief or the drawer.
library;

import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:zad/app/account_restore.dart';
import 'package:zad/app/link/app_link.dart';
import 'package:zad/app/places_offers_screen.dart';
import 'package:zad/app/share/share_intake.dart';
import 'package:zad/app/share/share_router.dart';
import 'package:zad/app/shell/last_tab.dart';
import 'package:zad/app/shell/zad_bottom_nav_bar.dart';
import 'package:zad/app/shell/zad_chrome.dart';
import 'package:zad/app/shell/zad_pulse_bar.dart';
import 'package:zad/app/shell/zad_sky.dart';
import 'package:zad/app/shell/zad_tour.dart';
import 'package:zad/core/data/providers.dart';
import 'package:zad/core/design/components/zad_scroll_away.dart';
import 'package:zad/core/design/tokens/zad_colors.dart';
import 'package:zad/core/l10n/l10n.dart';
import 'package:zad/features/alerts/application/alerts_controller.dart';
import 'package:zad/features/bank/presentation/app_choice_screen.dart';
import 'package:zad/features/budget/presentation/budget_gate_screen.dart';
import 'package:zad/features/budget/presentation/finances_screen.dart';
import 'package:zad/features/chat/presentation/agent_screen_router.dart';
import 'package:zad/features/chat/presentation/chat_screen.dart';
import 'package:zad/features/family/presentation/family_dialogs.dart';
import 'package:zad/features/home/application/home_campaign.dart';
import 'package:zad/features/home/application/home_widget_controller.dart';
import 'package:zad/features/home/presentation/campaign_banner.dart';
import 'package:zad/features/home/presentation/essential_permissions.dart';
import 'package:zad/features/home/presentation/home_screen.dart';
import 'package:zad/features/home/presentation/season_header.dart';
import 'package:zad/features/home/presentation/sections_grid.dart';
import 'package:zad/features/household/presentation/household_screen.dart';
import 'package:zad/features/kids/presentation/kids_shell.dart';
import 'package:zad/features/notifications/presentation/notification_center_screen.dart';
import 'package:zad/features/onboarding/application/tour_controller.dart';
import 'package:zad/features/profile/presentation/profile_screen.dart';
import 'package:zad/features/scan/presentation/camera_screen.dart';
import 'package:zad/features/transactions/presentation/transactions_screen.dart';
import 'package:zad/features/voice/presentation/zad_voice_sheet.dart';
import 'package:zad/shared/alerts/application/local_reminders.dart';
import 'package:zad/shared/auth/application/session_controller.dart';
import 'package:zad/shared/bank/application/bank_access_controller.dart';
import 'package:zad/shared/bank/application/child_reading_gate.dart';
import 'package:zad/shared/billing/data/play_billing.dart';
import 'package:zad/shared/budget/application/budget_controller.dart';
import 'package:zad/shared/chat/application/chat_controller.dart';
import 'package:zad/shared/companion/application/companion_controller.dart';
import 'package:zad/shared/companion/application/pet_stage_provider.dart';
import 'package:zad/shared/companion/presentation/companion_pet.dart';
import 'package:zad/shared/companion/presentation/pet_stage.dart';
import 'package:zad/shared/family/application/family_controller.dart';
import 'package:zad/shared/glucose/application/glucose_controller.dart';
import 'package:zad/shared/kids/application/kids_mode_controller.dart';
import 'package:zad/shared/market/application/account_time_zone.dart';
import 'package:zad/shared/navigation/shell_navigation.dart';
import 'package:zad/shared/navigation/touched_sections.dart';
import 'package:zad/shared/navigation/zad_screens.dart';
import 'package:zad/shared/navigation/zad_slots.dart';
import 'package:zad/shared/notifications/application/notifications_controller.dart';
import 'package:zad/shared/pharmacy/application/pharmacy_controller.dart';
import 'package:zad/shared/presence/application/presence_controller.dart';
import 'package:zad/shared/profile/application/profile_controller.dart';
import 'package:zad/shared/quota/application/attempts_balance_provider.dart';
import 'package:zad/shared/quota/presentation/attempts_chip.dart';
import 'package:zad/shared/quota/presentation/out_of_attempts_host.dart';
import 'package:zad/shared/session/product_events.dart';
import 'package:zad/shared/settings/application/settings_controller.dart';
import 'package:zad/shared/sleep/application/sleep_sync.dart';
import 'package:zad/shared/sync/live_sync.dart';

/// Holds the tabs.
class ZadShell extends ConsumerStatefulWidget {
  /// Creates the shell.
  const new({super.key});

  @override
  ConsumerState<ZadShell> createState() => _ZadShellState();
}

class _ZadShellState extends ConsumerState<ZadShell> {
  final GlobalKey<ScaffoldState> _scaffold = GlobalKey<ScaffoldState>();

  ZadNavDestination _tab = ZadNavDestination.home;

  /// How far the open tab has scrolled into the header's large title, 0 at
  /// rest to 1 folded (ZAD_PLAN ١٠.٨: the large title folds into the bar).
  final ValueNotifier<double> _fold = ValueNotifier<double>(0);

  bool _onScroll(ScrollNotification n) {
    final m = n.metrics;
    if (m.axis == Axis.vertical && n is ScrollUpdateNotification) {
      _fold.value = (m.pixels / headerFoldDistance).clamp(0.0, 1.0);
    }
    return false;
  }

  // فلوسي, بيتي and عيلتي fetch when they first build, so each is built on
  // its first visit and then kept — an IndexedStack builds every child up
  // front, and a launch should not spend a round of network on tabs nobody
  // opened.
  final Set<ZadNavDestination> _opened = <ZadNavDestination>{
    ZadNavDestination.home,
  };

  static const List<ZadNavDestination> _tabs = <ZadNavDestination>[
    ZadNavDestination.home,
    ZadNavDestination.money,
    ZadNavDestination.inventory,
    ZadNavDestination.family,
  ];

  @override
  void initState() {
    super.initState();
    logAppOpen(ref.read(productEventsProvider));
    // Where the customer was before Android killed the backgrounded app
    // (last_tab.dart) — not الرئيسية every time.
    try {
      _tab = readLastTab(
        ref.read(localStoreProvider).device,
        ref.read(nowProvider)(),
      );
      _opened.add(_tab);
    } on Object {
      _tab = ZadNavDestination.home;
    }
    // The shell exists only while somebody is signed in, which is exactly
    // when this device's token belongs on an account. After the first frame:
    // starting changes provider state, and the permission prompt should come
    // over a drawn screen, not a blank one.
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      if (!mounted) return;
      await offerAccountRestore(context, ref);
      if (!mounted) return;
      _startBilling();
      // «شارك لزاد» (share_router.dart): the share that opened the app, and
      // every one after. First, before any permission prompt — the customer
      // came for what they shared.
      final share = ref.read(shareIntakeProvider);
      _share = share;
      unawaited(
        share.listen((item) {
          if (mounted) unawaited(openShared(context, ref, item));
        }),
      );
      final links = ref.read(appLinkIntakeProvider);
      _links = links;
      unawaited(links.listen(_openAppLink));
      final alerts = ref.read(alertsControllerProvider.notifier);
      await alerts.start();
      // ج١.٢: explain first, then the system dialog (from the sheet).
      if (mounted) await maybeShowPermissionsIntro(context, ref);
      // بند ٦٠: once, to whoever already gave notification access.
      if (mounted) await maybeAskAppChoice(context, ref);
      // The guided tour, once per phone, right after the first steps.
      if (mounted && ref.read(tourDueProvider)) {
        // Seen only once it has been finished or skipped: if the app dies
        // mid-tour it is still due on the next launch.
        await showZadTour(context);
        if (mounted) ref.read(tourControllerProvider.notifier).markSeen();
      }
      // Kotlin's on-phone reminders: doses, tasbih at 17:00, seasons.
      if (mounted) await ref.read(localRemindersProvider).resyncAll();
      // بند ٥٠: تحليل السكر التراكمي ومواعيد الكشف.
      if (mounted) await ref.read(glucoseCareSyncProvider)();
      // إيقاع النوم (الشريحة ٣٧): نافذة النوم من قفل الشاشة، مرة في اليوم.
      if (mounted) unawaited(ref.read(sleepSyncProvider).sync());
      if (mounted) await alerts.greetMorning();
    });
    // A figure changed from Telegram or a confirmed bank notification shows
    // without a pull (live_sync.dart).
    try {
      final userId = ref.read(sessionControllerProvider);
      if (userId != null) {
        // In a family the pantry and the list are the household's: the sync
        // hears them by family too, and starts again on joining or leaving.
        final familyId = ref.read(
          familyControllerProvider.select((v) => v.family?.id),
        );
        final live = ref.read(liveSyncProvider)
          ..start(userId, familyId: familyId);
        _live = live;
        ref.listenManual(
          familyControllerProvider.select((v) => v.family?.id),
          (_, id) => live.start(userId, familyId: id),
        );
      }
    } on Object catch (e) {
      // No Supabase client (a test): screens refresh on open as before.
      debugPrint('[live] not started: $e');
    }
    // Back to the app in the morning is a first open too.
    _lifecycle = AppLifecycleListener(
      onHide: () {
        try {
          unawaited(
            saveLastTab(
              ref.read(localStoreProvider).device,
              _tab,
              ref.read(nowProvider)(),
            ),
          );
        } on Object {
          // No store (a test): nothing to remember.
        }
      },
      onResume: () {
        if (!mounted) return;
        logAppOpen(ref.read(productEventsProvider));
        // Back from the system's pages: look at notification access again,
        // and ask Android to rebind the listener if it let go.
        try {
          unawaited(ref.read(bankAccessControllerProvider.notifier).refresh());
        } on Object catch (e) {
          debugPrint('[bank] not rechecked: $e');
        }
        // Access may have just been given on the system's page.
        unawaited(maybeAskAppChoice(context, ref));
        unawaited(ref.read(alertsControllerProvider.notifier).greetMorning());
        // The medicines change from outside the app too: «امسح سيبرو» to the
        // Telegram bot deleted the row on the server (2026-10-05), and the
        // open app kept the medicine, its doses today and its local reminders
        // until a restart. One read of the table, no model call.
        unawaited(ref.read(pharmacyControllerProvider.notifier).refresh());
        // A cash payment can clear while the app is in the background.
        try {
          unawaited(ref.read(playBillingProvider).restore());
        } on Object {
          // No Supabase client (a test): no billing.
        }
      },
    );
  }

  /// Google Play: finishes the purchases an earlier session left unfinished
  /// (play_billing.dart), says so, and refreshes the balance after any grant
  /// — the paywall's own purchases included.
  void _startBilling() {
    try {
      final billing = ref.read(playBillingProvider);
      _billed = billing.results.listen((r) {
        if (!r.granted || !mounted) return;
        ref.invalidate(attemptsBalanceProvider);
        unawaited(ref.read(companionProvider.notifier).refresh());
        if (r.earlier) {
          ScaffoldMessenger.maybeOf(context)
              ?.showSnackBar(SnackBar(content: Text(r.message)));
        }
      });
      unawaited(billing.start());
    } on Object catch (e) {
      // No Supabase client (a test): no billing.
      debugPrint('[billing] not started: $e');
    }
  }

  StreamSubscription<BillingResult>? _billed;

  late final AppLifecycleListener _lifecycle;
  LiveSync? _live;
  ShareIntake? _share;
  AppLinkIntake? _links;

  /// Telegram's «افتح زاد» and a family invite. Kids mode has none of them.
  void _openAppLink(AppLink link) {
    if (!mounted || ref.read(kidsModeActiveProvider)) return;
    Navigator.of(context).popUntil((route) => route.isFirst);
    unawaited(switch (link.target) {
      AppLinkTarget.pet => showCompanionCareSheet(context),
      AppLinkTarget.deals => showPlacesOffers(
        context,
        PlacesOffersSection.offers,
      ),
      AppLinkTarget.rewards => ZadScreens.showPaywallScreen(context),
      AppLinkTarget.invite => showJoinFamilyDialog(
        context,
        ref,
        initialCode: link.code ?? '',
      ),
    });
  }

  @override
  void dispose() {
    _share?.close();
    _links?.close();
    unawaited(_live?.stop());
    unawaited(_billed?.cancel());
    _lifecycle.dispose();
    _fold.dispose();
    super.dispose();
  }

  void _show(ZadNavDestination tab) {
    if (tab != _tab) {
      unawaited(ref.read(productEventsProvider).log('tab.${tab.name}'));
    }
    // Each tab keeps its own offset; the header opens again and the next
    // scroll there sets it.
    if (tab != _tab) _fold.value = 0;
    setState(() {
      _tab = tab;
      _opened.add(tab);
    });
  }

  String get _title => switch (_tab) {
    ZadNavDestination.money => context.l10n.navMoney,
    ZadNavDestination.inventory => context.l10n.navHomeStock,
    ZadNavDestination.family => context.l10n.navMyFamily,
    ZadNavDestination.home => context.l10n.navHome,
  };

  Future<void> _openBrain() => ZadScreens.showBrainHub(context);

  /// A route id from the drawer or a section tile.
  Future<void> _go(String id) async {
    unawaited(ref.read(productEventsProvider).log('section.$id'));
    ref.read(touchedSectionsProvider.notifier).touch(id);
    switch (id) {
      case 'home':
        _show(ZadNavDestination.home);
      case 'budget':
        _show(ZadNavDestination.money);
      case 'inventory':
        _show(ZadNavDestination.inventory);
      case 'family':
        _show(ZadNavDestination.family);
      case 'assistant':
        await _openBrain();
      case 'deals':
        await showPlacesOffers(context, PlacesOffersSection.offers);
      default:
        for (final s in zadSections) {
          if (s.id == id) {
            await s.open(context);
            return;
          }
        }
    }
  }

  Future<void> _openCamera() => openZadCamera(context);

  static const MethodChannel _app = MethodChannel('zad/app');

  /// Back with nothing over the shell: another tab goes to الرئيسية, and
  /// الرئيسية hides the app. Letting Android finish the activity threw the
  /// Flutter engine away, so every return went through the splash again.
  void _back() {
    if (_tab != ZadNavDestination.home) {
      _show(ZadNavDestination.home);
      return;
    }
    unawaited(
      _app
          .invokeMethod<bool>('background')
          .then<void>((_) {}, onError: (Object _) => SystemNavigator.pop()),
    );
  }

  /// The mic orb: Kotlin's voice sheet — hold, speak, and زاد answers aloud.
  Future<void> _openVoice() => showZadVoiceSheet(context);

  Future<void> _openChat() => Navigator.of(context)
      .push<void>(MaterialPageRoute<void>(builder: (_) => const ChatScreen()));

  Future<void> _resolve(ShellTab request) async {
    switch (request) {
      case ShellTab.home:
      case ShellTab.proposals:
        // Kotlin lists the bank's waiting proposals on الرئيسية, and a
        // proposal's notification brings the customer there.
        _show(ZadNavDestination.home);
      case ShellTab.money:
        _show(ZadNavDestination.money);
      case ShellTab.assistant:
        await _openBrain();
      case ShellTab.inventory:
      case ShellTab.household:
        _show(ZadNavDestination.inventory);
      case ShellTab.chat:
        await _openChat();
      case ShellTab.glucose:
        await ZadScreens.showGlucoseScreen(context);
      case ShellTab.transactions:
        await Navigator.of(context).push<void>(
          MaterialPageRoute<void>(builder: (_) => const TransactionsScreen()),
        );
      case ShellTab.family:
        // A child's shell already shows the family's latest messages on its
        // home; the adults' family screen is not theirs to open.
        if (ref.read(kidsModeActiveProvider)) return;
        _show(ZadNavDestination.family);
    }
  }

  @override
  Widget build(BuildContext context) {
    // «وريني مواعيدي»: the agent's app_command, from whichever surface sent
    // the turn — the chat, the mic sheet, the brain card. Heard here, not in
    // ChatScreen, so a spoken request opens its screen without the chat being
    // open; pushed over whatever is showing, so back returns to it.
    ref.listen(agentCommandProvider, (previous, next) {
      if (next == null || next.serial == previous?.serial) return;
      openAgentScreen(context, ref, next.command);
    });

    // A destination asked for from outside — a tapped alert, a tile, "اسأل
    // زاد". Whatever was pushed over the shell is closed first, or the tab
    // would change behind it.
    ref.listen(shellNavigationProvider, (previous, next) async {
      if (next == null) return;
      Navigator.of(context).popUntil((route) => route.isFirst);
      ref.read(shellNavigationProvider.notifier).shown();
      await _resolve(next);
    });

    // The home-screen widget follows the balance and the newest rows.
    // And a child's account reads no notifications.
    ref
      ..watch(homeWidgetSyncProvider)
      ..watch(childReadingGateProvider);

    // Kids mode replaces the whole shell: home and family, nothing else.
    if (ref.watch(kidsModeActiveProvider)) return const KidsShell();
    // Who is home: checked on open and resume, for adults who share it.
    ref.watch(presenceWatcherProvider);
    final drawer = focusDrawer(
      zadDrawerEntries,
      ref.watch(touchedSectionsProvider),
      _tab.name,
    );

    // Kotlin's BudgetGateScreen: no money screen before the ceiling is
    // confirmed — decided only once the server has said so.
    final unconfirmed = ref.watch(
      budgetControllerProvider.select(
        (v) => v.snapshot != null && !v.snapshot!.limitConfirmed,
      ),
    );
    // A ceiling saved here but still queued (offline) counts as confirmed:
    // the gate must not trap the customer until the outbox drains.
    final confirmedHere = ref.watch(
      settingsControllerProvider.select(
        (v) => v.settings?.limitConfirmedAt != null,
      ),
    );
    if (unconfirmed && !confirmedHere) return const BudgetGateScreen();

    final unread = ref.watch(
      notificationsControllerProvider.select((v) => v.unread > 0),
    );
    final name = ref.watch(profileControllerProvider.select((v) => v.name));
    final avatar = ref.watch(
      profileControllerProvider.select((v) => v.avatarUrl),
    );

    // The ad sheet for a chat turn or a recording refused for want of
    // attempts, wherever it was sent from.
    return PetStageShell(
      stage: ref.watch(petStageProvider),
      child: OutOfAttemptsHost(
        child: PopScope(
          canPop: false,
          onPopInvokedWithResult: (didPop, _) {
            if (!didPop) _back();
          },
          child: DecoratedBox(
            // Kotlin paints the canvas once, behind the whole scaffold.
            decoration: BoxDecoration(gradient: ZadColors.canvas),
            child: Scaffold(
              key: _scaffold,
              backgroundColor: Colors.transparent,
              onDrawerChanged: (open) =>
                  ref.read(petStageProvider).drawer(open: open),
              drawer: ZadDrawer(
                current: _tab.name,
                entries: drawer.shown,
                more: drawer.more,
                userName: name,
                avatarUrl: avatar,
                onNavigate: (id) {
                  _scaffold.currentState?.closeDrawer();
                  unawaited(_go(id));
                },
                onProfile: () {
                  _scaffold.currentState?.closeDrawer();
                  unawaited(showProfileScreen(context));
                },
              ),
              body: Column(
                children: <Widget>[
                  ZadTopHeader(
                    title: _title,
                    hasUnreadNotifications: unread,
                    avatarUrl: avatar,
                    onOpenDrawer: () => _scaffold.currentState?.openDrawer(),
                    onNotifications: () =>
                        unawaited(showNotificationCenter(context)),
                    onAvatar: () => unawaited(showProfileScreen(context)),
                    balance: const AttemptsChip(),
                    season: const SeasonHeaderLayer(),
                    fold: _fold,
                    sky: skyPhaseAt(
                      ref.watch(accountTimeZoneProvider),
                      ref.read(nowProvider)(),
                    ),
                  ),
                  const ZadPulseBar(),
                  Expanded(
                    // The header above already stands clear of the status bar:
                    // left in, each tab's SafeArea added it a second time, an
                    // empty band over فلوسي's and بيتي's tabs.
                    child: MediaQuery.removePadding(
                      context: context,
                      removeTop: true,
                      child: NotificationListener<ScrollNotification>(
                        onNotification: _onScroll,
                        child: ZadScrollAwayScope(
                          resetWhenChanged: _tab,
                          child: _tabStack(),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              bottomNavigationBar: ZadBottomNavBar(
                current: _tab,
                onNavigate: _show,
                onOpenCamera: () => unawaited(_openCamera()),
                onOpenVoice: () => unawaited(_openVoice()),
                onOpenDrawer: () => _scaffold.currentState?.openDrawer(),
                // The occasion's colours on the bar every screen shares.
                accent: campaignGradient(ref.watch(homeCampaignProvider)),
              ),
            ),
          ),
        ),
      ),
    );
  }

  // IndexedStack, not a rebuild per tab: each screen's controller reads its
  // cache in build, and swapping the subtree would throw away a scrolled list
  // and re-read Hive on every switch back.
  Widget _tabStack() => IndexedStack(
    index: _tabs.indexOf(_tab),
    children: <Widget>[
      HomeScreen(
        onOpenVoice: () => unawaited(_openVoice()),
        onOpenCamera: () => unawaited(_openCamera()),
      ),
      if (_opened.contains(ZadNavDestination.money))
        const FinancesScreen(embedded: true)
      else
        const SizedBox.shrink(),
      if (_opened.contains(ZadNavDestination.inventory))
        const HouseholdScreen(embedded: true)
      else
        const SizedBox.shrink(),
      if (_opened.contains(ZadNavDestination.family))
        ZadSlots.familyScreen()
      else
        const SizedBox.shrink(),
    ],
  );
}
