// Three states, not two.
//
// "Granted" and "working" are different things, and the gap between them is
// what left an ingest table empty for weeks with the permission switched on.
// A reading that cannot express the middle state cannot report that failure.

import 'dart:io';

import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hive_ce_flutter/hive_flutter.dart';
import 'package:zad/core/data/local/boxes.dart';
import 'package:zad/core/data/providers.dart';
import 'package:zad/shared/bank/application/bank_access_controller.dart';
import 'package:zad/shared/bank/data/bank_capture_marker.dart';
import 'package:zad/shared/bank/data/notification_drain.dart';
import 'package:zad/shared/session/product_events.dart';
import 'package:zad_bank_listener/zad_bank_listener.dart';

class _FakeListener implements ZadBankListener {
  new({this.granted = true, this.pending = 0});

  bool granted;
  int pending;
  Exception? failWith;
  int rebinds = 0;
  int settingsOpened = 0;
  DateTime? lastSeenAnyAt;

  @override
  Future<bool> isPermissionGranted() async {
    if (failWith case final e?) throw e;
    return granted;
  }

  @override
  Future<bool> requestRebind() async {
    rebinds++;
    return granted;
  }

  @override
  Future<int> pendingCount() async => pending;

  @override
  Future<void> recordRejected({
    required String source,
    required String reason,
    required String rawText,
    required DateTime at,
  }) async {}

  @override
  Future<List<ParkedRejection>> takeRejected() async =>
      const <ParkedRejection>[];

  @override
  Future<List<({bool on, DateTime at})>> screenEvents() async =>
      const <({bool on, DateTime at})>[];

  @override
  Future<void> setScreenEventsEnabled({required bool enabled}) async {}

  @override
  Future<ListenerStatus> listenerStatus() async =>
      ListenerStatus(lastSeenAnyAt: lastSeenAnyAt);

  @override
  Future<void> sendTestNotification({
    required String title,
    required String body,
  }) async {}

  @override
  Future<void> registerBackgroundHandle(int handle) async {}

  @override
  Future<void> backgroundDone() async {}

  @override
  Stream<void> get captures => const Stream<void>.empty();

  @override
  Future<InstallInfo> installInfo() async => const InstallInfo(sdk: 34);

  @override
  Future<void> openAppDetails() async {}

  @override
  Future<void> openPermissionSettings() async => settingsOpened++;

  @override
  Future<List<CapturedNotification>> peek({int limit = 100}) async =>
      const <CapturedNotification>[];

