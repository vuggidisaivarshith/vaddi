import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';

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
const List<AppLocaleOption> kAppLocaleOptions = [
  AppLocaleOption(locale: Locale('en'), displayName: 'English'),
  AppLocaleOption(locale: Locale('as'), displayName: 'অসমীয়া (Assamese)'),
  AppLocaleOption(locale: Locale('bn'), displayName: 'বাংলা (Bengali)'),
  AppLocaleOption(locale: Locale('brx'), displayName: 'बर’ (Bodo)'),
  AppLocaleOption(locale: Locale('doi'), displayName: 'डोगरी (Dogri)'),
  AppLocaleOption(locale: Locale('gu'), displayName: 'ગુજરાતી (Gujarati)'),
  AppLocaleOption(locale: Locale('hi'), displayName: 'हिन्दी (Hindi)'),
  AppLocaleOption(locale: Locale('kn'), displayName: 'ಕನ್ನಡ (Kannada)'),
  AppLocaleOption(
    locale: Locale('ks'),
    displayName: 'کٲشُر (Kashmiri)',
    isRtl: true,
  ),
  AppLocaleOption(locale: Locale('kok'), displayName: 'कोंकणी (Konkani)'),
  AppLocaleOption(locale: Locale('mai'), displayName: 'मैथिली (Maithili)'),
  AppLocaleOption(locale: Locale('ml'), displayName: 'മലയാളം (Malayalam)'),
  AppLocaleOption(locale: Locale('mni'), displayName: 'মৈতৈলোন্ (Manipuri)'),
  AppLocaleOption(locale: Locale('mr'), displayName: 'मराठी (Marathi)'),
  AppLocaleOption(locale: Locale('ne'), displayName: 'नेपाली (Nepali)'),
  AppLocaleOption(locale: Locale('or'), displayName: 'ଓଡ଼ିଆ (Odia)'),
  AppLocaleOption(locale: Locale('pa'), displayName: 'ਪੰਜਾਬੀ (Punjabi)'),
  AppLocaleOption(locale: Locale('sa'), displayName: 'संस्कृतम् (Sanskrit)'),
  AppLocaleOption(locale: Locale('sat'), displayName: 'ᱥᱟᱱᱛᱟᱲᱤ (Santali)'),
  AppLocaleOption(
    locale: Locale('sd'),
    displayName: 'سنڌي (Sindhi)',
    isRtl: true,
  ),
  AppLocaleOption(locale: Locale('ta'), displayName: 'தமிழ் (Tamil)'),
  AppLocaleOption(locale: Locale('te'), displayName: 'తెలుగు (Telugu)'),
  AppLocaleOption(
    locale: Locale('ur'),
    displayName: 'اردو (Urdu)',
    isRtl: true,
  ),
];

bool isRtlLocale(Locale locale) {
  return kAppLocaleOptions.any(
    (opt) => opt.locale.languageCode == locale.languageCode && opt.isRtl,
  );
}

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
