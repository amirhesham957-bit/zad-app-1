/// What home's «حالة زاد» card says: every permission, channel or switch Zad
/// can turn on, and whether it works right now (owner, 2026-11-20; item 61).
///
/// Pure: the card reads the phone and hands the answers in; this decides
/// which rows exist, how they stand and in what order. It replaces the two
/// banners that used to sit there (bank reading, location) and keeps their
/// rules — [showBankBanner] and [showLocationBanner] are those rules.
library;

import 'package:zad/shared/bank/application/bank_access_controller.dart';
import 'package:zad/shared/nearby/data/location_source.dart';

/// Which permission or channel.
enum ZadStatusKind {
  /// Notification access, for the bank's messages.
  bank,

  /// POST_NOTIFICATIONS.
  notifications,

  /// Location while the app is in use, and the phone's location switch.
  location,

  /// Location «طول الوقت», for a child's zones (street alerts report it on
  /// their own row).
  background,

  /// Street alerts near shops.
  streets,

  /// Learning bedtime and wake time from the screen.
  sleep,

  /// The apps the customer chose to be read, besides banks and SMS.
  apps,

  /// Battery optimisation.
  battery,
}

/// How a row stands.
enum ZadStatusLevel {
  /// Working.
  ok,

  /// Working for now, but the phone may stop it, or nothing has proved it
  /// yet.
  warn,

  /// Stopped.
  off,

  /// Never turned on, or turned off in the app: offered, nothing to fix.
  idle,
}

/// Why a row stands as it does; the card turns it into words.
enum ZadStatusReason {
  /// Bank reading is flowing.
  bankOk,

  /// Access was taken back after it had worked.
  bankOff,

  /// Granted, but the service has gone silent.
  bankStalled,

  /// Granted, waiting for the first message.
  bankSilent,

  /// Bank reading was never turned on.
  bankIdle,

  /// Street alerts are working.
  streetsOk,

  /// Street alerts are off.
  streetsIdle,

  /// On, but «طول الوقت» is missing.
  streetsNeedsAlways,

  /// On, but location is off or refused.
  streetsNeedsLocation,

  /// Sleep learning is on and recording.
  sleepOk,

  /// Sleep learning is off.
  sleepIdle,

  /// On, but notification access is missing, so nothing is recorded.
  sleepNoAccess,

  /// Chosen apps are being read.
  appsOk,

  /// No app chosen.
  appsIdle,

  /// Apps chosen, but notification access is missing.
  appsNoAccess,

  /// Notifications are allowed.
  notificationsOk,

  /// Notifications are refused.
  notificationsOff,

  /// Location is allowed and on.
  locationOk,

  /// Allowed, but switched off on the phone.
  locationServiceOff,

  /// Not allowed.
  locationDenied,

  /// «طول الوقت» is granted.
  backgroundOk,

  /// «طول الوقت» is missing.
  backgroundOff,

  /// Battery is unrestricted.
  batteryOk,

  /// Battery may stop Zad.
  batteryWarn,
}

/// What the row's button does.
enum ZadStatusFix {
  /// Open notification access.
  openBankSettings,

  /// The notification prompt, or the settings after a refusal for good.
  askNotifications,

  /// The location prompt.
  askLocation,

  /// The phone's location switch.
  openLocationSettings,

  /// The app's settings (location refused for good).
  openAppSettings,

  /// The «طول الوقت» page.
  askBackground,

  /// The battery exemption dialog.
  askBattery,

  /// E28 item 8: no listening, so paste or share the message by hand.
  pasteMessage,

  /// The bank reading guide, for a first time.
  enableBank,

  /// Street alerts, through their own explanation.
  enableStreets,

  /// Sleep learning, through its own disclosure.
  enableSleep,

  /// The screen that picks which apps are read.
  chooseApps,
}

/// One row.
class ZadStatusRow {
  /// Creates a row.
  const new({
    required this.kind,
    required this.level,
    required this.reason,
    this.fix,
    this.alt,
    this.snoozed = false,
  });

  /// Which.
  final ZadStatusKind kind;

  /// How it stands.
  final ZadStatusLevel level;

  /// Why.
  final ZadStatusReason reason;

  /// The button, null when working.
  final ZadStatusFix? fix;

  /// A second way out when the fix is not enough (the bank row's «paste the
  /// message here»).
  final ZadStatusFix? alt;

  /// «مش دلوقتي» was tapped: still listed, but not counted as broken.
  final bool snoozed;

