/// Pure-Dart metadata for English + all 22 Eighth Schedule Indian languages.
class LocaleMetadata {
  const LocaleMetadata({
    required this.languageCode,
    required this.displayName,
    this.isRtl = false,
  });

  final String languageCode;
  final String displayName;
  final bool isRtl;
}

const List<LocaleMetadata> kSupportedLocaleMetadata = [
  LocaleMetadata(languageCode: 'en', displayName: 'English'),
  LocaleMetadata(languageCode: 'as', displayName: 'অসমীয়া (Assamese)'),
  LocaleMetadata(languageCode: 'bn', displayName: 'বাংলা (Bengali)'),
  LocaleMetadata(languageCode: 'brx', displayName: 'बर’ (Bodo)'),
  LocaleMetadata(languageCode: 'doi', displayName: 'डोगरी (Dogri)'),
  LocaleMetadata(languageCode: 'gu', displayName: 'ગુજરાતી (Gujarati)'),
  LocaleMetadata(languageCode: 'hi', displayName: 'हिन्दी (Hindi)'),
  LocaleMetadata(languageCode: 'kn', displayName: 'ಕನ್ನಡ (Kannada)'),
  LocaleMetadata(
    languageCode: 'ks',
    displayName: 'کٲشُر (Kashmiri)',
    isRtl: true,
  ),
  LocaleMetadata(languageCode: 'kok', displayName: 'कोंकणी (Konkani)'),
  LocaleMetadata(languageCode: 'mai', displayName: 'मैथिली (Maithili)'),
  LocaleMetadata(languageCode: 'ml', displayName: 'മലയാളം (Malayalam)'),
  LocaleMetadata(languageCode: 'mni', displayName: 'মৈতৈলোন্ (Manipuri)'),
  LocaleMetadata(languageCode: 'mr', displayName: 'मराठी (Marathi)'),
  LocaleMetadata(languageCode: 'ne', displayName: 'नेपाली (Nepali)'),
  LocaleMetadata(languageCode: 'or', displayName: 'ଓଡ଼ିଆ (Odia)'),
  LocaleMetadata(languageCode: 'pa', displayName: 'ਪੰਜਾਬੀ (Punjabi)'),
  LocaleMetadata(languageCode: 'sa', displayName: 'संस्कृतम् (Sanskrit)'),
  LocaleMetadata(languageCode: 'sat', displayName: 'ᱥᱟᱱᱛᱟᱲᱤ (Santali)'),
  LocaleMetadata(
    languageCode: 'sd',
    displayName: 'سنڌي (Sindhi)',
    isRtl: true,
  ),
  LocaleMetadata(languageCode: 'ta', displayName: 'தமிழ் (Tamil)'),
  LocaleMetadata(languageCode: 'te', displayName: 'తెలుగు (Telugu)'),
  LocaleMetadata(
    languageCode: 'ur',
    displayName: 'اردو (Urdu)',
    isRtl: true,
  ),
];

bool isRtlLanguageCode(String languageCode) {
  return kSupportedLocaleMetadata.any(
    (m) => m.languageCode == languageCode && m.isRtl,
  );
}