  @override
  Future<void> acknowledge(Iterable<int> ids) async {}

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

void main() {
  late Directory dir;
  late Box<String> documents;
  late Box<String> chatBox;
  late _FakeListener listener;
  late ProviderContainer container;
  late List<String> pulses;

  final now = DateTime.utc(2026, 10, 10, 12);

  Future<void> build({
    bool granted = true,
    int pending = 0,
    DateTime? lastSeenAnyAt,
    bool? batteryUnrestricted,
  }) async {
    listener = _FakeListener(granted: granted, pending: pending)
      ..lastSeenAnyAt = lastSeenAnyAt;
    container = ProviderContainer(
      overrides: [
        nowProvider.overrideWithValue(() => now),
        localStoreProvider.overrideWithValue(
          ZadLocalStore(
            outbox: documents,
            transactions: documents,
            documents: documents,
            chat: chatBox,
            inventory: chatBox,
            shopping: chatBox,
            pharmacy: chatBox,
            subscriptions: chatBox,
            device: chatBox,
          ),
        ),
        bankListenerProvider.overrideWithValue(listener),
        batteryUnrestrictedProvider.overrideWithValue(
          () async => batteryUnrestricted,
        ),
        productEventsProvider.overrideWithValue(
          ProductEvents(
            send: (name) async => pulses.add(name),
            signedIn: () => true,
            now: () => now,
          ),
        ),
      ],
    );
  }

  setUp(() async {
    pulses = <String>[];
    dir = await Directory.systemTemp.createTemp('zad_access_test');
    Hive.init(dir.path);
    documents = await Hive.openBox<String>('documents');
    chatBox = await Hive.openBox<String>('chat');
  });

  tearDown(() async {
    container.dispose();
    await Hive.deleteFromDisk();
    await dir.delete(recursive: true);
  });

  test('not granted is not granted', () async {
    await build(granted: false);
    await container.read(bankAccessControllerProvider.notifier).refresh();

    expect(
      container.read(bankAccessControllerProvider).health,
      BankAccessHealth.notGranted,
    );
  });

  test('granted with nothing ever captured is reported, not hidden', () async {
    // The signature of a service Android never bound. A UI that only read the
    // permission would call this working.
    await build();
    await container.read(bankAccessControllerProvider.notifier).refresh();

    expect(
      container.read(bankAccessControllerProvider).health,
      BankAccessHealth.grantedButSilent,
    );
  });

  test('granted with something waiting is flowing', () async {
    await build(pending: 3);
    await container.read(bankAccessControllerProvider.notifier).refresh();

    expect(
      container.read(bankAccessControllerProvider).health,
      BankAccessHealth.flowing,
    );
  });

  test('a past capture counts, even with the inbox empty now', () async {
    await build();
    await container
        .read(bankCaptureMarkerProvider)
        .sawCapture(DateTime.utc(2026, 9, 20));
    await container.read(bankAccessControllerProvider.notifier).refresh();

    // Nothing pending because the drain already emptied it — that is health,
    // not silence.
    expect(
      container.read(bankAccessControllerProvider).health,
      BankAccessHealth.flowing,
    );
  });

  test(
    'a listener that saw nothing for two days is reported stopped',
    () async {
      // The owner's phone, 2026-10-05: it had captured before, so this read as
      // flowing and nothing said the channel had died.
      await build(lastSeenAnyAt: now.subtract(const Duration(days: 5)));
      await container
          .read(bankCaptureMarkerProvider)
          .sawCapture(DateTime.utc(2026, 10, 5));
      await container.read(bankAccessControllerProvider.notifier).refresh();

      expect(
        container.read(bankAccessControllerProvider).health,
        BankAccessHealth.stalled,
      );
    },
  );

  test('a quiet day is not a stopped listener', () async {
    // No bank message for five days, but the listener heard something within
    // the stall window (12 h): an 8-hour quiet night stays green.
    await build(lastSeenAnyAt: now.subtract(const Duration(hours: 8)));
    await container
        .read(bankCaptureMarkerProvider)
        .sawCapture(DateTime.utc(2026, 10, 5));
    await container.read(bankAccessControllerProvider.notifier).refresh();

    expect(
      container.read(bankAccessControllerProvider).health,
      BankAccessHealth.flowing,
    );
  });

  test('every check asks Android to rebind', () async {
    // A no-op when the service is already bound, and the only thing that fixes
    // it when it is not. Cheap enough to do unconditionally.
    //
    // Counted as "at least once" rather than exactly once on purpose: building
    // the controller kicks its own refresh, so a screen opening already costs
    // one. That is the intent — the repair should happen without anyone asking
    // for it.
    await build();
    await container.read(bankAccessControllerProvider.notifier).refresh();
    expect(listener.rebinds, greaterThanOrEqualTo(1));
  });

  test('it does not ask to rebind what was never granted', () async {
    await build(granted: false);
    await container.read(bankAccessControllerProvider.notifier).refresh();
    expect(listener.rebinds, 0);
  });

  test('a launch starts from the last check, not from "not granted"', () async {
    // Starting from false drew the enable-bank-reading step on home for a
    // moment on every launch, until the check answered and hid it again.
    await build();
    await container
        .read(bankCaptureMarkerProvider)
        .rememberAccess(granted: true, connectedAt: DateTime.utc(2026, 9, 27));

    final first = container.read(bankAccessControllerProvider);
    expect(first.granted, isTrue);
    expect(first.lastConnectedAt, DateTime.utc(2026, 9, 27));
  });

  test('a check keeps its answer for the next launch', () async {
    await build(granted: false);
    await container.read(bankAccessControllerProvider.notifier).refresh();
    expect(
      container.read(bankCaptureMarkerProvider).lastAccess().granted,
      isFalse,
    );

    listener.granted = true;
    await container.read(bankAccessControllerProvider.notifier).refresh();
    expect(
      container.read(bankCaptureMarkerProvider).lastAccess().granted,
      isTrue,
    );
  });

  test('a missing plugin reads as not granted, not as a crash', () async {
    await build();
    listener.failWith = MissingPluginException('no implementation');
    await container.read(bankAccessControllerProvider.notifier).refresh();

    expect(
      container.read(bankAccessControllerProvider).health,
      BankAccessHealth.notGranted,
    );
  });

  test('each reading leaves its pulse, once per window', () async {
    // ZAD_PLAN ٣.١: the 2026-10-05 stall was visible only to whoever opened
    // the screen. The server reads `bank.stalled` from the events table.
    await build(lastSeenAnyAt: now.subtract(const Duration(days: 5)));
    await container
        .read(bankCaptureMarkerProvider)
        .sawCapture(DateTime.utc(2026, 10, 5));
    final controller = container.read(bankAccessControllerProvider.notifier);
    await controller.refresh();
    await controller.refresh();
    await Future<void>.delayed(Duration.zero);

    expect(pulses, <String>['bank.stalled']);
  });

  test(
    'the battery exemption reaches the server while reading is on',
    () async {
      await build(batteryUnrestricted: false);
      await container.read(bankAccessControllerProvider.notifier).refresh();
      await Future<void>.delayed(Duration.zero);
      expect(pulses, contains('battery.restricted'));

      pulses.clear();
      container.dispose();
      await build(batteryUnrestricted: true);
      await container.read(bankAccessControllerProvider.notifier).refresh();
      await Future<void>.delayed(Duration.zero);
      expect(pulses, contains('battery.exempt'));
    },
  );

  test(
    'no battery event when reading is off or the answer is unknown',
    () async {
      await build(granted: false, batteryUnrestricted: false);
      await container.read(bankAccessControllerProvider.notifier).refresh();
      await Future<void>.delayed(Duration.zero);
      expect(pulses.where((p) => p.startsWith('battery.')), isEmpty);

      container.dispose();
      await build();
      await container.read(bankAccessControllerProvider.notifier).refresh();
      await Future<void>.delayed(Duration.zero);
      expect(pulses.where((p) => p.startsWith('battery.')), isEmpty);
    },
  );

  test('the pulse names every state', () {
    expect(BankAccessHealth.values.map(bankPulseEvent).toSet(), <String>{
      'bank.off',
      'bank.flowing',
      'bank.silent',
      'bank.stalled',
    });
  });
}
