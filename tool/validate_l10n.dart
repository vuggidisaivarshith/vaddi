import 'dart:convert';
import 'dart:io';

/// Automated localization validator for all 23 Vaddi Pro ARB files.
///
/// Run with: `dart run tool/validate_l10n.dart`
void main() {
  final l10nDir = Directory('lib/l10n');
  if (!l10nDir.existsSync()) {
    stderr.writeln('Error: lib/l10n directory not found.');
    exit(1);
  }

  final enFile = File('lib/l10n/app_en.arb');
  final enMap = jsonDecode(enFile.readAsStringSync()) as Map<String, dynamic>;
  final expectedKeys = enMap.keys
      .where((k) => !k.startsWith('@'))
      .toList()
    ..sort();

  const rtlCodes = {'ur', 'sd', 'ks'};
  const reviewedCodes = {'en', 'te', 'hi', 'ta', 'kn', 'ml', 'mr', 'gu', 'bn'};

  final arbFiles = l10nDir
      .listSync()
      .whereType<File>()
      .where((f) => f.path.endsWith('.arb'))
      .toList()
    ..sort((a, b) => a.path.compareTo(b.path));

  stdout.writeln(
    'Locale | Expected | Available | Missing | Empty | EnFallback | Dir | Review Status',
  );
  stdout.writeln(
    '-------|----------|-----------|---------|-------|------------|-----|--------------',
  );

  var hasFailure = false;

  for (final file in arbFiles) {
    final map = jsonDecode(file.readAsStringSync()) as Map<String, dynamic>;
    final locale = (map['@@locale'] as String?) ??
        file.uri.pathSegments.last
            .replaceFirst('app_', '')
            .replaceFirst('.arb', '');

    final keys = map.keys.where((k) => !k.startsWith('@')).toSet();
    final missing = expectedKeys.where((k) => !keys.contains(k)).toList();
    final empty = keys
        .where((k) => (map[k] as String?)?.trim().isEmpty ?? true)
        .toList();
    final enFallback = locale == 'en'
        ? <String>[]
        : expectedKeys
            .where((k) => k != 'appTitle' && map[k] == enMap[k])
            .toList();

    if (missing.isNotEmpty || empty.isNotEmpty) {
      hasFailure = true;
    }

    final dir = rtlCodes.contains(locale) ? 'RTL' : 'LTR';
    final status = locale == 'en'
        ? 'Source'
        : reviewedCodes.contains(locale)
            ? 'Core Translated'
            : 'Needs Native Review';

    stdout.writeln(
      '${locale.padRight(6)} | '
      '${expectedKeys.length.toString().padLeft(8)} | '
      '${keys.length.toString().padLeft(9)} | '
      '${missing.length.toString().padLeft(7)} | '
      '${empty.length.toString().padLeft(5)} | '
      '${enFallback.length.toString().padLeft(10)} | '
      '${dir.padRight(3)} | '
      '$status',
    );
  }

  if (hasFailure) {
    stderr.writeln('\nValidation FAILED: missing or empty keys detected.');
    exit(1);
  }
  stdout.writeln('\nAll ${arbFiles.length} ARB files have 100% key coverage.');
}
