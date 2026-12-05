/// The bank scene (E7): Zado at the top of the bank access card and of its
/// guide, saying in one line how the bank channel stands. Drawn inside
/// [ZadScene].
///
/// One phase per [BankAccessHealth] ([BankPhase.notGranted],
/// [BankPhase.silent], [BankPhase.stalled], [BankPhase.flowing]) plus
/// [BankPhase.guideStep] for the guide.
/// Ad point (E13): none, on purpose (sensitive money).
library;

import 'package:flutter/material.dart';
import 'package:zad/core/design/components/zad_scene.dart';
import 'package:zad/core/design/tokens/zad_colors.dart';
import 'package:zad/core/design/tokens/zad_spacing.dart';
import 'package:zad/core/design/tokens/zad_typography.dart';
import 'package:zad/core/l10n/l10n.dart';
import 'package:zad/shared/bank/application/bank_access_controller.dart';
import 'package:zad/shared/orb/domain/companion_state.dart';
import 'package:zad/shared/orb/presentation/companion_orb.dart';

/// Where the bank channel is.
enum BankPhase {
  /// Notification access is not granted.
  notGranted,

  /// Granted, but nothing was ever captured.
  silent,

  /// Granted, but the listener stopped receiving.
  stalled,

  /// Working.
  flowing,

  /// The guide is walking the customer through the steps.
  guideStep,
}

/// The phase for a health reading.
BankPhase bankPhaseOf(BankAccessHealth health) => switch (health) {
  BankAccessHealth.notGranted => BankPhase.notGranted,
  BankAccessHealth.grantedButSilent => BankPhase.silent,
  BankAccessHealth.stalled => BankPhase.stalled,
  BankAccessHealth.flowing => BankPhase.flowing,
};

/// Zado and one line about the bank channel.
class BankScene extends StatelessWidget {
  /// Creates the scene.
  const new({required this.phase, super.key});

  /// The state to draw.
  final BankPhase phase;

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final line = switch (phase) {
      BankPhase.notGranted => l.bankSceneNotGranted,
      BankPhase.silent => l.bankSceneSilent,
      BankPhase.stalled => l.bankSceneStalled,
      BankPhase.flowing => l.bankSceneFlowing,
      BankPhase.guideStep => l.bankSceneGuideStep,
    };
    final mood = switch (phase) {
      BankPhase.notGranted => CompanionState.idle,
      BankPhase.silent => CompanionState.happy,
      BankPhase.stalled => CompanionState.sad,
      BankPhase.flowing => CompanionState.happy,
      BankPhase.guideStep => CompanionState.listening,
    };
    return ZadScene(
      child: Padding(
        padding: const EdgeInsets.only(bottom: ZadSpacing.sm),
        child: Row(
          key: ValueKey<String>('bank-scene-${phase.name}'),
          children: <Widget>[
            CompanionOrb(
              state: mood,
              size: 64,
              animated: !MediaQuery.disableAnimationsOf(context),
            ),
            const SizedBox(width: ZadSpacing.md),
            Expanded(
              child: Semantics(
                liveRegion: true,
                child: Text(
                  line,
                  style: ZadType.bodyMedium.copyWith(color: ZadColors.slate),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
