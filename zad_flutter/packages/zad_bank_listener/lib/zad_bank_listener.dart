/// Captured Android notifications, durably.
///
/// The listener service runs whether or not the app is open — which is the
/// normal case for a bank message, not the exception — so what it captures
/// goes to SQLite on the device rather than to a Flutter engine that may not
/// exist. This package is the door to that inbox.
///
/// It deliberately holds no judgement about what is or is not a bank message.
/// That decision is in the app, in `bank_notification.dart`, pinned by parity
/// tests against the Kotlin it came from.
library;

import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';

/// One notification the service saw.
class CapturedNotification {
  /// Creates a captured notification.
  const new({
    required this.id,
    required this.packageName,
    required this.title,
    required this.text,
    required this.postedAt,
  });

  /// Reads a row from the platform channel.
  factory fromMap(Map<Object?, Object?> map) => CapturedNotification(
    id: (map['id']! as num).toInt(),
    packageName: map['package_name']! as String,
    title: map['title']! as String,
    text: map['text']! as String,
    postedAt: DateTime.fromMillisecondsSinceEpoch(
      (map['posted_at']! as num).toInt(),
      isUtc: true,
    ),
  );

  /// The inbox row id, used to acknowledge it.
  final int id;

  /// Which app posted it. Note the bank channel's package is the messaging
  /// app, and it is not in any tracked list.
  final String packageName;

  /// The notification's title.
  final String title;

  /// Its body.
  final String text;

  /// When the system posted it.
  final DateTime postedAt;
}

/// A message the filter set aside while the app was closed.
class ParkedRejection {
  /// Creates a parked rejection.
  const new({
    required this.source,
    required this.reason,
    required this.rawText,
    required this.at,
  });

  /// Reads a row from the platform channel.
  factory fromMap(Map<Object?, Object?> map) => ParkedRejection(
    source: map['source']! as String,
    reason: map['reason']! as String,
    rawText: map['raw_text']! as String,
    at: DateTime.fromMillisecondsSinceEpoch(
      (map['at']! as num).toInt(),
      isUtc: true,
    ),
  );

  /// Who sent it, as the app's log shows it.
  final String source;

  /// The app's name for why it was set aside.
  final String reason;

  /// The message.
  final String rawText;

  /// When it was set aside.
  final DateTime at;
}

/// An app the customer may let Zad read (item 60).
@immutable
class ReadableApp {
  /// Creates an app.
  const new({required this.packageName, this.label});

  /// Reads a row from the platform channel.
  factory fromMap(Map<Object?, Object?> map) => ReadableApp(
    packageName: map['package']! as String,
    label: map['label'] as String?,
  );

  /// Android's name for it.
  final String packageName;

  /// The name the customer knows, when the phone could tell.
  final String? label;
}

/// The plugin.
class ZadBankListener {
  /// Creates a listener over the default channel.
  const new();

  /// For tests.
  @visibleForTesting
  static const MethodChannel channel = MethodChannel(
    'com.aistudio.zad/bank_listener',
  );

  /// Whether the user has granted notification access.
  ///
  /// Granted is not the same as running — see [requestRebind].
  Future<bool> isPermissionGranted() async =>
      await channel.invokeMethod<bool>('isPermissionGranted') ?? false;

  /// Opens the system screen where the user grants it. There is no in-app
  /// prompt for this permission; it cannot be requested from code.
  Future<void> openPermissionSettings() =>
      channel.invokeMethod<void>('openPermissionSettings');

  /// The Android version and who installed the app — what decides whether
  /// Android 13+ hides the permission behind «restricted settings».
  Future<InstallInfo> installInfo() async {
    final map = await channel.invokeMapMethod<String, Object?>('installInfo');
    return InstallInfo(
      sdk: (map?['sdk'] as num?)?.toInt() ?? 0,
      installer: map?['installer'] as String?,
    );
  }

  /// Opens the app's own «App info» screen — where «Allow restricted
  /// settings» and the battery settings are.
  Future<void> openAppDetails() => channel.invokeMethod<void>('openAppDetails');