  /// Whether it asks anything of the customer now.
  bool get needsAttention =>
      level != ZadStatusLevel.ok && level != ZadStatusLevel.idle && !snoozed;

  /// Whether the card offers to turn it off: what is on, except the battery
  /// setting (nothing to switch off), and a switch that is on but stopped.
  bool get canTurnOff =>
      kind != ZadStatusKind.battery &&
      (level == ZadStatusLevel.ok ||
          ((kind == ZadStatusKind.streets ||
                  kind == ZadStatusKind.sleep ||
                  kind == ZadStatusKind.apps) &&
              level != ZadStatusLevel.idle));
}

/// What the phone said, read on open and on every return to the app. Null
/// means "cannot be read here" (a test host): that row is left out.
class ZadStatusReading {
  /// Creates a reading.
  const new({
    required this.bank,
    this.notificationsOn,
    this.location,
    this.locationSnoozed = false,
    this.backgroundNeeded = false,
    this.backgroundGranted,
    this.batteryUnrestricted,
    this.streetsEnabled,
    this.sleepOn,
    this.chosenApps,
    this.child = false,
  });

  /// The bank channel.
  final BankAccessState bank;

  /// Whether notifications are allowed.
  final bool? notificationsOn;

  /// Location access.
  final LocationAccess? location;

  /// «مش دلوقتي» is in force for location: the card computes it with
  /// [showLocationBanner] from the stored time.
  final bool locationSnoozed;

  /// Whether this account uses street alerts or a child's zones.
  final bool backgroundNeeded;

  /// Whether «طول الوقت» is granted.
  final bool? backgroundGranted;

  /// Whether battery optimisation exempts Zad.
  final bool? batteryUnrestricted;

  /// Whether street alerts are switched on; null without a geofence plugin.
  final bool? streetsEnabled;

  /// Whether sleep learning is switched on; null when it cannot be read.
  final bool? sleepOn;

  /// How many apps the customer chose to be read; null when it cannot be told.
  final int? chosenApps;

  /// A child's account: bank reading, street alerts and sleep learning are
  /// not theirs to switch, so those rows are left out.
  final bool child;
}

/// Whether the bank row is a problem for [s]. A brand-new account never had
/// access and «جهّز زاد لبيتك» already asks for it, so nothing here yet.
bool showBankBanner(BankAccessState s) {
  if (s.checkedAt == null) return false;
  return switch (s.health) {
    BankAccessHealth.stalled => true,
    BankAccessHealth.notGranted => s.lastConnectedAt != null,
    BankAccessHealth.flowing || BankAccessHealth.grantedButSilent => false,
  };
}

/// How long «مش دلوقتي» puts the location row away.
const Duration kLocationBannerSnooze = Duration(days: 7);

/// Where «مش دلوقتي» was last tapped, on this device.
const String kLocationBannerSnoozedKey = 'home.location_banner_snoozed_at';

/// Whether the location row asks anything: it is a problem and not put away.
bool showLocationBanner(
  LocationAccess? access,
  DateTime? snoozedAt,
  DateTime now,
) {
  if (access == null || access == LocationAccess.granted) return false;
  return snoozedAt == null ||
      now.difference(snoozedAt) >= kLocationBannerSnooze;
}

