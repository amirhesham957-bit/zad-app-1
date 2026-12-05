/// The other topics of «تقرير عن مدة» (item 54): the doses recorded over the
/// period, and what the family members who share their spending spent. Reads
/// only what the server already lets this account see.
library;

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/misc.dart' show FutureProviderFamily;
import 'package:zad/core/data/providers.dart';
import 'package:zad/shared/family/application/family_controller.dart';
import 'package:zad/shared/family/data/family_shares_remote.dart';
import 'package:zad/shared/family/domain/family.dart';
import 'package:zad/shared/pharmacy/application/pharmacy_controller.dart';
import 'package:zad/shared/pharmacy/data/pharmacy_repository.dart';

/// One medicine over the period.
typedef MedicineDoses = ({String name, int taken, bool out});

/// Recorded doses per medicine over the last `days` days.
final FutureProviderFamily<List<MedicineDoses>, int> periodDosesProvider =
    FutureProvider.autoDispose.family<List<MedicineDoses>, int>((
      ref,
      days,
    ) async {
      final medicines = ref.watch(pharmacyControllerProvider).medicines;
      if (medicines.isEmpty) return const <MedicineDoses>[];
      final repository = ref.watch(pharmacyRepositoryProvider);
      final since = ref
          .watch(nowProvider)()
          .toUtc()
          .subtract(Duration(days: days));
      return <MedicineDoses>[
        for (final m in medicines)
          (
            name: m.name,
            taken: await repository.dosesRecorded(m.id, since),
            out: m.isOutOfStock,
          ),
      ];
    }, retry: (_, _) => null);

/// A family member who shares their spending with this account.
typedef SharedSpending = ({
  String name,
  double spent,
  List<({String category, double amount})> top,
});

/// Their last thirty days, as `zad_family_member_view` gives them. A member
/// who did not agree is not in the list.
final FutureProvider<List<SharedSpending>> familySpendingProvider =
    FutureProvider.autoDispose<List<SharedSpending>>((ref) async {
      final view = ref.watch(familyControllerProvider);
      final remote = ref.watch(familySharesRemoteProvider);
      final out = <SharedSpending>[];
      for (final member in view.family?.members ?? const <FamilyMember>[]) {
        if (member.userId.isEmpty || member.userId == view.userId) continue;
        final seen = await remote.memberView(member.userId);
        final spent = seen.spent30d;
        if (spent == null) continue;
        out.add((name: member.alias, spent: spent, top: seen.topCategories));
      }
      return out;
    }, retry: (_, _) => null);
