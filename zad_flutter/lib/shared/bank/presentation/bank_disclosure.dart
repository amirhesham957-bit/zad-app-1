/// Play's prominent disclosure for notification access, with an explicit yes or
/// no, shown before the system's notification-access page. A no opens nothing.
///
/// What is read, what leaves the phone and to whom, why, that OTP codes are
/// ignored and that it can be switched off are visible before the yes; only the
/// longer detail is folded away.
library;

import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:zad/core/design/components/zad_idle_motion.dart';
import 'package:zad/core/design/tokens/zad_colors.dart';
import 'package:zad/core/design/tokens/zad_spacing.dart';
import 'package:zad/core/design/tokens/zad_typography.dart';
import 'package:zad/core/l10n/l10n.dart';
import 'package:zad/shared/worlds/art/art.dart';

/// Shows the disclosure. True only when the customer agreed; false on a no, on
/// dismissal, and when [context] is gone.
Future<bool> discloseBankReading(BuildContext context) async {
  if (!context.mounted) return false;
  final l = context.l10n;
  final agreed = await showDialog<bool>(
    context: context,
    barrierDismissible: false,
    builder: (dialog) => AlertDialog(
      scrollable: true,
      icon: const _ShieldAndLock(),
      title: Text(l.bankDiscloseTitle),
      content: const _Disclosure(),
      actions: <Widget>[
        TextButton(
          onPressed: () => Navigator.of(dialog).pop(false),
          child: Text(l.locationDiscloseDecline),
        ),
        FilledButton(
          onPressed: () => Navigator.of(dialog).pop(true),
          child: Text(l.locationDiscloseAccept),
        ),
      ],
    ),
  );
  return agreed ?? false;
}

/// A shield with a lock that breathes now and then; still when the system
/// asks for no animation.
class _ShieldAndLock extends StatelessWidget {
  const new();

  @override
  Widget build(BuildContext context) => ExcludeSemantics(
    child: ZadIdlePlayer(
      first: const Duration(milliseconds: 200),
      every: const Duration(seconds: 3),
      builder: (context, t) => Transform.scale(
        scale: 1 + 0.08 * math.sin(math.pi * t),
        child: SizedBox.square(
          dimension: 64,
          child: Stack(
            alignment: Alignment.center,
            children: <Widget>[
              ZadArt.icon(ZadIconArt.shield, size: 64),
              const PositionedDirectional(
                end: 0,
                bottom: 0,
                child: CircleAvatar(
                  radius: 12,
                  backgroundColor: ZadColors.green700,
                  child: Icon(Icons.lock, size: 14, color: Colors.white),
                ),
              ),
            ],
          ),
        ),
      ),
    ),
  );
}

class _Disclosure extends StatelessWidget {
  const new();

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    Widget line(IconData icon, String text) => Padding(
      padding: const EdgeInsets.only(bottom: ZadSpacing.sm),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Icon(icon, size: 18, color: ZadColors.green700),
          const SizedBox(width: ZadSpacing.sm),
          Expanded(child: Text(text, style: ZadType.bodySmall)),
        ],
      ),
    );
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: <Widget>[
        line(Icons.visibility_outlined, l.bankDiscloseReads),
        line(Icons.cloud_upload_outlined, l.bankDiscloseSends),
        line(Icons.receipt_long_outlined, l.bankDiscloseWhy),
        line(Icons.password_outlined, l.bankDiscloseOtp),
        line(Icons.lock_outline, l.bankDiscloseTls),
        line(Icons.toggle_off_outlined, l.bankDiscloseOff),
        ExpansionTile(
          tilePadding: EdgeInsets.zero,
          childrenPadding: EdgeInsets.zero,
          shape: const Border(),
          title: Text(l.bankDiscloseMore, style: ZadType.labelLarge),
          children: <Widget>[
            Text(l.bankDiscloseBody, style: ZadType.bodySmall),
          ],
        ),
      ],
    );
  }
}
