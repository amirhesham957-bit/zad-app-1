/// The card that says whether bank messages are reaching the app.
///
/// It reports three states, and the middle one is why it exists: granted but
/// silent. A banner that only read the permission could not tell a working
/// channel from a dead one, and the ingest table stayed empty for weeks with
/// the switch showing on.
library;

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:zad/core/design/components/zad_card.dart';
import 'package:zad/core/design/tokens/zad_colors.dart';
import 'package:zad/core/design/tokens/zad_icons.dart';
import 'package:zad/core/design/tokens/zad_spacing.dart';
import 'package:zad/core/design/tokens/zad_typography.dart';
import 'package:zad/core/l10n/l10n.dart';
import 'package:zad/features/bank/presentation/bank_scene.dart';
import 'package:zad/shared/bank/application/bank_access_controller.dart';
import 'package:zad/shared/navigation/zad_slots.dart';

/// Shows the bank channel's health, and the one action that repairs it.
class BankAccessCard extends ConsumerWidget {
  /// Creates the card.
  const new({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(bankAccessControllerProvider);
    final controller = ref.read(bankAccessControllerProvider.notifier);

    // Nothing to say while it is working and quiet. A permanent green tick for
    // something the user never asked about is noise on the one screen that has
    // to stay readable.
    if (state.health == BankAccessHealth.flowing) {
      return const SizedBox.shrink();
    }

    final (icon, accent, title, message, action) = switch (state.health) {
      BankAccessHealth.notGranted => (
        ZadIcons.pending,
        ZadColors.mustardOchre,
        'خلّي زاد يقرا رسايل البنك',
        'لما تسمح لزاد يشوف الإشعارات، هيسجّل مصاريفك من رسايل البنك من غير ما '
            'تكتب حاجة. زاد بيقرا الإشعار بس — مش بيبعت ولا بيكتب رسايل.',
        'افتح الإعدادات',
      ),
      // Granted and nothing yet is waiting, not a fault: nothing to open.
      BankAccessHealth.grantedButSilent => (
        ZadIcons.synced,
        ZadColors.green600,
        context.l10n.bankWaitingFirst,
        '',
        null,
      ),
      BankAccessHealth.stalled => (
        ZadIcons.failed,
        ZadColors.terracottaRust,
        'زاد بطّل يشوف رسايل البنك',
        'من يومين أو أكتر ماوصلش ولا إشعار، يعني أندرويد وقّف الخدمة. '
            'اقفل السماح لزاد وافتحه تاني من الإعدادات، والمصاريف هترجع '
            'تتسجّل لوحدها.',
        'افتح الإعدادات',
      ),
      BankAccessHealth.flowing => (
        ZadIcons.synced,
        ZadColors.green600,
        '',
        '',
        '',
      ),
    };

    return ZadCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          BankScene(phase: bankPhaseOf(state.health)),
          Row(
            children: <Widget>[
              DecoratedBox(
                decoration: BoxDecoration(
                  color: accent.withValues(alpha: 0.10),
                  shape: BoxShape.circle,
                ),
                child: Padding(
                  padding: const EdgeInsets.all(ZadSpacing.sm),
                  child: Icon(icon, size: 20, color: accent),
                ),
              ),
              const SizedBox(width: ZadSpacing.md),
              Expanded(
                child: Text(
                  title,
                  style: ZadType.titleSmall.copyWith(color: ZadColors.ink),
                ),
              ),
              if (state.checking)
                const SizedBox(
                  width: 16,
                  height: 16,
                  child: CircularProgressIndicator(strokeWidth: 2),
                ),
            ],
          ),
          if (message.isNotEmpty) ...<Widget>[
            const SizedBox(height: ZadSpacing.md),
            Text(
              message,
              style: ZadType.bodySmall.copyWith(color: ZadColors.inkMuted),
            ),
          ],
          const SizedBox(height: ZadSpacing.lg),
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: <Widget>[
              if (action != null) ...<Widget>[
                Expanded(
                  child: FilledButton(
                    onPressed: controller.openSettings,
                    child: Text(action),
                  ),
                ),
                const SizedBox(width: ZadSpacing.md),
              ],
              // Re-checking after the user comes back from system settings is
              // the whole loop: the app cannot be told when the switch moves.
              IconButton(
                onPressed: state.checking ? null : controller.refresh,
                icon: const Icon(ZadIcons.retry),
                tooltip: 'تحقق تاني',
              ),
            ],
          ),
          // A listener that stops is almost always the phone's battery
          // manager (Xiaomi, Oppo, Vivo…), and re-granting only helps until
          // it kills the service again (ZAD_PLAN ٣.١, «خلّي زاد شغال»).
          if (state.health == BankAccessHealth.stalled ||
              state.health == BankAccessHealth.grantedButSilent) ...<Widget>[
            const SizedBox(height: ZadSpacing.sm),
            TextButton.icon(
              onPressed: () => showKeepZadRunning(context),
              icon: const Icon(ZadIcons.battery, size: 18),
              label: const Text('خلّي زاد شغال على طول'),
            ),
          ],
        ],
      ),
    );
  }
}

/// «خلّي زاد شغال»: the battery and auto-start steps, on their own page.
Future<void> showKeepZadRunning(BuildContext context) =>
    Navigator.of(context).push<void>(
      MaterialPageRoute<void>(
        builder: (_) => Scaffold(
          appBar: AppBar(title: const Text('خلّي زاد شغال')),
          body: ListView(
            padding: const EdgeInsets.all(ZadSpacing.lg),
            children: <Widget>[ZadSlots.keepAliveGuide()],
          ),
        ),
      ),
    );
