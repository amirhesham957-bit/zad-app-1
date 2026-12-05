/// The form's «مسح العبوة بالكاميرا»: a photo of the box, the vision read, and
/// the form filled with what it read (Kotlin's camera button).
library;

import 'dart:async';
import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:zad/core/data/providers.dart';
import 'package:zad/core/design/tokens/zad_spacing.dart';
import 'package:zad/core/design/tokens/zad_typography.dart';
import 'package:zad/core/l10n/l10n.dart';
import 'package:zad/shared/ads/presentation/ai_wait_ad.dart';
import 'package:zad/shared/quota/application/retry_after_ad.dart';
import 'package:zad/shared/quota/domain/ad_kind.dart';
import 'package:zad/shared/quota/domain/server_refusal.dart';
import 'package:zad/shared/quota/presentation/ad_or_premium_actions.dart';
import 'package:zad/shared/quota/presentation/out_of_attempts_sheet.dart';
import 'package:zad/shared/quota/presentation/photo_fallback.dart';
import 'package:zad/shared/scan/data/receipt_scanner.dart';
import 'package:zad/shared/scan/data/vision_scanner.dart';
import 'package:zad/shared/worlds/art/art.dart';

/// The scan row.
class PharmacyScanRow extends ConsumerStatefulWidget {
  /// Creates the row; [onRead] gets a reading to fill the form from.
  const new({required this.onRead, super.key});

  /// A box was read.
  final ValueChanged<ScannedMedicine> onRead;

  @override
  ConsumerState<PharmacyScanRow> createState() => _PharmacyScanRowState();
}

class _PharmacyScanRowState extends ConsumerState<PharmacyScanRow> {
  bool _scanning = false;

  /// The photo the server refused for want of attempts, kept so an ad can pay
  /// for it and it is read again without a second shot.
  Uint8List? _refusedImage;

  /// The server's own words for the refusal.
  String? _refusedMessage;

  Future<void> _scanBox() async {
    final userId = ref.read(signedInUserIdProvider)();
    if (userId == null || _scanning) return;
    final image = await ref
        .read(receiptCameraProvider)
        .capture(ReceiptImageSource.camera);
    if (image == null || !mounted) return;
    await _read(userId, image, afterAd: false);
  }

  /// After the ad: the kept photo again, once the reward has landed.
  Future<void> _retryRefused({List<Duration> delays = adRetryDelays}) async {
    final userId = ref.read(signedInUserIdProvider)();
    final image = _refusedImage;
    if (userId == null || image == null || _scanning) return;
    await _read(userId, image, afterAd: true, delays: delays);
  }

  Future<void> _read(
    String userId,
    Uint8List image, {
    required bool afterAd,
    List<Duration> delays = adRetryDelays,
  }) async {
    final messenger = ScaffoldMessenger.maybeOf(context);
    final l = context.l10n;
    setState(() {
      _scanning = true;
      _refusedImage = null;
      _refusedMessage = null;
    });
    final unclear = SnackBar(content: Text(l.phScanUnclear));
    Future<ScannedMedicine?> read() =>
        ref.read(visionScannerProvider).medicine(userId: userId, image: image);
    try {
      final result = await (afterAd
          ? retryAfterAd(delays: delays, run: read)
          : read());
      if (!mounted) return;
      if (result != null && result.name.trim().isNotEmpty) {
        widget.onRead(result);
        messenger?.showSnackBar(SnackBar(content: Text(l.phScanOk)));
      } else {
        messenger?.showSnackBar(unclear);
      }
    } on Object catch (error) {
      final refusal = serverRefusal(error);
      if (refusal != null && refusal.outOfAttempts && mounted) {
        setState(() {
          _refusedImage = image;
          _refusedMessage = refusal.message;
        });
        if (!afterAd) {
          unawaited(
            offerAdThenRetry(
              context,
              AdKind.scan,
              () => _retryRefused(delays: const <Duration>[Duration.zero]),
            ),
          );
        }
      } else if (refusal != null && offersPhotoFallback(refusal) && mounted) {
        // The form under this button is the typing way in.
        messenger?.showSnackBar(photoFallbackSnack(context, refusal));
      } else {
        messenger?.showSnackBar(unclear);
      }
    } finally {
      if (mounted) setState(() => _scanning = false);
    }
  }

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.stretch,
    children: <Widget>[
      OutlinedButton(
        onPressed: _scanning ? null : () => unawaited(_scanBox()),
        style: OutlinedButton.styleFrom(
          foregroundColor: Theme.of(context).colorScheme.primary,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            if (_scanning) ...<Widget>[
              const SizedBox.square(
                dimension: 18,
                child: CircularProgressIndicator(strokeWidth: 2),
              ),
              const SizedBox(width: ZadSpacing.sm),
              Flexible(
                child: Text(
                  context.l10n.phScanReading,
                  style: ZadType.labelMedium,
                ),
              ),
            ] else ...<Widget>[
              ZadArt.icon(ZadIconArt.camera, size: 22),
              const SizedBox(width: ZadSpacing.sm),
              Text(
                context.l10n.phScanBtn,
                style: ZadType.labelMedium.copyWith(
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ],
        ),
      ),
      // The balance ran out: an ad pays for the photo already taken.
      if (_refusedImage != null) ...<Widget>[
        const SizedBox(height: ZadSpacing.md),
        if (_refusedMessage != null)
          Text(
            _refusedMessage!,
            textAlign: TextAlign.center,
            style: ZadType.bodySmall,
          ),
        const SizedBox(height: ZadSpacing.sm),
        AdOrPremiumActions(
          kind: AdKind.scan,
          onEarned: () => unawaited(_retryRefused()),
        ),
      ],
      // One ad with the box scan (owner 15/11), under the disabled scan
      // button while the AI reads.
      if (_scanning) ...<Widget>[
        const SizedBox(height: ZadSpacing.lg),
        const ZadAiWaitAd(),
      ],
      const SizedBox(height: ZadSpacing.md),
    ],
  );
}
