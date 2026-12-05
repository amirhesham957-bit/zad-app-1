/// The screens and sheets one feature opens on behalf of another.
///
/// A feature never imports another feature's UI. When the pantry's row has
/// to open the camera, or the notification center has to open the
/// subscriptions list, it calls [ZadScreens]; `app/wiring/screens_wiring.dart`
/// binds each entry to the feature that owns the screen. The owner can then
/// change its screen — its route, its layout, its own state — without the
/// callers noticing, which is the point.
///
/// Every entry has the signature of the function it is bound to, so a call
/// through here behaves exactly as the direct call did.
library;

import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:zad/shared/brain/domain/customer_profile.dart';
import 'package:zad/shared/navigation/destinations.dart';
import 'package:zad/shared/scan/data/vision_scanner.dart';
import 'package:zad/shared/subscriptions/domain/subscription.dart';
import 'package:zad/shared/transactions/domain/transaction.dart';
import 'package:zad/shared/worlds/zad_world.dart';

/// Opens a screen with nothing but the context.
typedef OpenScreen = Future<void> Function(BuildContext context);

/// Screens and sheets, by the feature that owns them.
abstract final class ZadScreens {
  // ── worlds
  /// How to open `world`'s screen, or null while it has none — the «متصلة
  /// بـ» strip hides a chip with no screen. Bound in
  /// `app/wiring/screens_wiring.dart`; nothing opens before it is.
  static OpenScreen? Function(ZadWorld world) worldScreen = _noWorldScreen;

  static OpenScreen? _noWorldScreen(ZadWorld world) => null;

  // ── achievements
  /// الإنجازات والرتب.
  static late OpenScreen showAchievementsScreen;

  // ── appointments
  /// المواعيد.
  static late OpenScreen showAppointmentsScreen;

  // ── private space
  /// «حاجتي أنا»: only for an adult, on their own phone.
  static late OpenScreen showPrivateSpaceScreen;

  // ── prayer
  /// الصلاة ورمضان.
  static late OpenScreen showPrayerScreen;

  // ── auth
  /// Asks, then signs out.
  static late Future<void> Function(BuildContext context, WidgetRef ref)
  confirmAndSignOut;

  // ── bank
  /// The bank-reading guide.
  static late OpenScreen showBankAccessGuide;

  /// Turns bank reading on, or explains how.
  static late Future<void> Function(BuildContext context, WidgetRef ref)
  openBankReading;

  // ── places
  /// Street alerts on, through their explanation and disclosures; false when
  /// agreed to but not turned on.
  static late Future<bool> Function(BuildContext context, WidgetRef ref)
  turnOnStreetAlerts;

  /// Street alerts off.
  static late Future<void> Function(WidgetRef ref) turnOffStreetAlerts;

  // ── brain
  /// سجل تعديلات زاد.
  static late OpenScreen showAgentActionLog;

  /// صحة عقل زاد.
  static late OpenScreen showBrainHealth;

  /// صحة العقل: الرفوض وأسبابها.
  static late OpenScreen showGuardEvents;

  /// عقل زاد's hub.
  static late OpenScreen showBrainHub;

  /// خريطة زاد.
  static late OpenScreen showKnowledgeMap;

  /// زاد عارف عني إيه.
  static late OpenScreen showMemoryScreen;

  /// «عرّفني بيك».
  static late Future<CustomerProfile?> Function(
    BuildContext context,
    CustomerProfile? current,
  )
  showProfileSheet;

  /// Why a figure changed.
  static late void Function(BuildContext context) openWhyChanged;

  // ── budget
  /// الحسابات, on `initialTab`.
  static late Future<void> Function(BuildContext context, {int initialTab})
  showFinancesScreen;

  // ── family
  /// العائلة, on `initialTab`.
  static late Future<void> Function(BuildContext context, {int initialTab})
  showFamilyScreen;

  // ── goals
  /// Picks a life goal; true when one was chosen.
  static late Future<bool> Function(BuildContext context)
  showLifeGoalPickerSheet;

  // ── household
  /// البيت, on `section`.
  static late Future<void> Function(
    BuildContext context,
    HouseholdSection section,
  )
  showHouseholdSection;

  // ── intelligence
  /// عقل زاد's analysis screen.
  static late OpenScreen showIntelligenceScreen;

  /// The guided tour over the shell.
  static late OpenScreen showGuidedTour;

  // ── inventory
  /// Adds a pantry item.
  static late OpenScreen showAddPantrySheet;

  /// Adds a shopping item.
  static late OpenScreen showAddShoppingSheet;

  // ── kids
  /// The kids-mode PIN; true when it was entered.
  static late Future<bool> Function(BuildContext context) showPinPrompt;

  // ── obligations
  /// Saves a utility bill as an obligation — the one home for bills
  /// (20261005235107); a bill in the subscriptions table was counted twice
  /// by the budget once it was also an obligation.
  static late Future<void> Function(
    WidgetRef ref, {
    required String title,
    required double amount,
    int? dueDay,
    bool yearly,
  })
  addUtilityBill;

