import 'dart:convert';
import 'dart:io';
import 'package:test/test.dart';
import 'package:vaddi_pro/domain/models/locale_metadata.dart';

void main() {
  group('Localization Audit (23 Locales)', () {
    const rtlCodes = {'ur', 'sd', 'ks'};

    test(
        'kSupportedLocaleMetadata registers English + all 22 Eighth Schedule locales',
        () {
      expect(kSupportedLocaleMetadata.length, 23);
      final codes =
          kSupportedLocaleMetadata.map((m) => m.languageCode).toSet();
      expect(codes.length, 23);
      for (final rtl in rtlCodes) {
        expect(isRtlLanguageCode(rtl), isTrue);
      }
      expect(isRtlLanguageCode('en'), isFalse);
      expect(isRtlLanguageCode('te'), isFalse);
      expect(isRtlLanguageCode('hi'), isFalse);
    });

    test('every ARB file has 100% key coverage and zero empty values', () {
      final enFile = File('lib/l10n/app_en.arb');
      final enMap =
          jsonDecode(enFile.readAsStringSync()) as Map<String, dynamic>;
      final expectedKeys =
          enMap.keys.where((k) => !k.startsWith('@')).toSet();

      for (final meta in kSupportedLocaleMetadata) {
        final code = meta.languageCode;
        final file = File('lib/l10n/app_$code.arb');
        expect(file.existsSync(), isTrue, reason: 'Missing app_$code.arb');

        final map = jsonDecode(file.readAsStringSync()) as Map<String, dynamic>;
        expect(map['@@locale'], code);

        final keys = map.keys.where((k) => !k.startsWith('@')).toSet();
        final missing = expectedKeys.difference(keys);
        expect(missing, isEmpty, reason: 'Missing keys in $code: $missing');

        for (final key in expectedKeys) {
          final val = map[key] as String?;
          expect(
            val != null && val.trim().isNotEmpty,
            isTrue,
            reason: 'Empty value for $key in $code',
          );
        }
      }
    });
  });
}