  /// Asks Android to bind the service again.
  ///
  /// Worth calling on every app open. Android kills notification listeners
  /// under memory pressure or after an update and sometimes never rebinds them
  /// on its own — which looks exactly like "the permission is off", except the
  /// permission is on and nothing is arriving. Returns false when there was
  /// nothing to do because access was never granted.
  Future<bool> requestRebind() async =>
      await channel.invokeMethod<bool>('requestRebind') ?? false;

  /// The oldest captured notifications, without consuming them.
  Future<List<CapturedNotification>> peek({int limit = 100}) async {
    final rows = await channel.invokeListMethod<Object?>(
      'peek',
      <String, Object>{'limit': limit},
    );
    return (rows ?? const <Object?>[])
        .cast<Map<Object?, Object?>>()
        .map(CapturedNotification.fromMap)
        .toList();
  }

  /// Drops the rows the app has taken responsibility for.
  ///
  /// Separate from [peek] on purpose: deleting on read means an app that dies
  /// between the two swallows the notification. Delivering twice is recoverable
  /// — the outbox collides on the row id — and losing a bank message is not.
  Future<void> acknowledge(Iterable<int> ids) => channel.invokeMethod<void>(
    'acknowledge',
    <String, Object>{'ids': ids.toList()},
  );

  /// When the service last bound, and when it last saw any notification at
  /// all (even one it then ignored) — Kotlin's `BankReadingStatus`. Null
  /// fields mean never.
  Future<ListenerStatus> listenerStatus() async {
    final map = await channel.invokeMapMethod<String, Object?>(
      'listenerStatus',
    );
    DateTime? at(Object? v) =>
        v is num ? DateTime.fromMillisecondsSinceEpoch(v.toInt()) : null;
    return ListenerStatus(
      lastConnectedAt: at(map?['lastConnectedAt']),
      lastSeenAnyAt: at(map?['lastSeenAnyAt']),
      testSentAt: at(map?['testSentAt']),
      testResult: map?['testResult'] as String?,
    );
  }

  /// Kotlin's `BankReadingStatus.sendTestNotification`: a real notification
  /// through the same listener path, marked so the service knows it.
  Future<void> sendTestNotification({
    required String title,
    required String body,
  }) => channel.invokeMethod<void>('sendTestNotification', <String, Object>{
    'title': title,
    'body': body,
  });

  /// Screen on/off moments the service recorded while bound, oldest first
  /// (the sleep rhythm, slice 37). They stay on the phone; only the window
  /// computed from them reaches the server.
  Future<List<({bool on, DateTime at})>> screenEvents() async {
    final rows = await channel.invokeListMethod<Object?>('screenEvents');
    return <({bool on, DateTime at})>[
      for (final r in (rows ?? const <Object?>[]).cast<Map<Object?, Object?>>())
        if (r['at'] case final num at)
          (
            on: r['on'] == true,
            at: DateTime.fromMillisecondsSinceEpoch(at.toInt(), isUtc: true),
          ),
    ];
  }

  /// Turns the recording on or off; off also deletes what was recorded.
  Future<void> setScreenEventsEnabled({required bool enabled}) =>
      channel.invokeMethod<void>('setScreenEventsEnabled', <String, Object>{
        'enabled': enabled,
      });

  /// The apps the customer chose, besides the banks and the SMS apps that are
  /// always read (item 60).
  Future<List<String>> chosenApps() async =>
      await channel.invokeListMethod<String>('chosenApps') ?? const <String>[];

  /// Replaces the choice.
  Future<void> setChosenApps(List<String> packages) =>
      channel.invokeMethod<void>('setChosenApps', <String, Object>{
        'packages': packages,
      });

  /// Apps that posted a notification and were not read: names only.
  Future<List<ReadableApp>> seenApps() => _apps('seenApps');

  /// Which of [packages] are installed. Android answers only for packages the
  /// app's manifest declares under `<queries>`.
  Future<List<ReadableApp>> installedApps(List<String> packages) =>
      _apps('installedApps', <String, Object>{'packages': packages});

