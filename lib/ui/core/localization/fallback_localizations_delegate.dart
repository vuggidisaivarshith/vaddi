import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:vaddi_pro/domain/models/locale_metadata.dart';

class AppLocaleOption {
  const AppLocaleOption({
    required this.locale,
    required this.displayName,
    this.isRtl = false,
  });

  final Locale locale;
  final String displayName;
  final bool isRtl;
}

/// English + all 22 languages of the Eighth Schedule of the Constitution of India.
final List<AppLocaleOption> kAppLocaleOptions = kSupportedLocaleMetadata
    .map(
      (m) => AppLocaleOption(
        locale: Locale(m.languageCode),
        displayName: m.displayName,
        isRtl: m.isRtl,
      ),
    )
    .toList(growable: false);

bool isRtlLocale(Locale locale) => isRtlLanguageCode(locale.languageCode);

/// Provides MaterialLocalizations fallback (English) for Eighth Schedule
/// locales not yet bundled in Flutter's GlobalMaterialLocalizations.
class FallbackMaterialLocalizationsDelegate
    extends LocalizationsDelegate<MaterialLocalizations> {
  const FallbackMaterialLocalizationsDelegate();

  @override
  bool isSupported(Locale locale) => true;

  @override
  Future<MaterialLocalizations> load(Locale locale) {
    if (GlobalMaterialLocalizations.delegate.isSupported(locale)) {
      return GlobalMaterialLocalizations.delegate.load(locale);
    }
    return GlobalMaterialLocalizations.delegate.load(const Locale('en'));
  }

  @override
  bool shouldReload(FallbackMaterialLocalizationsDelegate old) => false;
}

/// Provides CupertinoLocalizations fallback (English) for Eighth Schedule
/// locales not yet bundled in Flutter's GlobalCupertinoLocalizations.
class FallbackCupertinoLocalizationsDelegate
    extends LocalizationsDelegate<CupertinoLocalizations> {
  const FallbackCupertinoLocalizationsDelegate();

  @override
  bool isSupported(Locale locale) => true;

  @override
  Future<CupertinoLocalizations> load(Locale locale) {
    if (GlobalCupertinoLocalizations.delegate.isSupported(locale)) {
      return GlobalCupertinoLocalizations.delegate.load(locale);
    }
    return GlobalCupertinoLocalizations.delegate.load(const Locale('en'));
  }

  @override
  bool shouldReload(FallbackCupertinoLocalizationsDelegate old) => false;
}
