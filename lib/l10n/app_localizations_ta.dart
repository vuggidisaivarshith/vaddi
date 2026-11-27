// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Tamil (`ta`).
class AppLocalizationsTa extends AppLocalizations {
  AppLocalizationsTa([String locale = 'ta']) : super(locale);

  @override
  String get appTitle => 'வட்டி புரோ';

  @override
  String get navHome => 'முகப்பு';

  @override
  String get navCalculator => 'கணிப்பான்';

  @override
  String get navLedger => 'கணக்கு';

  @override
  String get navReports => 'அறிக்கை';

  @override
  String get navProfile => 'அமைப்பு';

  @override
  String get dashboardTitle => 'நிதி சுருக்கம்';

  @override
  String get totalMoneyLent => 'கொடுத்த பணம்';

  @override
  String get totalMoneyBorrowed => 'வாங்கிய பணம்';

  @override
  String get interestReceivable => 'வரவேண்டிய வட்டி';

  @override
  String get interestPayable => 'செலுத்தவேண்டிய வட்டி';

  @override
  String get quickActions => 'விரைவு செயல்கள்';

  @override
  String get openCalculator => 'வட்டி கணிப்பான்';

  @override
  String get recentActivity => 'சமீபத்திய பதிவுகள்';

  @override
  String get noTransactionsYet => 'கணக்கு பதிவுகள் இல்லை.';

  @override
  String get calculatorTitle => 'வட்டி கணிப்பான்';

  @override
  String get principalAmount => 'அசல் தொகை (₹)';

  @override
  String get interestRate => 'வட்டி விகிதம்';

  @override
  String get rateUnit => 'விகித அலகு';

  @override
  String get ratePer100Month => '₹100க்கு மாதம் (₹)';

  @override
  String get rateAnnualPercent => '% ஆண்டுக்கு';

  @override
  String get rateMonthlyPercent => '% மாதத்திற்கு';

  @override
  String get interestType => 'வட்டி வகை';

  @override
  String get typeVillageVaddi => 'கிராம வட்டி';

  @override
  String get typeSimple => 'எளிய வட்டி';

  @override
  String get typeCompound => 'கூட்டு வட்டி';

  @override
  String get compoundingFrequency => 'கூட்டு காலம்';

  @override
  String get freqMonthly => 'மாதாந்திரம்';

  @override
  String get freqQuarterly => 'காலாண்டு';

  @override
  String get freqHalfYearly => 'அரையாண்டு';

  @override
  String get freqYearly => 'ஆண்டு';

  @override
  String get startDate => 'தொடக்க தேதி';

  @override
  String get endDate => 'முடிவு தேதி';

  @override
  String get calculate => 'கணக்கிடு';

  @override
  String get reset => 'மீட்டமை';

  @override
  String get resultSummary => 'கணக்கு விவரம்';

  @override
  String get durationLabel => 'காலம்';

  @override
  String get principalLabel => 'அசல்';

  @override
  String get interestAmountLabel => 'வட்டி தொகை';

  @override
  String get totalPayableLabel => 'மொத்த தொகை';

  @override
  String get effectiveRateLabel => 'வட்டி விகிதம்';

  @override
  String get ledgerPlaceholderTitle => 'பணக் கணக்கு';

  @override
  String get ledgerPlaceholderBody => 'வாடிக்கையாளர் கணக்குகள்.';

  @override
  String get reportsPlaceholderTitle => 'அறிக்கைகள்';

  @override
  String get reportsPlaceholderBody => 'PDF மற்றும் CSV அறிக்கைகள்.';

  @override
  String get profileTitle => 'அமைப்புகள்';

  @override
  String get languageSetting => 'மொழி';

  @override
  String get themeSetting => 'தோற்றம்';

  @override
  String get themeSystem => 'கணினி இயல்பு';

  @override
  String get themeLight => 'வெளிச்சம்';

  @override
  String get themeDark => 'இருள்';

  @override
  String get storageModeTitle => 'ஆஃப்லைன் சேமிப்பு';

  @override
  String get storageModeSubtitle =>
      'அனைத்து தரவும் உங்கள் சாதனத்தில் மட்டுமே சேமிக்கப்படும்.';

  @override
  String get invalidInputError =>
      'சரியான அசல் மற்றும் வட்டி விகிதத்தை உள்ளிடவும்.';

  @override
  String get invalidDateError =>
      'முடிவு தேதி தொடக்க தேதிக்கு முன் இருக்கக்கூடாது.';

  @override
  String get appPinLock => 'ஆப் பின் பூட்டு';

  @override
  String get pinEnabledSubtitle => '4-இலக்க பின் இயக்கப்பட்டுள்ளது';

  @override
  String get pinDisabledSubtitle =>
      'உங்கள் நிதிக் கணக்கை 4-இலக்க பின் மூலம் பாதுகாக்கவும்';

  @override
  String get setPin => 'பின் அமை';

  @override
  String get disablePin => 'முடக்கு';

  @override
  String get lockAppNow => 'இப்போது பூட்டு';

  @override
  String get exportBackupTitle => 'உள்ளூர் காப்புப்பிரதி ஏற்றுமதி (JSON)';

  @override
  String get exportBackupSubtitle =>
      'முழு ஆஃப்லைன் தரவுத்தளத்தையும் நகலெடுக்கவும் அல்லது பகிரவும்';

  @override
  String get restoreBackupTitle => 'காப்புப்பிரதியிலிருந்து மீட்டமை (JSON)';

  @override
  String get restoreBackupSubtitle =>
      'முன்பு ஏற்றுமதி செய்த வட்டி புரோ JSON காப்புப்பிரதியை ஒட்டவும்';

  @override
  String get privacyNoticeTitle => 'தனியுரிமை & சட்ட அறிவிப்பு';

  @override
  String get privacyNoticeSubtitle =>
      'வட்டி புரோ ஒரு ஆஃப்லைன் தனிப்பட்ட கணக்கு & கணிப்பான் கருவி. உங்கள் தரவு சாதனத்தை விட்டு வெளியேறாது.';

  @override
  String get saveCalculation => 'கணக்கை சேமி';

  @override
  String get savedCalculations => 'சேமித்த கணக்குகள்';

  @override
  String get exportPdfTitle => 'கணக்கு அறிக்கை ஏற்றுமதி (PDF)';

  @override
  String get exportPdfSubtitle =>
      'முழு வாடிக்கையாளர் & நிலுவை சுருக்கத்தை அச்சிடவும்';

  @override
  String get exportCsvTitle => 'கணக்கு ஏற்றுமதி (CSV)';

  @override
  String get exportCsvSubtitle =>
      'விரிதாள் CSV தரவைப் பகிரவும் அல்லது நகலெடுக்கவும்';

  @override
  String get promissoryNoteTitle => 'உறுதிமொழி பத்திரம் (மாதிரி PDF)';

  @override
  String get promissoryNoteSubtitle =>
      'அச்சிடக்கூடிய ஒப்பந்த மாதிரி (சட்டப்பூர்வமானதல்ல)';

  @override
  String get portfolioBreakdown => 'போர்ட்ஃபோலியோ விவரம்';

  @override
  String get enterPinToUnlock => 'திறக்க பின் உள்ளிடவும்';

  @override
  String get unlock => 'திற';

  @override
  String get cancel => 'ரத்து';

  @override
  String get save => 'சேமி';

  @override
  String get close => 'மூடு';
}