  // ── maintenance
  /// الصيانة.
  static late OpenScreen showMaintenanceScreen;

  /// «فنيين بثق فيهم» — حارس الطوارئ المنزلية; `trade` (a stored value)
  /// puts that trade first.
  static late Future<void> Function(BuildContext context, {String? trade})
  showTrustedTechnicians;

  // ── documents
  /// مستنداتي — حارس المستندات.
  static late OpenScreen showDocumentsScreen;

  // ── nearby
  /// «أماكني وعروضي» on the shops near the customer.
  static late OpenScreen showNearbyStores;

  // ── offers
  /// «أماكني وعروضي» on the offers: coupons, notification offers and the
  /// deals Zad found.
  static late OpenScreen showOffersScreen;

  // ── places
  /// «أماكني وعروضي» on «أماكني»: place reminders, outings and the habits
  /// learned from them.
  static late OpenScreen showMyPlaces;

  // ── notifications
  /// The notification center.
  static late OpenScreen showNotificationCenter;

  // ── companion
  /// «استوديو الرفيق».
  static late OpenScreen showCompanionStudio;

  /// «ألعاب زادو»: the games hub.
  static late OpenScreen showGamesHub;

  // ── paywall
  /// The subscription paywall.
  static late OpenScreen showPaywallScreen;

  // ── telegram
  /// The bot sheet: open the bot with the account's start code.
  static late OpenScreen showTelegramBotSheet;

  // ── pharmacy
  /// Adds a medicine, from a scan when `scanned` is given.
  static late Future<void> Function(
    BuildContext context, {
    ScannedMedicine? scanned,
  })
  showAddMedicineSheet;

  /// Photographs a medicine box and returns the reading (null when the
  /// sheet was closed first); the pharmacy then opens its add form from it.
  static late Future<ScannedMedicine?> Function(BuildContext context)
  showMedicinePhotoSheet;

  /// «السكر والأنسولين».
  static late Future<void> Function(BuildContext context) showGlucoseScreen;

  /// «رادار الصيدليات».
  static late Future<void> Function(BuildContext context) showPharmacyRadar;

  /// «حالتي الصحية».
  static late Future<void> Function(BuildContext context)
  showHealthContextScreen;

  // ── prices
  /// أسعار الناس.
  static late OpenScreen showPricesScreen;

  // ── profile
  /// The profile.
  static late OpenScreen showProfileScreen;

  /// The market and currency sheet.
  static late OpenScreen showRegionalSheet;

  // ── savings
  /// The family savings.
  static late OpenScreen showFamilySavingsScreen;

  // ── scan
  /// The shell's camera.
  static late OpenScreen openZadCamera;

  /// The camera, on `mode`.
  static late Future<void> Function(BuildContext context, CameraMode mode)
  showCameraScreen;

  /// A pantry photo.
  static late OpenScreen showPantryPhotoSheet;

  /// A receipt scan.
  static late Future<void> Function(BuildContext context, WidgetRef ref)
  showReceiptScanSheet;

  // ── settings
  /// The monthly limit.
  static late OpenScreen showMonthlyLimitSheet;

  /// الإعدادات.
  static late OpenScreen showSettingsScreen;

  // ── statement
  /// Imports a bank statement.
  static late OpenScreen showStatementImportScreen;

  // ── subscriptions
  /// الاشتراكات.
  static late OpenScreen showSubscriptionsScreen;

  /// Adds a subscription, or edits `subscription`.
  static late Future<void> Function(
    BuildContext context, {
    Subscription? subscription,
  })
  showAddEditSubscriptionDialog;

  // ── support
  /// المساعدة والدعم.
  static late OpenScreen showHelpSupportScreen;

  /// الشروط.
  static late OpenScreen showTermsScreen;

  // ── notification reads
  /// قراءة الإشعارات: the three switches.
  static late OpenScreen showNotificationReadsSwitches;

  /// «زاد قرا إيه النهارده».
  static late OpenScreen showNotificationReadsToday;

  // ── tasbiha
  /// التسبيحة.
  static late OpenScreen showTasbihaScreen;

  // ── alerts
  /// Whether this app may post notifications already.
  static late Future<bool> Function(WidgetRef ref) notificationsAllowed;

  /// Shows the system's notification prompt — or the system settings when
  /// it was refused for good; whether they are on afterwards.
  static late Future<bool> Function(WidgetRef ref) askNotifications;

  /// The talk-to-Zad sheet.
  static late OpenScreen showVoiceSheet;

  // ── transactions
  /// Adds a transaction.
  static late OpenScreen showAddTransactionSheet;

  /// Edits `txn`.
  static late Future<void> Function(BuildContext context, ZadTransaction txn)
  showEditTransactionSheet;

  /// Asks before deleting `txn`; true when it was deleted.
  static late Future<bool> Function(
    BuildContext context,
    WidgetRef ref,
    ZadTransaction txn,
  )
  confirmDeleteTransaction;

  /// A quick expense.
  static late OpenScreen showQuickExpenseSheet;

  /// A quick expense paid in cash.
  static late OpenScreen showCashExpenseSheet;
}
