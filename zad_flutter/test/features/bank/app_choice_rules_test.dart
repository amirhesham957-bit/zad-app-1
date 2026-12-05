// Item 60: what is read without a choice is the same on both sides, only the
// declared apps are suggested, and the listener takes no text it was not
// given leave to.

import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:zad/shared/bank/domain/app_choice.dart';
import 'package:zad/shared/bank/domain/tracked_financial_apps.dart';

const String _native =
    'packages/zad_bank_listener/android/src/main/kotlin/com/aistudio/zad/'
    'banklistener';

String _kotlin(String name) => File('$_native/$name').readAsStringSync();

void main() {
  test('the native list of banks is the Dart one', () {
    final source = _kotlin('ReadingChoice.kt');
    final start = source.indexOf('val FINANCIAL_APPS');
    final block = source.substring(start, source.indexOf('\n    )', start));
    final native = RegExp('"([^"]+)"')
        .allMatches(block)
        .map((m) => m.group(1)!)
        .toSet();
    expect(native, kTrackedFinancialApps);
  });

  test('the SMS app that carries the bank messages is always read', () {
    expect(
      _kotlin('ReadingChoice.kt'),
      contains('"com.google.android.apps.messaging"'),
    );
  });

  test('every suggested app is declared in <queries>, and nothing wider', () {
    final manifest = File('android/app/src/main/AndroidManifest.xml')
        .readAsStringSync();
    final declared = RegExp('<package android:name="([^"]+)"/>')
        .allMatches(manifest)
        .map((m) => m.group(1)!)
        .toSet();
    expect(declared, kSuggestedReadApps.toSet());
    expect(manifest, isNot(contains('QUERY_ALL_PACKAGES')));
  });

  test('the choice is checked before the text is taken', () {
    final service = _kotlin('ZadNotificationListenerService.kt');
    final gate = service.indexOf('ReadingChoice.allowed(');
    expect(gate, greaterThan(0));
    expect(gate, lessThan(service.indexOf('NotificationContent.extract(')));
    expect(
      service.indexOf('AbsherNotice.reduce('),
      lessThan(service.indexOf('store.insert(')),
    );
  });
}
