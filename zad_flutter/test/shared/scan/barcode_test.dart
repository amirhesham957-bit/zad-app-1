// Codes read on the phone: a ZATCA invoice QR, a retail barcode, a medicine's
// GS1 code; and a code the phone knows never reaches the model.

import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:zad/shared/scan/domain/barcode.dart';

String _tlv(Map<int, String> fields) => base64.encode(<int>[
  for (final e in fields.entries) ...<int>[
    e.key,
    utf8.encode(e.value).length,
    ...utf8.encode(e.value),
  ],
]);

void main() {
  test('a ZATCA QR: seller, total and time', () {
    final invoice = parseZatcaQr(
      _tlv(<int, String>{
        1: 'أسواق النخيل',
        2: '310000000000003',
        3: '2026-12-05T14:30:00Z',
        4: '115.00',
        5: '15.00',
      }),
    )!;
    expect(invoice.seller, 'أسواق النخيل');
    expect(invoice.total, 115);
    expect(invoice.issuedAt, DateTime.utc(2026, 12, 5, 14, 30));
  });

  test('a link, a short or a broken payload is not an invoice', () {
    expect(parseZatcaQr('https://example.com/r/1'), isNull);
    expect(parseZatcaQr(_tlv(<int, String>{1: 'x', 4: '10'})), isNull);
    expect(parseZatcaQr(base64.encode(<int>[1, 200, 5])), isNull);
  });

  test('retail barcodes become one 13-digit form', () {
    expect(parseProductCode('6281007012345')!.code, '6281007012345');
    expect(parseProductCode('012345678905')!.code, '0012345678905');
    expect(parseProductCode('https://x.y'), isNull);
    expect(parseProductCode('12345'), isNull);
  });

  test("a medicine's GS1 code: the box's EAN and its expiry", () {
    final p = parseProductCode(
      ']d20106285096000842'
      '21ABC123\u001d'
      '17270100'
      '10LOT9',
    )!;
    expect(p.code, '6285096000842');
    expect(p.expiry, DateTime(2027, 1, 31));
  });
}