  Future<List<ReadableApp>> _apps(String method, [Object? arguments]) async {
    final rows = await channel.invokeListMethod<Object?>(method, arguments);
    return (rows ?? const <Object?>[])
        .cast<Map<Object?, Object?>>()
        .map(ReadableApp.fromMap)
        .toList();
  }

  /// On a child's account nothing is read, and what waited is dropped.
  Future<void> setChildAccount({required bool child}) => channel
      .invokeMethod<void>('setChildAccount', <String, Object>{'child': child});

  /// Parks a message the app's filter set aside while the app was closed.
  ///
  /// The app's rejected log lives in Hive, which the background engine must
  /// not open (the app's engine may hold the same box). [reason] is the app's
  /// own name for it; this package does not interpret it.
  Future<void> recordRejected({
    required String source,
    required String reason,
    required String rawText,
    required DateTime at,
  }) => channel.invokeMethod<void>('recordRejected', <String, Object>{
    'source': source,
    'reason': reason,
    'rawText': rawText,
    'at': at.millisecondsSinceEpoch,
  });

  /// Everything parked by [recordRejected], oldest first, removed as it is
  /// read.
  Future<List<ParkedRejection>> takeRejected() async {
    final rows = await channel.invokeListMethod<Object?>('takeRejected');
    return (rows ?? const <Object?>[])
        .cast<Map<Object?, Object?>>()
        .map(ParkedRejection.fromMap)
        .toList();
  }

  /// How many are waiting. Cheap enough for a status row.
  Future<int> pendingCount() async =>
      await channel.invokeMethod<int>('pendingCount') ?? 0;

  /// Tells the service which Dart function to run when a notification
  /// arrives and the app is not running.
  ///
  /// [handle] is `PluginUtilities.getCallbackHandle(fn)!.toRawHandle()` for a
  /// top-level function marked `@pragma('vm:entry-point')`. The service
  /// stores it, so it survives the app being closed; an app update can move
  /// it, so the app registers it on every start.
  Future<void> registerBackgroundHandle(int handle) =>
      channel.invokeMethod<void>('registerBackgroundHandle', <String, Object>{
        'handle': handle,
      });

  /// Called by the background function when it is finished, so the service
  /// can shut its engine down. A no-op from the app's own engine.
  Future<void> backgroundDone() => channel.invokeMethod<void>('backgroundDone');

  /// Fires when the service captured something while the app is running —
  /// the cue to drain the inbox now rather than on the next tick.
  Stream<void> get captures => _captures.stream;

  static final StreamController<void> _captures =
      StreamController<void>.broadcast(onListen: _listenForCaptures);

  static void _listenForCaptures() {
    channel.setMethodCallHandler((call) async {
      if (call.method == 'captured') _captures.add(null);
    });
  }
}

/// Kotlin's `BankReadingStatus` readings.
class ListenerStatus {
  /// Creates a status.
  const new({
    this.lastConnectedAt,
    this.lastSeenAnyAt,
    this.testSentAt,
    this.testResult,
  });

  /// When the service last bound.
  final DateTime? lastConnectedAt;

  /// When it last saw any notification.
  final DateTime? lastSeenAnyAt;

  /// When the last test notification was sent.
  final DateTime? testSentAt;

  /// `sent`, `received_by_listener`, or null.
  final String? testResult;
}

/// How the app got onto the phone, for the restricted-settings question.
@immutable
class InstallInfo {
  /// Creates the reading.
  const new({required this.sdk, this.installer});

  /// `Build.VERSION.SDK_INT`; 0 when unknown.
  final int sdk;

  /// The installing package; null for a file installed by hand, or unknown.
  final String? installer;

  /// Whether Android may be holding notification access behind «restricted
  /// settings»: Android 13+ does that to any app not installed by a store.
  bool get mayBeRestricted =>
      sdk >= 33 &&
      installer != 'com.android.vending' &&
      installer != 'com.google.android.packageinstaller.store';
}
