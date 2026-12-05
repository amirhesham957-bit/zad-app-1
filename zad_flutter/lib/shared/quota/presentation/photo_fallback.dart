/// What a refused or unreadable photo says, and the other way in: say it (or
/// type it). Used by every screen that sends a picture to be read.
library;

import 'dart:async';

import 'package:flutter/material.dart';
import 'package:zad/core/design/tokens/zad_spacing.dart';
import 'package:zad/core/l10n/l10n.dart';
import 'package:zad/shared/navigation/zad_screens.dart';
import 'package:zad/shared/quota/domain/server_refusal.dart';

/// The words for [refusal] in the app's language; the server's own words for
/// anything the app has no words of its own for.
String refusalMessage(ZadL10n l, ServerRefusal refusal) =>
    switch (refusal.code) {
      kFreePhotoCap => l.photoCapMessage,
      kVisionUnavailable => l.photoUnavailableMessage,
      _ => refusal.message,
    };

/// The title that goes with [refusalMessage].
String refusalTitle(ZadL10n l, ServerRefusal refusal) => switch (refusal.code) {
  kFreePhotoCap => l.photoCapTitle,
  kVisionUnavailable => l.photoUnavailableTitle,
  _ => refusal.title,
};

/// The same, as a snack bar with the voice button.
SnackBar photoFallbackSnack(BuildContext context, ServerRefusal refusal) {
  final l = context.l10n;
  // The snack bar can outlive the widget that showed it: the root context
  // stays.
  final root = Navigator.of(context, rootNavigator: true).context;
  return SnackBar(
    content: Text(refusalMessage(l, refusal)),
    duration: const Duration(seconds: 8),
    action: SnackBarAction(
      label: l.photoSayIt,
      onPressed: () => unawaited(ZadScreens.showVoiceSheet(root)),
    ),
  );
}

/// The buttons under the message: voice, and typing when [onType] is given.
class PhotoFallbackActions extends StatelessWidget {
  /// Creates them.
  const new({this.onType, super.key});

  /// Opens the manual entry; null where the form is already on screen.
  final VoidCallback? onType;

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    return Padding(
      padding: const EdgeInsets.only(top: ZadSpacing.md),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: <Widget>[
          FilledButton.icon(
            onPressed: () => unawaited(ZadScreens.showVoiceSheet(context)),
            icon: const Icon(Icons.mic),
            label: Text(l.photoSayIt),
          ),
          if (onType != null)
            TextButton(onPressed: onType, child: Text(l.photoTypeIt)),
        ],
      ),
    );
  }
}
