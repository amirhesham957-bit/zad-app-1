/// Street alerts in the app's own engine: the settings switch, and the
/// runner that handles place events while the app is open.
library;

import 'dart:async';

import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:zad/core/data/providers.dart';
import 'package:zad/shared/auth/application/session_controller.dart';
import 'package:zad/shared/market/application/account_time_zone.dart';
import 'package:zad/shared/nearby/data/location_source.dart';
import 'package:zad/shared/places/application/child_zones.dart';
import 'package:zad/shared/places/application/place_engine.dart';
import 'package:zad/shared/places/data/background_location.dart';
import 'package:zad/shared/places/domain/places.dart';
import 'package:zad_geofence/zad_geofence.dart';

/// Where the switch stands.
enum StreetAlertsStatus {
  /// Not read yet.
  unknown,

  /// No geofence plugin (tests).
  unavailable,

  /// Off.
  off,

  /// On and registered.
  on,

  /// On, but "Allow all the time" is missing — nothing fires.
  needsAlways,

  /// Location is off on the phone, or refused outright.
  needsLocation,

  /// No position came in time.
  noFix,

  /// Android refused the fences for another reason.
  failed,
}

/// What the settings row shows.
@immutable
class StreetAlertsView {
  /// Creates a view.
  const new({
    this.status = StreetAlertsStatus.unknown,
    this.busy = false,
    this.homeLearned = false,
    this.commuteOn = false,
  });

  /// Where it stands.
  final StreetAlertsStatus status;

  /// Turning on or off.
  final bool busy;

  /// Whether home is known yet (two nights).
  final bool homeLearned;

  /// Whether the customer agreed to Zad learning their routine.
  final bool commuteOn;
}

/// The switch.
class StreetAlertsController extends Notifier<StreetAlertsView> {
  @override
  StreetAlertsView build() {
    unawaited(Future<void>.microtask(() => ref.mounted ? reload() : null));
    return const StreetAlertsView();
  }

  /// Reads where things stand — on open, and back from system settings.
  Future<void> reload() async {
    final engine = ref.read(placeEngineProvider);
    if (engine == null) {
      state = const StreetAlertsView(status: StreetAlertsStatus.unavailable);
      return;
    }
    final saved = await engine.state();
    final always = await ref.read(backgroundLocationProvider).granted();
    if (!ref.mounted) return;
    state = StreetAlertsView(
      status: !saved.enabled
          ? StreetAlertsStatus.off
          : always
          ? StreetAlertsStatus.on
          : StreetAlertsStatus.needsAlways,
      homeLearned: saved.home != null,
      commuteOn: saved.commuteOn,
    );
  }

  /// On, after the customer read why. Asks for location, then "all the
  /// time" (each only after [consent] says yes), then takes one fix and
  /// registers round it.
  Future<void> turnOn({required LocationConsent consent}) async {
    final engine = ref.read(placeEngineProvider);
    if (engine == null || state.busy) return;
    state = StreetAlertsView(busy: true, homeLearned: state.homeLearned);
    final source = ref.read(locationSourceProvider);
    final always = ref.read(backgroundLocationProvider);

    var access = await source.access();
    if (access == LocationAccess.denied) {
      // A no leaves the switch as it was: nothing was asked of the system.
      if (!await consent(LocationUse.foreground)) return await _declined();
      access = await source.request();
    }
    if (access != LocationAccess.granted) {
      return _settle(StreetAlertsStatus.needsLocation);
    }
    if (!await always.granted()) {
      if (!await consent(LocationUse.background)) return await _declined();
      if (!await always.request()) {
        return _settle(StreetAlertsStatus.needsAlways);
      }
    }
    final fix = await _fix();
    if (fix == null) return _settle(StreetAlertsStatus.noFix);
    try {
      await engine.enable(at: fix.at, zone: ref.read(accountTimeZoneProvider));
    } on Object catch (e) {
      debugPrint('[places] enable failed: $e');
      return _settle(StreetAlertsStatus.failed);
    }
    await reload();
  }

  /// Where the phone is now: a fresh fix, else a recent last one. An old one
  /// would put the fences round the wrong place.
  Future<Fix?> _fix() async {
    final source = ref.read(locationSourceProvider);
    final fresh = await source.current();
    if (fresh != null) return fresh;
    final last = await source.lastKnown();
    if (last != null &&
        ref.read(nowProvider)().toUtc().difference(last.takenAt) <=
            kLastKnownFor) {
      return last;
    }
    return null;
  }

