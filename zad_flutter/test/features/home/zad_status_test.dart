import 'package:flutter_test/flutter_test.dart';
import 'package:zad/features/home/domain/zad_status.dart';
import 'package:zad/shared/bank/application/bank_access_controller.dart';
import 'package:zad/shared/nearby/data/location_source.dart';

void main() {
  final now = DateTime.utc(2026, 11, 7, 15);

  group('showBankBanner', () {
    test('not read yet: nothing', () {
      expect(
        showBankBanner(const BankAccessState(granted: false, pending: 0)),
        isFalse,
      );
    });

    test('a new account that never had access: the setup card asks', () {
      expect(
        showBankBanner(
          BankAccessState(granted: false, pending: 0, checkedAt: now),
        ),
        isFalse,
      );
    });

    test('access taken back after it had worked: the banner', () {
      final s = BankAccessState(
        granted: false,
        pending: 0,
        lastConnectedAt: now.subtract(const Duration(days: 3)),
        checkedAt: now,
      );
      expect(s.health, BankAccessHealth.notGranted);
      expect(showBankBanner(s), isTrue);
    });

    test('granted but silent past the stall window: the banner', () {
      final s = BankAccessState(
        granted: true,
        pending: 0,
        lastConnectedAt: now.subtract(const Duration(days: 5)),
        lastCapturedAt: now.subtract(const Duration(days: 4)),
        lastSeenAnyAt: now.subtract(
          kListenerStallAfter + const Duration(hours: 1),
        ),
        checkedAt: now,
      );
      expect(s.health, BankAccessHealth.stalled);
      expect(showBankBanner(s), isTrue);
    });

    test('flowing: nothing', () {
      final s = BankAccessState(
        granted: true,
        pending: 0,
        lastConnectedAt: now.subtract(const Duration(days: 1)),
        lastCapturedAt: now.subtract(const Duration(hours: 1)),
        lastSeenAnyAt: now.subtract(const Duration(minutes: 5)),
        checkedAt: now,
      );
      expect(s.health, BankAccessHealth.flowing);
      expect(showBankBanner(s), isFalse);
    });
  });

  group('showLocationBanner', () {
    test('granted or unreadable: nothing', () {
      expect(showLocationBanner(LocationAccess.granted, null, now), isFalse);
      expect(showLocationBanner(null, null, now), isFalse);
    });

    test('refused, refused for good, or switched off: the banner', () {
      for (final a in <LocationAccess>[
        LocationAccess.denied,
        LocationAccess.deniedForever,
        LocationAccess.serviceOff,
      ]) {
        expect(showLocationBanner(a, null, now), isTrue, reason: '$a');
      }
    });

    test('«مش دلوقتي» puts it away for a week, then it comes back', () {
      final snoozed = now.subtract(const Duration(days: 2));
      expect(showLocationBanner(LocationAccess.denied, snoozed, now), isFalse);
      expect(
        showLocationBanner(
          LocationAccess.denied,
          snoozed,
          snoozed.add(kLocationBannerSnooze),
        ),
        isTrue,
      );
    });
  });

  group('zadStatusRows', () {
    final flowing = BankAccessState(
      granted: true,
      pending: 0,
      lastConnectedAt: now.subtract(const Duration(days: 1)),
      lastCapturedAt: now.subtract(const Duration(hours: 1)),
      lastSeenAnyAt: now.subtract(const Duration(minutes: 5)),
      checkedAt: now,
    );
    final stalled = BankAccessState(
      granted: true,
      pending: 0,
      lastConnectedAt: now.subtract(const Duration(days: 5)),
      lastCapturedAt: now.subtract(const Duration(days: 4)),
      lastSeenAnyAt: now.subtract(
        kListenerStallAfter + const Duration(hours: 1),
      ),
      checkedAt: now,
    );

    test('everything working: all rows ok, nothing needs attention', () {
      final rows = zadStatusRows(
        ZadStatusReading(
          bank: flowing,
          notificationsOn: true,
          location: LocationAccess.granted,
          backgroundNeeded: true,
          backgroundGranted: true,
          batteryUnrestricted: true,
        ),
      );
      expect(rows, hasLength(5));
      expect(rows.every((r) => r.level == ZadStatusLevel.ok), isTrue);
      expect(rows.any((r) => r.needsAttention), isFalse);
    });

    test('broken rows come first, each with its fix', () {
      final rows = zadStatusRows(
        ZadStatusReading(
          bank: stalled,
          notificationsOn: true,
          location: LocationAccess.serviceOff,
          batteryUnrestricted: false,
        ),
      );
      expect(rows.map((r) => r.kind).toList(), <ZadStatusKind>[
        ZadStatusKind.bank,
        ZadStatusKind.location,
        ZadStatusKind.battery,
        ZadStatusKind.notifications,
      ]);
      expect(rows[0].fix, ZadStatusFix.openBankSettings);
      // E28 item 8: no listening, so «paste the message here» is offered too.
      expect(rows[0].alt, ZadStatusFix.pasteMessage);
      expect(rows[0].level, ZadStatusLevel.off);
      expect(rows[1].fix, ZadStatusFix.openLocationSettings);
      expect(rows[2].level, ZadStatusLevel.warn);
    });

    test('lost access after a connection offers the paste way out', () {
      final lost = BankAccessState(
        granted: false,
        pending: 0,
        lastConnectedAt: now.subtract(const Duration(days: 3)),
        checkedAt: now,
      );
      final row = zadStatusRows(ZadStatusReading(bank: lost)).single;
      expect(row.reason, ZadStatusReason.bankOff);
      expect(row.alt, ZadStatusFix.pasteMessage);
    });

    test('granted and nothing yet: on, waiting, nothing to open', () {
      final silent = BankAccessState(granted: true, pending: 0, checkedAt: now);
      final row = zadStatusRows(ZadStatusReading(bank: silent)).single;
      expect(row.reason, ZadStatusReason.bankSilent);
      expect(row.level, ZadStatusLevel.ok);
      expect(row.fix, isNull);
    });

    test('a brand-new account: bank reading is offered, nothing to fix', () {
      final fresh = BankAccessState(granted: false, pending: 0, checkedAt: now);
      final row = zadStatusRows(ZadStatusReading(bank: fresh)).single;
      expect(row.level, ZadStatusLevel.idle);
      expect(row.fix, ZadStatusFix.enableBank);
      expect(row.needsAttention, isFalse);
    });

    test('location fixes follow how it is refused', () {
      ZadStatusFix? fixFor(LocationAccess a) =>
          zadStatusRows(ZadStatusReading(bank: flowing, location: a))
              .firstWhere((r) => r.kind == ZadStatusKind.location)
              .fix;
      expect(fixFor(LocationAccess.denied), ZadStatusFix.askLocation);
      expect(
        fixFor(LocationAccess.deniedForever),
        ZadStatusFix.openAppSettings,
      );
      expect(
        fixFor(LocationAccess.serviceOff),
        ZadStatusFix.openLocationSettings,
      );
    });

    test('«مش دلوقتي» keeps the row listed but not counted', () {
      final rows = zadStatusRows(
        ZadStatusReading(
          bank: flowing,
          location: LocationAccess.denied,
          locationSnoozed: true,
        ),
      );
      final loc = rows.firstWhere((r) => r.kind == ZadStatusKind.location);
      expect(loc.snoozed, isTrue);
      expect(loc.needsAttention, isFalse);
    });

    test('background shows only for an account that uses it', () {
      final without = zadStatusRows(
        ZadStatusReading(bank: flowing, backgroundGranted: false),
      );
      expect(without.any((r) => r.kind == ZadStatusKind.background), isFalse);
      final needed = zadStatusRows(
        ZadStatusReading(
          bank: flowing,
          backgroundNeeded: true,
          backgroundGranted: false,
        ),
      );
      expect(needed.first.kind, ZadStatusKind.background);
      expect(needed.first.fix, ZadStatusFix.askBackground);
    });

    test('unreadable rows are left out', () {
      expect(
        zadStatusRows(ZadStatusReading(bank: flowing)).map((r) => r.kind),
        <ZadStatusKind>[ZadStatusKind.bank],
      );
    });
  });

  group('streets, sleep and a child (item 61)', () {
    final flowing = BankAccessState(
      granted: true,
      pending: 0,
      lastConnectedAt: now,
      lastCapturedAt: now,
      lastSeenAnyAt: now,
      checkedAt: now,
    );
    final noAccess = BankAccessState(
      granted: false,
      pending: 0,
      checkedAt: now,
    );
    ZadStatusRow? row(ZadStatusReading r, ZadStatusKind kind) =>
        zadStatusRows(r).where((x) => x.kind == kind).firstOrNull;

    test('street alerts on without «طول الوقت»: their own row, once', () {
      final r = ZadStatusReading(
        bank: flowing,
        location: LocationAccess.granted,
        backgroundNeeded: true,
        backgroundGranted: false,
        streetsEnabled: true,
      );
      expect(
        row(r, ZadStatusKind.streets)!.reason,
        ZadStatusReason.streetsNeedsAlways,
      );
      expect(row(r, ZadStatusKind.background), isNull);
    });

    test('sleep learning without notification access records nothing', () {
      final r = ZadStatusReading(bank: noAccess, sleepOn: true);
      final sleep = row(r, ZadStatusKind.sleep)!;
      expect(sleep.reason, ZadStatusReason.sleepNoAccess);
      expect(sleep.needsAttention, isTrue);
      expect(sleep.canTurnOff, isTrue);
    });

    test('no platform answer: no sleep or streets row', () {
      final kinds = zadStatusRows(
        const ZadStatusReading(
          bank: BankAccessState(granted: false, pending: 0),
          sleepOn: false,
        ),
      );
      expect(kinds, isEmpty);
    });

    test('chosen apps: offered when none, stopped without access', () {
      final none = row(
        ZadStatusReading(bank: flowing, chosenApps: 0),
        ZadStatusKind.apps,
      )!;
      expect(none.level, ZadStatusLevel.idle);
      expect(none.canTurnOff, isFalse);
      final stopped = row(
        ZadStatusReading(bank: noAccess, chosenApps: 2),
        ZadStatusKind.apps,
      )!;
      expect(stopped.reason, ZadStatusReason.appsNoAccess);
      expect(stopped.canTurnOff, isTrue);
    });

    test("a child: only the phone's own permissions", () {
      final kinds = zadStatusRows(
        ZadStatusReading(
          bank: flowing,
          notificationsOn: true,
          location: LocationAccess.granted,
          backgroundNeeded: true,
          backgroundGranted: true,
          streetsEnabled: false,
          sleepOn: false,
          chosenApps: 1,
          child: true,
        ),
      ).map((x) => x.kind).toSet();
      expect(kinds, <ZadStatusKind>{
        ZadStatusKind.notifications,
        ZadStatusKind.location,
        ZadStatusKind.background,
      });
    });
  });

  group('activationChanges: one reminder per stop', () {
    List<ZadStatusRow> location({required bool on, bool snoozed = false}) =>
        <ZadStatusRow>[
          ZadStatusRow(
            kind: ZadStatusKind.location,
            level: on ? ZadStatusLevel.ok : ZadStatusLevel.off,
            reason: on
                ? ZadStatusReason.locationOk
                : ZadStatusReason.locationDenied,
            snoozed: snoozed,
          ),
        ];

    test('never on: silent', () {
      final c = activationChanges(location(on: false), <String, String>{});
      expect(c.remind, isEmpty);
    });

    test('on then off: once, taken back when it works again', () {
      final on = activationChanges(location(on: true), <String, String>{});
      final stopped = activationChanges(location(on: false), on.memory);
      expect(stopped.remind, <ZadStatusKind>[ZadStatusKind.location]);
      final again = activationChanges(location(on: false), stopped.memory);
      expect(again.remind, isEmpty);
      final back = activationChanges(location(on: true), again.memory);
      expect(back.clear, <ZadStatusKind>[ZadStatusKind.location]);
      expect(
        activationChanges(location(on: false), back.memory).remind,
        isNotEmpty,
      );
    });

    test("put away or the customer's own no: silent", () {
      expect(
        activationChanges(location(on: false), <String, String>{
          'location': kActivationMine,
        }).remind,
        isEmpty,
      );
      final put = activationChanges(
        location(on: false, snoozed: true),
        <String, String>{'location': kActivationTold},
      );
      expect(put.remind, isEmpty);
      expect(put.clear, <ZadStatusKind>[ZadStatusKind.location]);
    });
  });
}
