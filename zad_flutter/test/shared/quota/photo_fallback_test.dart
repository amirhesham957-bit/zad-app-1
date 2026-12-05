// The photo cap and the reader being down: their own words, and the voice
// button; any other 503 stays an ordinary failure.

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:zad/core/design/zad_theme.dart';
import 'package:zad/core/l10n/l10n.dart';
import 'package:zad/shared/navigation/zad_screens.dart';
import 'package:zad/shared/quota/domain/server_refusal.dart';
import 'package:zad/shared/quota/presentation/photo_fallback.dart';

FunctionException _error(int status, String code) => FunctionException(
  status: status,
  details: <String, dynamic>{'error': code, 'message': 'x'},
);

void main() {
  test('the two photo refusals are told apart from other failures', () {
    final cap = serverRefusal(_error(429, 'free_photo_cap'));
    final down = serverRefusal(_error(503, 'vision_unavailable'));
    expect(cap?.code, kFreePhotoCap);
    expect(offersPhotoFallback(cap), isTrue);
    expect(down?.code, kVisionUnavailable);
    expect(offersPhotoFallback(down), isTrue);
    expect(cap?.outOfAttempts, isFalse);
    expect(serverRefusal(_error(503, 'entitlement_unavailable')), isNull);
    expect(
      offersPhotoFallback(serverRefusal(_error(429, 'too_fast'))),
      isFalse,
    );
  });

  testWidgets('the voice button opens the voice sheet', (tester) async {
    var opened = 0;
    var typed = 0;
    ZadScreens.showVoiceSheet = (_) async => opened++;
    await tester.pumpWidget(
      MaterialApp(
        theme: ZadTheme.light(),
        locale: const Locale('ar'),
        supportedLocales: ZadL10n.supportedLocales,
        localizationsDelegates: ZadL10n.localizationsDelegates,
        home: Scaffold(body: PhotoFallbackActions(onType: () => typed++)),
      ),
    );
    await tester.tap(find.text('سجّلها بالصوت'));
    await tester.tap(find.text('اكتبها بإيدك'));
    expect((opened, typed), (1, 1));
  });
}