/// The rows for [r]: those needing a step first, then the put-away one, then
/// the ones that work.
List<ZadStatusRow> zadStatusRows(ZadStatusReading r) {
  final rows = <ZadStatusRow>[];

  final bank = r.bank;
  if (bank.checkedAt != null && !r.child) {
    switch (bank.health) {
      case BankAccessHealth.flowing:
        rows.add(
          const ZadStatusRow(
            kind: ZadStatusKind.bank,
            level: ZadStatusLevel.ok,
            reason: ZadStatusReason.bankOk,
          ),
        );
      case BankAccessHealth.stalled:
        rows.add(
          const ZadStatusRow(
            kind: ZadStatusKind.bank,
            level: ZadStatusLevel.off,
            reason: ZadStatusReason.bankStalled,
            fix: ZadStatusFix.openBankSettings,
            alt: ZadStatusFix.pasteMessage,
          ),
        );
      case BankAccessHealth.grantedButSilent:
        // Waiting for the first message: on, with nothing to fix.
        rows.add(
          const ZadStatusRow(
            kind: ZadStatusKind.bank,
            level: ZadStatusLevel.ok,
            reason: ZadStatusReason.bankSilent,
          ),
        );
      case BankAccessHealth.notGranted:
        if (showBankBanner(bank)) {
          rows.add(
            const ZadStatusRow(
              kind: ZadStatusKind.bank,
              level: ZadStatusLevel.off,
              reason: ZadStatusReason.bankOff,
              fix: ZadStatusFix.openBankSettings,
              alt: ZadStatusFix.pasteMessage,
            ),
          );
        } else {
          rows.add(
            const ZadStatusRow(
              kind: ZadStatusKind.bank,
              level: ZadStatusLevel.idle,
              reason: ZadStatusReason.bankIdle,
              fix: ZadStatusFix.enableBank,
            ),
          );
        }
    }
  }

  final notifications = r.notificationsOn;
  if (notifications != null) {
    rows.add(
      ZadStatusRow(
        kind: ZadStatusKind.notifications,
        level: notifications ? ZadStatusLevel.ok : ZadStatusLevel.off,
        reason: notifications
            ? ZadStatusReason.notificationsOk
            : ZadStatusReason.notificationsOff,
        fix: notifications ? null : ZadStatusFix.askNotifications,
      ),
    );
  }

  final location = r.location;
  if (location != null) {
    final snoozed = location != LocationAccess.granted && r.locationSnoozed;
    rows.add(switch (location) {
      LocationAccess.granted => const ZadStatusRow(
        kind: ZadStatusKind.location,
        level: ZadStatusLevel.ok,
        reason: ZadStatusReason.locationOk,
      ),
      LocationAccess.serviceOff => ZadStatusRow(
        kind: ZadStatusKind.location,
        level: ZadStatusLevel.off,
        reason: ZadStatusReason.locationServiceOff,
        fix: ZadStatusFix.openLocationSettings,
        snoozed: snoozed,
      ),
      LocationAccess.denied => ZadStatusRow(
        kind: ZadStatusKind.location,
        level: ZadStatusLevel.off,
        reason: ZadStatusReason.locationDenied,
        fix: ZadStatusFix.askLocation,
        snoozed: snoozed,
      ),
      LocationAccess.deniedForever => ZadStatusRow(
        kind: ZadStatusKind.location,
        level: ZadStatusLevel.off,
        reason: ZadStatusReason.locationDenied,
        fix: ZadStatusFix.openAppSettings,
        snoozed: snoozed,
      ),
    });
  }

  final streets = r.child ? null : r.streetsEnabled;
  if (streets == false) {
    rows.add(
      const ZadStatusRow(
        kind: ZadStatusKind.streets,
        level: ZadStatusLevel.idle,
        reason: ZadStatusReason.streetsIdle,
        fix: ZadStatusFix.enableStreets,
      ),
    );
  } else if (streets == true &&
      location != null &&
      r.backgroundGranted != null) {
    final (level, reason, fix) = location != LocationAccess.granted
        ? (
            ZadStatusLevel.off,
            ZadStatusReason.streetsNeedsLocation,
            switch (location) {
              LocationAccess.serviceOff => ZadStatusFix.openLocationSettings,
              LocationAccess.deniedForever => ZadStatusFix.openAppSettings,
              _ => ZadStatusFix.askLocation,
            },
          )
        : r.backgroundGranted!
        ? (ZadStatusLevel.ok, ZadStatusReason.streetsOk, null)
        : (
            ZadStatusLevel.off,
            ZadStatusReason.streetsNeedsAlways,
            ZadStatusFix.askBackground,
          );
    rows.add(
      ZadStatusRow(
        kind: ZadStatusKind.streets,
        level: level,
        reason: reason,
        fix: fix,
      ),
    );
  }

  // Street alerts that are on already say «طول الوقت» on their own row.
  if (r.backgroundNeeded && r.backgroundGranted != null && streets != true) {
    final granted = r.backgroundGranted!;
    rows.add(
      ZadStatusRow(
        kind: ZadStatusKind.background,
        level: granted ? ZadStatusLevel.ok : ZadStatusLevel.off,
        reason: granted
            ? ZadStatusReason.backgroundOk
            : ZadStatusReason.backgroundOff,
        fix: granted ? null : ZadStatusFix.askBackground,
      ),
    );
  }

  // The screen moments are recorded by the notification listener service, so
  // without notification access sleep learning records nothing.
  final sleep = r.sleepOn;
  if (sleep != null && !r.child && bank.checkedAt != null) {
    final (level, reason, fix) = !sleep
        ? (
            ZadStatusLevel.idle,
            ZadStatusReason.sleepIdle,
            ZadStatusFix.enableSleep,
          )
        : bank.granted
        ? (ZadStatusLevel.ok, ZadStatusReason.sleepOk, null)
        : (
            ZadStatusLevel.off,
            ZadStatusReason.sleepNoAccess,
            ZadStatusFix.openBankSettings,
          );
    rows.add(
      ZadStatusRow(
        kind: ZadStatusKind.sleep,
        level: level,
        reason: reason,
        fix: fix,
      ),
    );
  }

  final apps = r.chosenApps;
  if (apps != null && !r.child && bank.checkedAt != null) {
    final (level, reason, fix) = apps == 0
        ? (
            ZadStatusLevel.idle,
            ZadStatusReason.appsIdle,
            ZadStatusFix.chooseApps,
          )
        : bank.granted
        ? (ZadStatusLevel.ok, ZadStatusReason.appsOk, ZadStatusFix.chooseApps)
        : (
            ZadStatusLevel.off,
            ZadStatusReason.appsNoAccess,
            ZadStatusFix.openBankSettings,
          );
    rows.add(
      ZadStatusRow(
        kind: ZadStatusKind.apps,
        level: level,
        reason: reason,
        fix: fix,
      ),
    );
  }

  final battery = r.batteryUnrestricted;
  if (battery != null) {
    rows.add(
      ZadStatusRow(
        kind: ZadStatusKind.battery,
        level: battery ? ZadStatusLevel.ok : ZadStatusLevel.warn,
        reason: battery
            ? ZadStatusReason.batteryOk
            : ZadStatusReason.batteryWarn,
        fix: battery ? null : ZadStatusFix.askBattery,
      ),
    );
  }

  int rank(ZadStatusRow row) => row.needsAttention
      ? 0
      : switch (row.level) {
          ZadStatusLevel.warn || ZadStatusLevel.off => 1,
          ZadStatusLevel.ok => 2,
          ZadStatusLevel.idle => 3,
        };
  final indexed = rows.asMap().entries.toList()
    ..sort((a, b) {
      final byRank = rank(a.value).compareTo(rank(b.value));
      return byRank != 0 ? byRank : a.key.compareTo(b.key);
    });
  return <ZadStatusRow>[for (final e in indexed) e.value];
}

