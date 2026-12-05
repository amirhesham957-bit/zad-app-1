/// When the server turned a photo or a voice call down on purpose — the
/// attempts balance does not cover it (402), or the calls came too fast
/// (429) — in the server's own words (`zad-core-intelligence/meter.ts`).
///
/// The point is the right message: without this, a customer whose balance ran
/// out was told «مقدرتش أوصل للسيرفر» and went to check their connection.
library;

import 'dart:convert';

import 'package:supabase_flutter/supabase_flutter.dart';

/// The server's refusal: a title for the screen and its own message.
///
/// [outOfAttempts]: the balance ran out (402) — an ad can help there, the
/// pace (429) it cannot.
typedef ServerRefusal = ({
  String title,
  String message,
  bool outOfAttempts,
  String? code,
});

/// The free account's photos for today are used up.
const String kFreePhotoCap = 'free_photo_cap';

/// The photo reader itself is down or out of quota; the photo is not at fault.
const String kVisionUnavailable = 'vision_unavailable';

/// Whether another way in (voice, typing) should be offered with [refusal].
bool offersPhotoFallback(ServerRefusal? refusal) =>
    refusal?.code == kFreePhotoCap || refusal?.code == kVisionUnavailable;

/// The refusal behind [error], or null for any other failure (offline, a
/// server error), which the screen words itself.
ServerRefusal? serverRefusal(Object? error) {
  if (error is! FunctionException) return null;
  if (error.status != 402 && error.status != 429 && error.status != 503) {
    return null;
  }
  final details = switch (error.details) {
    final Map<dynamic, dynamic> map => map,
    final String text => _decode(text),
    _ => null,
  };
  final message = details?['message'];
  if (message is! String || message.isEmpty) return null;
  final code = details?['error'];
  // Any other 503 stays «could not reach the server».
  if (error.status == 503 && code != kVisionUnavailable) return null;
  return (
    code: code is String ? code : null,
    title: error.status == 402 ? 'رصيد المحاولات مايكفيش' : 'استنى شوية',
    message: message,
    outOfAttempts: error.status == 402,
  );
}

/// Whether [error] is the server saying today's free voice questions are
/// used (402 `no_voice_today`, `zad-core-intelligence/meter.ts`). An ad does
/// not reopen these, so it is told apart from a refusal that is
/// `outOfAttempts`.
bool isVoiceQuestionsDone(Object? error) {
  if (error is! FunctionException || error.status != 402) return false;
  final details = switch (error.details) {
    final Map<dynamic, dynamic> map => map,
    final String text => _decode(text),
    _ => null,
  };
  return details?['error'] == 'no_voice_today';
}

Map<dynamic, dynamic>? _decode(String text) {
  try {
    final decoded = jsonDecode(text);
    return decoded is Map ? decoded : null;
  } on FormatException {
    return null;
  }
}