  /// «ده بيتي»: home is where the phone is now. False when there is no
  /// position or Android refused the fences; nothing is changed then.
  Future<bool> setHomeHere() async {
    final engine = ref.read(placeEngineProvider);
    if (engine == null || state.busy) return false;
    state = StreetAlertsView(
      status: state.status,
      busy: true,
      homeLearned: state.homeLearned,
      commuteOn: state.commuteOn,
    );
    var saved = false;
    try {
      final fix = await _fix();
      if (fix != null) {
        await engine.setHome(fix.at);
        saved = true;
      }
    } on Object catch (e) {
      debugPrint('[places] set home failed: $e');
    }
    if (ref.mounted) await reload();
    return saved;
  }

  /// Off.
  Future<void> turnOff() async {
    final engine = ref.read(placeEngineProvider);
    if (engine == null || state.busy) return;
    state = StreetAlertsView(busy: true, homeLearned: state.homeLearned);
    try {
      await engine.disable();
    } on Object catch (e) {
      debugPrint('[places] disable failed: $e');
    }
    await reload();
  }

  /// The customer's yes or no to learning their routine. Returns false when
  /// a no could not reach the server; the phone has forgotten it regardless.
  Future<bool> setCommute({required bool on}) async {
    final engine = ref.read(placeEngineProvider);
    if (engine == null) return false;
    var reached = true;
    try {
      await engine.setCommute(on: on);
    } on Object catch (e) {
      debugPrint('[places] commute switch: $e');
      reached = false;
    }
    await reload();
    return reached;
  }

  /// The screen that fixes [StreetAlertsStatus.needsAlways] or
  /// [StreetAlertsStatus.needsLocation].
  Future<void> openSettings({required LocationConsent consent}) async {
    final needsLocation = state.status == StreetAlertsStatus.needsLocation;
    if (needsLocation &&
        await ref.read(locationSourceProvider).access() ==
            LocationAccess.serviceOff) {
      await ref.read(locationSourceProvider).openLocationSettings();
      return;
    }
    // The system page grants the permission too, so it is disclosed first.
    final use = needsLocation ? LocationUse.foreground : LocationUse.background;
    if (!await consent(use)) return;
    await ref.read(backgroundLocationProvider).openSettings();
  }

  Future<void> _declined() async {
    if (ref.mounted) await reload();
  }

  void _settle(StreetAlertsStatus status) {
    if (ref.mounted) {
      state = StreetAlertsView(status: status, homeLearned: state.homeLearned);
    }
  }
}

/// The switch.
final streetAlertsControllerProvider =
    NotifierProvider<StreetAlertsController, StreetAlertsView>(
      StreetAlertsController.new,
    );

/// Handles place events in the app's engine: those stored while it was
/// closed, on start, and each new one as it arrives. On start it also looks
/// the shops up again if the last look is older than [kRefreshEvery] — from
/// the phone's last position, which wakes no radio.
///
/// Watched by `ZadApp` for as long as the app lives; does nothing without a
/// geofence plugin or a signed-in account.
final Provider<void> placesRunnerProvider = Provider<void>((ref) {
  final engine = ref.watch(placeEngineProvider);
  if (engine == null || ref.watch(sessionControllerProvider) == null) return;
  final source = ref.read(locationSourceProvider);
  final now = ref.read(nowProvider);

  var queue = Future<void>.value();
  void run(Future<void> Function() job) {
    queue = queue.then((_) => job()).catchError((Object e) {
      debugPrint('[places] runner: $e');
    });
  }

  final arrivals = const ZadGeofence().arrivals.listen(
    (_) => run(engine.handlePending),
  );
  ref.onDispose(arrivals.cancel);

  run(engine.handlePending);
  // Android forgets every fence when location is switched off (and some
  // phones when the app is killed), and the plugin only re-registers after a
  // boot: so the app hands them over again on start and on every return to
  // the front (owner, 2026-11-20: location «sometimes disconnects»).
  run(() => reregisterFences(engine));
  final life = AppLifecycleListener(
    onResume: () => run(() async {
      await reregisterFences(engine);
      await engine.handlePending();
    }),
  );
  ref.onDispose(life.dispose);
  // A child's school zones (ZAD_LIVING_BRAIN.md slice 2): picked up on every
  // start, so a zone the parent added since is watched from now on.
  run(() => ref.read(childZonesSyncProvider).sync());
  run(() async {
    final saved = await engine.state();
    final last = saved.refreshedAt;
    if (!saved.enabled ||
        (last != null && now().difference(last) < kRefreshEvery)) {
      return;
    }
    final fix = await source.lastKnown();
    if (fix != null) await engine.refresh(fix.at);
  });
});

/// [PlaceEngine.reregister], with Android's refusal (no "all the time"
/// permission) said in the log instead of thrown: the status card on home
/// is where the customer is told.
Future<void> reregisterFences(PlaceEngine engine) async {
  try {
    await engine.reregister();
  } on Object catch (e) {
    debugPrint('[places] fences not re-registered: $e');
  }
}
