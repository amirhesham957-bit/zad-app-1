/// «حالة زاد»: every activation Zad offers and whether it works right now,
/// each turned on or off from here (item 61)
/// (owner, 2026-11-20). It replaces the two banners that stood here — bank
/// reading and location — and supersedes the old «no permanent green tick»
/// rule: customers grant a permission, the phone later takes it back, and
/// readings come back "far from the customer" with nothing saying so.
///
/// Everything fine: one calm green line, tap it for the details. Anything
/// off: open, the broken rows first, each with the button that fixes it.
/// Turning on always goes through the feature's own controller and its own
/// disclosure; turning off a system permission opens the system's settings.
/// What was working and stopped also gets one reminder on the phone.
/// Every state is read again whenever the app comes back to the front — a
/// permission is usually changed on a system screen.
library;

import 'dart:async';
import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:zad/core/data/providers.dart';
import 'package:zad/core/design/tokens/zad_colors.dart';
import 'package:zad/core/design/tokens/zad_motion.dart';
import 'package:zad/core/design/tokens/zad_spacing.dart';
import 'package:zad/core/design/tokens/zad_typography.dart';
import 'package:zad/core/l10n/l10n.dart';
import 'package:zad/features/home/domain/zad_status.dart';
import 'package:zad/features/home/presentation/paste_message_sheet.dart';
import 'package:zad/shared/alerts/application/local_reminders.dart';
import 'package:zad/shared/alerts/data/alert_prefs.dart';
import 'package:zad/shared/bank/application/bank_access_controller.dart';
import 'package:zad/shared/bank/data/notification_drain.dart';
import 'package:zad/shared/bank/presentation/bank_disclosure.dart';
import 'package:zad/shared/kids/application/kids_mode_controller.dart';
import 'package:zad/shared/navigation/zad_screens.dart';
import 'package:zad/shared/nearby/data/location_source.dart';
import 'package:zad/shared/places/application/place_engine.dart';
import 'package:zad/shared/places/data/background_location.dart';
import 'package:zad/shared/places/presentation/location_disclosure.dart';
import 'package:zad/shared/sleep/application/sleep_sync.dart';
import 'package:zad/shared/sleep/presentation/sleep_disclosure.dart';
import 'package:zad/shared/worlds/world_card.dart';

/// Where «مش دلوقتي» was last tapped on this device, or null. A provider so
/// tests say the answer.
final Provider<DateTime? Function()> zadStatusSnoozedAtProvider =
    Provider<DateTime? Function()>(
      (ref) => () {
        try {
          final raw = ref
              .read(localStoreProvider)
              .device
              .get(kLocationBannerSnoozedKey);
          return raw == null ? null : DateTime.tryParse(raw);
        } on Object {
          return null;
        }
      },
    );

/// Whether a child holds the phone. A provider so tests say the answer.
final Provider<bool> zadStatusChildProvider = Provider<bool>((ref) {
  try {
    return ref.watch(isChildRoleProvider) || ref.watch(kidsModeActiveProvider);
  } on Object {
    // No family graph (a test host).
    return false;
  }
});

/// The card, or nothing while there is nothing to say.
class ZadStatusCard extends ConsumerStatefulWidget {
  /// Creates the card.
  const new({super.key});

  @override
  ConsumerState<ZadStatusCard> createState() => _ZadStatusCardState();
}

