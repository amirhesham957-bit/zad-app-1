// The member sheet is about a person: their name (or their role when the
// server only stored a default alias), three status chips, and an edit button
// for the admin and for the person themselves.

import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:zad/core/data/providers.dart';
import 'package:zad/core/design/zad_theme.dart';
import 'package:zad/core/l10n/l10n.dart';
import 'package:zad/features/family/presentation/family_tabs.dart';
import 'package:zad/shared/budget/application/budget_controller.dart';
import 'package:zad/shared/family/application/family_controller.dart';
import 'package:zad/shared/family/application/family_format.dart';
import 'package:zad/shared/family/application/family_life_controller.dart';
import 'package:zad/shared/family/data/family_repository.dart';
import 'package:zad/shared/family/domain/family.dart';
import 'package:zad/shared/family/domain/family_life.dart';
import 'package:zad/shared/worlds/application/world_views.dart';

class _Family extends FamilyController {
  new(this.initial);
  final FamilyView initial;
  @override
  FamilyView build() => initial;
  @override
  Future<void> refresh() async {}
}

class _Life extends FamilyLifeController {
  @override
  FamilyLifeView build() => const FamilyLifeView(isLoading: false);
  @override
  Future<void> refresh() async {}
}

class _Budget extends BudgetController {
  @override
  BudgetView build() => const BudgetView();
}

final DateTime _now = DateTime(2026, 11, 29, 12);

Family _family(String alias) => Family(
  id: 'f1',
  inviteCode: 'ZAD-1A2B3C4D5E',
  members: <FamilyMember>[
    FamilyMember(
      id: 'm1',
      userId: 'me',
      role: FamilyRole.admin,
      alias: alias,
    ),
    const FamilyMember(
      id: 'm2',
      userId: 'kid',
      role: FamilyRole.child,
      alias: 'سارة',
    ),
  ],
);

Map<String, dynamic> _roster(String name, {int? missed, int? tasks}) =>
    <String, dynamic>{
      'ok': true,
      'members': <Map<String, dynamic>>[
        <String, dynamic>{
          'id': 'm1',
          'user_id': 'me',
          'name': name,
          'is_me': true,
          'kind': 'adult',
          'role': 'admin',
          'last_seen_at': _now
              .subtract(const Duration(seconds: 30))
              .toIso8601String(),
          'missed_doses': ?missed,
          'open_tasks': ?tasks,
        },
      ],
    };

/// Opens the sheet of `m1` as [viewer] ('me' is the admin, 'kid' the child).
Future<void> _open(
  WidgetTester t, {
  required String viewer,
  required String alias,
  required Map<String, dynamic> roster,
}) async {
  await t.binding.setSurfaceSize(const Size(400, 900));
  addTearDown(() => t.binding.setSurfaceSize(null));
  final family = _family(alias);
  final view = FamilyView(status: InFamily(family), userId: viewer);
  await t.pumpWidget(
    ProviderScope(
      overrides: [
        familyControllerProvider.overrideWith(() => _Family(view)),
        familyLifeControllerProvider.overrideWith(_Life.new),
        budgetControllerProvider.overrideWith(_Budget.new),
        nowProvider.overrideWithValue(() => _now),
        worldRpcProvider.overrideWithValue((fn, params) async => roster),
      ],
      child: MaterialApp(
        theme: ZadTheme.light(),
        locale: const Locale('ar'),
        supportedLocales: ZadL10n.supportedLocales,
        localizationsDelegates: ZadL10n.localizationsDelegates,
        home: Builder(
          builder: (context) => Scaffold(
            body: TextButton(
              onPressed: () => unawaited(
                showMemberSheet(
                  context,
                  member: family.members.first,
                  view: view,
                  showFinancials: false,
                ),
              ),
              child: const Text('open'),
            ),
          ),
        ),
      ),
    ),
  );
  await t.tap(find.text('open'));
  await t.pumpAndSettle();
}

void main() {
  const edit = ValueKey<String>('member-sheet-edit-name');

  testWidgets('a default alias shows the role, not its first letter', (t) async {
    await _open(
      t,
      viewer: 'me',
      alias: 'فرد من العيلة',
      roster: _roster('فرد من العيلة', tasks: 3),
    );
    expect(
      find.descendant(
        of: find.byKey(const ValueKey<String>('member-sheet-title')),
        matching: find.text('مدير العائلة'),
      ),
      findsOneWidget,
    );
    expect(find.text('فرد من العيلة'), findsNothing);
    expect(find.text('ف'), findsNothing);
    expect(
      find.byKey(const ValueKey<String>('roster-avatar-icon')),
      findsOneWidget,
    );
  });

  testWidgets('a typed name stays the title with its initial', (t) async {
    await _open(t, viewer: 'me', alias: 'بابا', roster: _roster('بابا'));
    expect(find.text('بابا'), findsOneWidget);
    expect(find.text('ب'), findsOneWidget);
  });

  testWidgets('status chips hide counts the server did not send', (t) async {
    await _open(
      t,
      viewer: 'me',
      alias: 'بابا',
      roster: _roster('بابا', tasks: 3),
    );
    expect(
      find.byKey(const ValueKey<String>('roster-chip-seen')),
      findsOneWidget,
    );
    expect(
      find.byKey(const ValueKey<String>('roster-chip-tasks')),
      findsOneWidget,
    );
    expect(
      find.byKey(const ValueKey<String>('roster-chip-missed')),
      findsNothing,
    );
  });

  testWidgets('the admin gets the edit button, and it says it is coming', (
    t,
  ) async {
    await _open(t, viewer: 'me', alias: 'بابا', roster: _roster('بابا'));
    expect(find.byKey(edit), findsOneWidget);
    expect(t.getSize(find.byKey(edit)).shortestSide, greaterThanOrEqualTo(44));
    await t.tap(find.byKey(edit));
    await t.pumpAndSettle();
    await t.tap(find.text('حفظ'));
    await t.pumpAndSettle();
    expect(find.text('التعديل قريباً'), findsOneWidget);
  });

  testWidgets('a child looking at someone else has no edit button', (t) async {
    await _open(t, viewer: 'kid', alias: 'بابا', roster: _roster('بابا'));
    expect(find.byKey(edit), findsNothing);
  });

  test('isDefaultFamilyAlias knows the two server defaults only', () {
    expect(isDefaultFamilyAlias('رب الأسرة'), isTrue);
    expect(isDefaultFamilyAlias(' فرد من العيلة '), isTrue);
    expect(isDefaultFamilyAlias('بابا'), isFalse);
    expect(isDefaultFamilyAlias(''), isFalse);
  });
}
