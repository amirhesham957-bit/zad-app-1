/// What a barcode on a box or a QR on an invoice says, read on the phone
/// before any picture is sent to a model.
library;

import 'dart:convert';

/// A Saudi e-invoice's QR (ZATCA phase 1): base64 of tag-length-value fields.
typedef ZatcaInvoice = ({String seller, double total, DateTime? issuedAt});

/// [raw] as a ZATCA invoice, or null when it is anything else.
ZatcaInvoice? parseZatcaQr(String raw) {
  final List<int> bytes;
  try {
    bytes = base64.decode(base64.normalize(raw.trim()));
  } on FormatException {
    return null;
  }
  final fields = <int, String>{};
  var i = 0;
  while (i + 2 <= bytes.length) {
    final tag = bytes[i];
    final length = bytes[i + 1];
    final end = i + 2 + length;
    if (end > bytes.length) return null;
    if (tag >= 1 && tag <= 5) {
      fields[tag] = utf8.decode(
        bytes.sublist(i + 2, end),
        allowMalformed: true,
      );
    }
    i = end;
  }
  final seller = fields[1]?.trim() ?? '';
  // Seller, VAT number, time, total and VAT: all five, or it is not one.
  if (fields.length < 5 || seller.isEmpty) return null;
  final total = double.tryParse(fields[4]!.trim());
  if (total == null || total <= 0 || !total.isFinite) return null;
  return (
    seller: seller,
    total: total,
    issuedAt: DateTime.tryParse(fields[3]!.trim()),
  );
}

/// A product code and, from a medicine's GS1 code, its expiry date.
typedef ProductCode = ({String code, DateTime? expiry});

final RegExp _retail = RegExp(r'^(\d{8}|\d{12,13})$');
const String _separator = '\u001d';

/// [raw] as a product's code: EAN/UPC digits, or the GTIN (and expiry) out of
/// a GS1 code such as the DataMatrix on a Saudi medicine box. Null for a link,
/// a ticket, or any other code.
ProductCode? parseProductCode(String raw) {
  var s = raw.trim();
  if (s.startsWith(']d2') || s.startsWith(']C1')) s = s.substring(3);
  if (s.startsWith(_separator)) s = s.substring(1);
  if (_retail.hasMatch(s)) return (code: s.padLeft(13, '0'), expiry: null);

  String? gtin;
  DateTime? expiry;
  var i = 0;
  while (i + 2 <= s.length) {
    final ai = s.substring(i, i + 2);
    i += 2;
    if (ai == '01' && i + 14 <= s.length) {
      gtin = s.substring(i, i + 14);
      i += 14;
    } else if (ai == '17' && i + 6 <= s.length) {
      expiry = _gs1Date(s.substring(i, i + 6));
      i += 6;
    } else if (ai == '10' || ai == '21') {
      // Batch and serial run to the separator.
      final next = s.indexOf(_separator, i);
      i = next < 0 ? s.length : next;
    } else {
      break;
    }
    if (i < s.length && s[i] == _separator) i++;
  }
  if (gtin == null || !RegExp(r'^\d{14}$').hasMatch(gtin)) return null;
  // A GTIN-14 with a leading zero is the box's own EAN-13.
  return (
    code: gtin.startsWith('0') ? gtin.substring(1) : gtin,
    expiry: expiry,
  );
}

/// YYMMDD; day 00 means the end of that month.
DateTime? _gs1Date(String s) {
  final n = int.tryParse(s);
  if (n == null) return null;
  final year = 2000 + n ~/ 10000;
  final month = (n ~/ 100) % 100;
  final day = n % 100;
  if (month < 1 || month > 12 || day > 31) return null;
  return day == 0 ? DateTime(year, month + 1, 0) : DateTime(year, month, day);
}