/// The activation was working at the last reading.
const String kActivationOn = 'on';

/// It stopped, and the one reminder for this stop has been set.
const String kActivationTold = 'told';

/// The customer put it away or turned it off from the card: no reminder.
const String kActivationMine = 'mine';

/// The kinds the phone itself reminds about. Notifications off cannot be said
/// by a notification, and a revoked bank access (which is also what stops
/// sleep learning) already has the listener watchdog's own alert.
const Set<ZadStatusKind> kActivationRemindable = <ZadStatusKind>{
  ZadStatusKind.location,
  ZadStatusKind.background,
  ZadStatusKind.streets,
};

/// What one reading of [rows] means against what was remembered: the new
/// memory, the stops to remind about (each once) and the reminders to take
/// back. A row that cannot be read leaves its memory as it was.
({
  Map<String, String> memory,
  List<ZadStatusKind> remind,
  List<ZadStatusKind> clear,
})
activationChanges(List<ZadStatusRow> rows, Map<String, String> memory) {
  final next = <String, String>{...memory};
  final remind = <ZadStatusKind>[];
  final clear = <ZadStatusKind>[];
  for (final row in rows) {
    if (!kActivationRemindable.contains(row.kind)) continue;
    final key = row.kind.name;
    switch (row.level) {
      case ZadStatusLevel.ok:
        if (memory[key] == kActivationTold) clear.add(row.kind);
        next[key] = kActivationOn;
      case ZadStatusLevel.idle:
        if (memory[key] == kActivationTold) clear.add(row.kind);
        next.remove(key);
      case ZadStatusLevel.warn || ZadStatusLevel.off:
        // Location missing is the location row's to say.
        if (row.reason == ZadStatusReason.streetsNeedsLocation) continue;
        if (row.snoozed) {
          if (memory[key] == kActivationTold) clear.add(row.kind);
          if (memory.containsKey(key)) next[key] = kActivationMine;
        } else if (memory[key] == kActivationOn) {
          remind.add(row.kind);
          next[key] = kActivationTold;
        }
    }
  }
  return (memory: next, remind: remind, clear: clear);
}