class _ZadStatusCardState extends ConsumerState<ZadStatusCard> {
  late final AppLifecycleListener _life;
  _Phone? _phone;
  bool _open = false;
  bool _covered = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    // Back from a page of the app's own (settings, «أماكني»): a switch may
    // have moved there.
    final current = ModalRoute.isCurrentOf(context) ?? true;
    if (current && _covered) unawaited(_read());
    _covered = !current;
  }

  @override
  void initState() {
    super.initState();
    _life = AppLifecycleListener(onResume: _recheck);
    unawaited(_read());
  }

  @override
  void dispose() {
    _life.dispose();
    super.dispose();
  }

  void _recheck() {
    if (!mounted) return;
    unawaited(ref.read(bankAccessControllerProvider.notifier).refresh());
    unawaited(_read());
  }

  Future<T?> _try<T>(Future<T> Function() read) async {
    try {
      return await read();
    } on Object {
      // No plugin or wiring (a test host): that row is left out.
      return null;
    }
  }

  Future<void> _read() async {
    final notifications = await _try(
      () => ZadScreens.notificationsAllowed(ref),
    );
    final location = await _try(
      () => ref.read(locationSourceProvider).access(),
    );
    final saved = await _try(() async {
      final engine = ref.read(placeEngineProvider);
      return engine == null ? null : await engine.state();
    });
    final needed = saved != null && (saved.enabled || saved.zones.isNotEmpty);
    final sleep = await _try(
      () async => ref.read(alertPrefsProvider).isEnabled(AlertPrefs.learnSleep),
    );
    final background = needed
        ? await _try(() => ref.read(backgroundLocationProvider).granted())
        : null;
    final battery = await _try(() => ref.read(batteryUnrestrictedProvider)());
    final apps = await _try(
      () async => (await ref.read(bankListenerProvider).chosenApps()).length,
    );
    if (!mounted) return;
    setState(() {
      _phone = _Phone(
        notifications: notifications,
        location: location,
        backgroundNeeded: needed,
        background: background,
        battery: battery,
        streets: saved?.enabled,
        sleep: sleep,
        apps: apps,
      );
    });
    unawaited(_remember());
  }

  List<ZadStatusRow> _rows(
    _Phone phone,
    BankAccessState bank, {
    required bool child,
  }) {
    final access = phone.location;
    return zadStatusRows(
      ZadStatusReading(
        bank: bank,
        notificationsOn: phone.notifications,
        location: access,
        locationSnoozed:
            access != null &&
            access != LocationAccess.granted &&
            !showLocationBanner(access, _snoozedAt(), ref.read(nowProvider)()),
        backgroundNeeded: phone.backgroundNeeded,
        backgroundGranted: phone.background,
        batteryUnrestricted: phone.battery,
        streetsEnabled: phone.streets,
        sleepOn: phone.sleep,
        chosenApps: phone.apps,
        child: child,
      ),
    );
  }

  Map<String, String> _memory() {
    final raw = ref.read(localStoreProvider).device.get(kActivationStateKey);
    return raw == null
        ? <String, String>{}
        : (jsonDecode(raw) as Map<String, dynamic>).cast<String, String>();
  }

  Future<void> _saveMemory(Map<String, String> memory) => ref
      .read(localStoreProvider)
      .device
      .put(kActivationStateKey, jsonEncode(memory));

  /// One reminder per stop, taken back when it works again.
  Future<void> _remember() async {
    final phone = _phone;
    if (phone == null || !mounted) return;
    try {
      final changes = activationChanges(
        _rows(
          phone,
          ref.read(bankAccessControllerProvider),
          child: ref.read(zadStatusChildProvider),
        ),
        _memory(),
      );
      final reminders = ref.read(localRemindersProvider);
      final l10n = context.l10n;
      await _saveMemory(changes.memory);
      for (final kind in changes.clear) {
        await reminders.syncActivationReminder(kind.index);
      }
      for (final kind in changes.remind) {
        await reminders.syncActivationReminder(
          kind.index,
          title: l10n.activationReminderTitle(_RowTile.titleOf(l10n, kind)),
          body: l10n.activationReminderBody,
        );
      }
    } on Object {
      // No store or notification plugin (a test host).
    }
  }

  /// The customer's own «no»: [kinds] are not reminded about.
  Future<void> _mine(Iterable<ZadStatusKind> kinds) async {
    try {
      await _saveMemory(<String, String>{
        ..._memory(),
        for (final k in kinds) k.name: kActivationMine,
      });
      for (final k in kinds) {
        await ref.read(localRemindersProvider).syncActivationReminder(k.index);
      }
    } on Object {
      // No store (a test host).
    }
  }

  /// Off: the app's own switch where there is one, the system's page where
  /// the permission is the phone's. A system page is read again on return.
  Future<void> _turnOff(ZadStatusKind kind) async {
    try {
      switch (kind) {
        case ZadStatusKind.streets:
          await ZadScreens.turnOffStreetAlerts(ref);
        case ZadStatusKind.sleep:
          await ref.read(sleepSyncProvider).setEnabled(enabled: false);
        case ZadStatusKind.apps:
          await ref.read(bankListenerProvider).setChosenApps(const <String>[]);
        case ZadStatusKind.bank:
          await ref.read(bankAccessControllerProvider.notifier).openSettings();
          return;
        case ZadStatusKind.location:
          await _mine(kActivationRemindable);
          await ref.read(locationSourceProvider).openSettings();
          return;
        case ZadStatusKind.background:
          await _mine(<ZadStatusKind>[kind, ZadStatusKind.streets]);
          await ref.read(locationSourceProvider).openSettings();
          return;
        case ZadStatusKind.notifications:
          await ref.read(locationSourceProvider).openSettings();
          return;
        case ZadStatusKind.battery:
          return;
      }
    } on Object {
      // No plugin (a test host).
    }
    if (mounted) await _read();
  }

  DateTime? _snoozedAt() => ref.read(zadStatusSnoozedAtProvider)();

  Future<void> _snooze() async {
    try {
      await ref
          .read(localStoreProvider)
          .device
          .put(
            kLocationBannerSnoozedKey,
            ref.read(nowProvider)().toIso8601String(),
          );
    } on Object {
      // No store (a test host): it shows again next time.
    }
    await _mine(<ZadStatusKind>[ZadStatusKind.location]);
    if (mounted) setState(() {});
  }

  Future<void> _fix(ZadStatusFix fix) async {
    final source = ref.read(locationSourceProvider);
    try {
      switch (fix) {
        case ZadStatusFix.openBankSettings:
          final bank = ref.read(bankAccessControllerProvider.notifier);
          if (ref.read(bankAccessControllerProvider).granted ||
              await discloseBankReading(context)) {
            await bank.openSettings();
          }
        case ZadStatusFix.askNotifications:
          await ZadScreens.askNotifications(ref);
        case ZadStatusFix.askLocation:
          if (await discloseLocation(context, LocationUse.foreground)) {
            await source.request();
          }
        case ZadStatusFix.openLocationSettings:
          await source.openLocationSettings();
        case ZadStatusFix.openAppSettings:
          await source.openSettings();
        case ZadStatusFix.askBackground:
          final always = ref.read(backgroundLocationProvider);
          if (mounted &&
              await discloseLocation(context, LocationUse.background) &&
              !await always.request()) {
            await always.openSettings();
          }
        case ZadStatusFix.askBattery:
          await ref.read(batteryExemptionRequestProvider)();
        case ZadStatusFix.pasteMessage:
          if (mounted) await showPasteMessageSheet(context);
        case ZadStatusFix.chooseApps:
          if (mounted) await ZadScreens.showAppChoice(context);
        case ZadStatusFix.enableBank:
          if (mounted) await ZadScreens.openBankReading(context, ref);
        case ZadStatusFix.enableStreets:
          if (mounted &&
              !await ZadScreens.turnOnStreetAlerts(context, ref) &&
              mounted) {
            ScaffoldMessenger.maybeOf(context)?.showSnackBar(
              SnackBar(content: Text(context.l10n.activationStreetsFailed)),
            );
          }
        case ZadStatusFix.enableSleep:
          if (mounted && await discloseSleepLearning(context)) {
            await ref.read(sleepSyncProvider).setEnabled(enabled: true);
          }
      }
    } on Object {
      // No plugin (a test host).
    }
    if (mounted) await _read();
  }

  @override
  Widget build(BuildContext context) {
    final phone = _phone;
    if (phone == null) return const SizedBox.shrink();
    final child = ref.watch(zadStatusChildProvider);
    final rows = _rows(
      phone,
      ref.watch(bankAccessControllerProvider),
      child: child,
    );
    if (rows.isEmpty) return const SizedBox.shrink();
    final broken = rows.where((r) => r.needsAttention).length;
    final expanded = broken > 0 || _open;
    final l10n = context.l10n;
    // Put away is not fixed: a snoozed row only stops the card opening by
    // itself. The line stays amber and names what is not working.
    final putAway = rows
        .where(
          (r) =>
              !r.needsAttention &&
              r.level != ZadStatusLevel.ok &&
              r.level != ZadStatusLevel.idle,
        )
        .firstOrNull;
    final calm = broken == 0 && putAway == null;

    return Padding(
      padding: const EdgeInsets.only(bottom: ZadSpacing.md),
      child: ZadWorldCard(
        child: Material(
          type: MaterialType.transparency,
          child: AnimatedSize(
            duration: ZadDuration.quick,
            curve: ZadCurves.standard,
            alignment: Alignment.topCenter,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: <Widget>[
                _Header(
                  title: broken > 0
                      ? l10n.zadStatusNeedsFix
                      : putAway != null
                      ? l10n.zadStatusAllButOne(
                          _RowTile.titleOf(l10n, putAway.kind),
                        )
                      : l10n.zadStatusAllGood,
                  ok: calm,
                  expanded: expanded,
                  onTap: broken > 0
                      ? null
                      : () => setState(() => _open = !_open),
                ),
                if (expanded) ...<Widget>[
                  for (final row in rows)
                    _RowTile(
                      row: row,
                      onFix: row.fix == null
                          ? null
                          : () => unawaited(_fix(row.fix!)),
                      onAlt: row.alt == null
                          ? null
                          : () => unawaited(_fix(row.alt!)),
                      onLater:
                          row.kind == ZadStatusKind.location &&
                              row.needsAttention
                          ? () => unawaited(_snooze())
                          : null,
                      onOff: !child && row.canTurnOff
                          ? () => unawaited(_turnOff(row.kind))
                          : null,
                    ),
                  Padding(
                    padding: const EdgeInsets.only(top: ZadSpacing.sm),
                    child: Text(
                      l10n.zadStatusYourCall,
                      style: ZadType.labelSmall.copyWith(
                        color: ZadColors.inkMuted,
                      ),
                    ),
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// Where each activation's last reading is kept, on this device.
const String kActivationStateKey = 'activation_state';

class _Phone {
  const new({
    required this.notifications,
    required this.location,
    required this.backgroundNeeded,
    required this.background,
    required this.battery,
    required this.streets,
    required this.sleep,
    required this.apps,
  });

  final bool? notifications;
  final LocationAccess? location;
  final bool backgroundNeeded;
  final bool? background;
  final bool? battery;
  final bool? streets;
  final bool? sleep;
  final int? apps;
}

Color _levelColour(ZadStatusLevel level) => switch (level) {
  ZadStatusLevel.ok => ZadColors.green600,
  ZadStatusLevel.warn => ZadColors.mustardOchre,
  ZadStatusLevel.off => ZadColors.terracottaRust,
  ZadStatusLevel.idle => ZadColors.inkMuted,
};

class _Dot extends StatelessWidget {
  const new(this.colour);

  final Color colour;

  @override
  Widget build(BuildContext context) => Container(
    width: 10,
    height: 10,
    decoration: BoxDecoration(color: colour, shape: BoxShape.circle),
  );
}

class _Header extends StatelessWidget {
  const new({
    required this.title,
    required this.ok,
    required this.expanded,
    required this.onTap,
  });

  final String title;
  final bool ok;
  final bool expanded;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final colour = ok ? ZadColors.green600 : ZadColors.mustardOchre;
    return InkWell(
      onTap: onTap,
      child: ConstrainedBox(
        constraints: const BoxConstraints(minHeight: 48),
        child: Padding(
          padding: EdgeInsets.zero,
          child: Row(
            children: <Widget>[
              DecoratedBox(
                decoration: BoxDecoration(
                  color: colour.withValues(alpha: 0.12),
                  shape: BoxShape.circle,
                ),
                child: Padding(
                  padding: const EdgeInsets.all(ZadSpacing.sm),
                  child: Icon(
                    ok
                        ? Icons.verified_user_outlined
                        : Icons.gpp_maybe_outlined,
                    size: 20,
                    color: colour,
                  ),
                ),
              ),
              const SizedBox(width: ZadSpacing.md),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    if (!ok)
                      Text(
                        l10n.zadStatusTitle,
                        style: ZadType.labelSmall.copyWith(
                          color: ZadColors.inkMuted,
                        ),
                      ),
                    Text(
                      title,
                      style: ZadType.titleSmall.copyWith(
                        color: ok ? ZadColors.green700 : ZadColors.ink,
                      ),
                    ),
                  ],
                ),
              ),
              if (onTap != null)
                AnimatedRotation(
                  turns: expanded ? 0.5 : 0,
                  duration: ZadDuration.quick,
                  child: Icon(Icons.expand_more, color: ZadColors.inkMuted),
                ),
            ],
          ),
        ),
      ),
    );
  }
}

class _RowTile extends StatelessWidget {
  const new({
    required this.row,
    required this.onFix,
    required this.onAlt,
    required this.onLater,
    required this.onOff,
  });

  final ZadStatusRow row;
  final VoidCallback? onFix;
  final VoidCallback? onAlt;
  final VoidCallback? onLater;
  final VoidCallback? onOff;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final colour = _levelColour(row.level);
    final working = row.level == ZadStatusLevel.ok;
    // The app choice stays editable while it works.
    final offered = !working || row.kind == ZadStatusKind.apps;
    final quiet = working || row.level == ZadStatusLevel.idle;
    final state = switch (row.level) {
      ZadStatusLevel.ok => l10n.zadStatusWorking,
      ZadStatusLevel.idle => l10n.zadStatusNotOn,
      ZadStatusLevel.warn when row.kind == ZadStatusKind.battery =>
        l10n.zadStatusMaybe,
      _ => l10n.zadStatusStopped,
    };
    return Padding(
      padding: const EdgeInsets.only(top: ZadSpacing.md),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Padding(
            padding: const EdgeInsets.only(top: ZadSpacing.xs),
            child: Icon(_icon(row.kind), size: 22, color: colour),
          ),
          const SizedBox(width: ZadSpacing.md),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Row(
                  children: <Widget>[
                    Expanded(
                      child: Text(
                        titleOf(l10n, row.kind),
                        style: ZadType.titleSmall.copyWith(
                          color: ZadColors.ink,
                        ),
                      ),
                    ),
                    _Dot(colour),
                    const SizedBox(width: ZadSpacing.xs),
                    Text(
                      state,
                      style: ZadType.labelMedium.copyWith(color: colour),
                    ),
                  ],
                ),
                const SizedBox(height: ZadSpacing.xs),
                Text(
                  _detail(l10n, row.reason),
                  style: ZadType.bodySmall.copyWith(
                    color: working ? ZadColors.inkMuted : ZadColors.ink,
                  ),
                ),
                if ((offered && onFix != null) || onOff != null)
                  Padding(
                    padding: const EdgeInsets.only(top: ZadSpacing.xs),
                    child: Wrap(
                      spacing: ZadSpacing.sm,
                      children: <Widget>[
                        if (offered && onFix != null)
                          if (quiet)
                            OutlinedButton(
                              style: OutlinedButton.styleFrom(
                                minimumSize: const Size(44, 44),
                              ),
                              onPressed: onFix,
                              child: Text(_fixLabel(l10n, row.fix!)),
                            )
                          else
                            FilledButton.tonal(
                              style: FilledButton.styleFrom(
                                minimumSize: const Size(44, 44),
                              ),
                              onPressed: onFix,
                              child: Text(_fixLabel(l10n, row.fix!)),
                            ),
                        if (onAlt != null)
                          TextButton(
                            style: TextButton.styleFrom(
                              minimumSize: const Size(44, 44),
                            ),
                            onPressed: onAlt,
                            child: Text(l10n.zadStatusFixPaste),
                          ),
                        if (onLater != null)
                          TextButton(
                            style: TextButton.styleFrom(
                              minimumSize: const Size(44, 44),
                            ),
                            onPressed: onLater,
                            child: Text(l10n.homeLocationLater),
                          ),
                        if (onOff != null)
                          TextButton(
                            style: TextButton.styleFrom(
                              minimumSize: const Size(44, 44),
                              foregroundColor: ZadColors.inkMuted,
                            ),
                            onPressed: onOff,
                            child: Text(switch (row.kind) {
                              ZadStatusKind.streets ||
                              ZadStatusKind.sleep ||
                              ZadStatusKind.apps => l10n.zadStatusTurnOff,
                              _ => l10n.zadStatusTurnOffSettings,
                            }),
                          ),
                      ],
                    ),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  static IconData _icon(ZadStatusKind kind) => switch (kind) {
    ZadStatusKind.bank => Icons.account_balance_outlined,
    ZadStatusKind.notifications => Icons.notifications_outlined,
    ZadStatusKind.location => Icons.location_on_outlined,
    ZadStatusKind.background => Icons.near_me_outlined,
    ZadStatusKind.streets => Icons.storefront_outlined,
    ZadStatusKind.sleep => Icons.bedtime_outlined,
    ZadStatusKind.apps => Icons.apps_outlined,
    ZadStatusKind.battery => Icons.battery_charging_full_outlined,
  };

  static String titleOf(ZadL10n l10n, ZadStatusKind kind) => switch (kind) {
    ZadStatusKind.bank => l10n.zadStatusBank,
    ZadStatusKind.notifications => l10n.zadStatusNotifications,
    ZadStatusKind.location => l10n.zadStatusLocation,
    ZadStatusKind.background => l10n.zadStatusBackground,
    ZadStatusKind.streets => l10n.zadStatusStreets,
    ZadStatusKind.sleep => l10n.zadStatusSleep,
    ZadStatusKind.apps => l10n.zadStatusApps,
    ZadStatusKind.battery => l10n.zadStatusBattery,
  };

  static String _detail(ZadL10n l10n, ZadStatusReason reason) =>
      switch (reason) {
        ZadStatusReason.bankOk => l10n.zadStatusBankOk,
        ZadStatusReason.bankOff => l10n.zadStatusBankOff,
        ZadStatusReason.bankStalled => l10n.zadStatusBankStalled,
        ZadStatusReason.bankSilent => l10n.bankWaitingFirst,
        ZadStatusReason.bankIdle => l10n.zadStatusBankIdle,
        ZadStatusReason.streetsOk => l10n.zadStatusBackgroundOk,
        ZadStatusReason.streetsIdle => l10n.zadStatusStreetsIdle,
        ZadStatusReason.streetsNeedsAlways => l10n.zadStatusBackgroundOff,
        ZadStatusReason.streetsNeedsLocation => l10n.zadStatusStreetsNoLocation,
        ZadStatusReason.sleepOk => l10n.zadStatusSleepOk,
        ZadStatusReason.sleepIdle => l10n.zadStatusSleepIdle,
        ZadStatusReason.sleepNoAccess => l10n.zadStatusSleepNoAccess,
        ZadStatusReason.appsOk => l10n.zadStatusAppsOk,
        ZadStatusReason.appsIdle => l10n.zadStatusAppsIdle,
        ZadStatusReason.appsNoAccess => l10n.appChoiceNeedsAccess,
        ZadStatusReason.notificationsOk => l10n.zadStatusNotificationsOk,
        ZadStatusReason.notificationsOff => l10n.zadStatusNotificationsOff,
        ZadStatusReason.locationOk => l10n.zadStatusLocationOk,
        ZadStatusReason.locationServiceOff => l10n.zadStatusLocationServiceOff,
        ZadStatusReason.locationDenied => l10n.zadStatusLocationDenied,
        ZadStatusReason.backgroundOk => l10n.zadStatusBackgroundOk,
        ZadStatusReason.backgroundOff => l10n.zadStatusBackgroundOff,
        ZadStatusReason.batteryOk => l10n.zadStatusBatteryOk,
        ZadStatusReason.batteryWarn => l10n.zadStatusBatteryWarn,
      };

  static String _fixLabel(ZadL10n l10n, ZadStatusFix fix) => switch (fix) {
    ZadStatusFix.openBankSettings ||
    ZadStatusFix.openAppSettings => l10n.zadStatusFixOpenSettings,
    ZadStatusFix.openLocationSettings => l10n.zadStatusFixLocationOn,
    ZadStatusFix.askNotifications ||
    ZadStatusFix.askLocation ||
    ZadStatusFix.askBackground => l10n.zadStatusFixAllow,
    ZadStatusFix.askBattery => l10n.zadStatusFixBattery,
    ZadStatusFix.pasteMessage => l10n.zadStatusFixPaste,
    ZadStatusFix.enableBank ||
    ZadStatusFix.enableStreets ||
    ZadStatusFix.enableSleep => l10n.zadStatusTurnOn,
    ZadStatusFix.chooseApps => l10n.zadStatusChoose,
  };
}
