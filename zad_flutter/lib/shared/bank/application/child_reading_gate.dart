/// Tells the listener whether the account on this phone is a child's: nothing
/// is read on one (item 60). Kept natively, so it holds with the app closed.
library;

import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:zad/shared/bank/data/notification_drain.dart';
import 'package:zad/shared/family/application/family_controller.dart';
import 'package:zad/shared/family/data/family_repository.dart';
import 'package:zad/shared/kids/application/kids_mode_controller.dart';

/// Watched by the shell. Says nothing until the family has been read, so a
/// child's flag is never cleared by a cold start.
final Provider<void> childReadingGateProvider = Provider<void>((ref) {
  try {
    if (ref.watch(familyControllerProvider).status is FamilyUnknown) return;
    final child = ref.watch(isChildRoleProvider);
    unawaited(
      ref
          .read(bankListenerProvider)
          .setChildAccount(child: child)
          .catchError((Object e) => debugPrint('[reading] child gate: $e')),
    );
  } on Object catch (e) {
    // No family graph or plugin (a test host).
    debugPrint('[reading] child gate: $e');
  }
});
