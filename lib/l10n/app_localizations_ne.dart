// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Nepali (`ne`).
class AppLocalizationsNe extends AppLocalizations {
  AppLocalizationsNe([String locale = 'ne']) : super(locale);

  @override
  String get appTitle => 'Vaddi Pro';

  @override
  String get navHome => 'होम';

  @override
  String get navCalculator => 'क्याल्कुलेटर';

  @override
  String get navLedger => 'खाता';

  @override
  String get navReports => 'रिपोर्ट';

  @override
  String get navProfile => 'सेटिङ्स';

  @override
  String get dashboardTitle => 'वित्तीय सारांश';

  @override
  String get totalMoneyLent => 'दिइएको पैसा';

  @override
  String get totalMoneyBorrowed => 'लिइएको पैसा';

  @override
  String get interestReceivable => 'पाउनुपर्ने ब्याज';

  @override
  String get interestPayable => 'तिर्नुपर्ने ब्याज';

  @override
  String get quickActions => 'छिटो कार्य';

  @override
  String get openCalculator => 'ब्याज क्याल्कुलेटर';

  @override
  String get recentActivity => 'हालको कारोबार';

  @override
  String get noTransactionsYet => 'अहिलेसम्म कुनै खाता छैन।';

  @override
  String get calculatorTitle => 'ब्याज क्याल्कुलेटर';

  @override
  String get principalAmount => 'साँवा रकम (₹)';

  @override
  String get interestRate => 'ब्याज दर';

  @override
  String get rateUnit => 'दर एकाइ';

  @override
  String get ratePer100Month => '₹100 प्रति महिना (₹)';

  @override
  String get rateAnnualPercent => '% वार्षिक';

  @override
  String get rateMonthlyPercent => '% मासिक';

  @override
  String get interestType => 'ब्याज प्रकार';

  @override
  String get typeVillageVaddi => 'गाउँले ब्याज';

  @override
  String get typeSimple => 'साधारण ब्याज';

  @override
  String get typeCompound => 'चक्रवृद्धि ब्याज';

  @override
  String get compoundingFrequency => 'चक्रवृद्धि अवधि';

  @override
  String get freqMonthly => 'मासिक';

  @override
  String get freqQuarterly => 'त्रैमासिक';

  @override
  String get freqHalfYearly => 'अर्धवार्षिक';

  @override
  String get freqYearly => 'वार्षिक';

  @override
  String get startDate => 'सुरु मिति';

  @override
  String get endDate => 'अन्तिम मिति';

  @override
  String get calculate => 'गणना गर्नुहोस्';

  @override
  String get reset => 'रिसेट';

  @override
  String get resultSummary => 'गणना विवरण';

  @override
  String get durationLabel => 'अवधि';

  @override
  String get principalLabel => 'साँवा';

  @override
  String get interestAmountLabel => 'ब्याज रकम';

  @override
  String get totalPayableLabel => 'कुल तिर्नुपर्ने';

  @override
  String get effectiveRateLabel => 'ब्याज दर';

  @override
  String get ledgerPlaceholderTitle => 'पैसा खाता';

  @override
  String get ledgerPlaceholderBody => 'ग्राहक विवरण।';

  @override
  String get reportsPlaceholderTitle => 'रिपोर्ट';

  @override
  String get reportsPlaceholderBody => 'PDF र CSV रिपोर्ट।';

  @override
  String get profileTitle => 'सेटिङ्स';

  @override
  String get languageSetting => 'भाषा';

  @override
  String get themeSetting => 'थिम';

  @override
  String get themeSystem => 'सिस्टम';

  @override
  String get themeLight => 'लाइट';

  @override
  String get themeDark => 'डार्क';

  @override
  String get storageModeTitle => 'अफलाइन भण्डारण';

  @override
  String get storageModeSubtitle =>
      'सबै डाटा तपाईंको यन्त्रमा मात्र सुरक्षित रहन्छ।';

  @override
  String get invalidInputError => 'कृपया मान्य साँवा र ब्याज दर राख्नुहोस्।';

  @override
  String get invalidDateError => 'अन्तिम मिति सुरु मितिभन्दा पहिले हुन सक्दैन।';

  @override
  String get appPinLock => 'एप पिन लक';

  @override
  String get pinEnabledSubtitle => '४-अंकको पिन सक्रिय छ';

  @override
  String get pinDisabledSubtitle => '४-अंकको पिनले खाता सुरक्षित गर्नुहोस्';

  @override
  String get setPin => 'पिन राख्नुहोस्';

  @override
  String get disablePin => 'बन्द गर्नुहोस्';

  @override
  String get lockAppNow => 'अहिले लक गर्नुहोस्';

  @override
  String get exportBackupTitle => 'लोकल ब्याकअप निर्यात (JSON)';

  @override
  String get exportBackupSubtitle =>
      'पूर्ण अफलाइन डाटाबेस कपी वा सेयर गर्नुहोस्';

  @override
  String get restoreBackupTitle => 'ब्याकअपबाट पुनर्स्थापना (JSON)';

  @override
  String get restoreBackupSubtitle =>
      'पहिले निर्यात गरिएको JSON पेस्ट गर्नुहोस्';

  @override
  String get privacyNoticeTitle => 'गोपनीयता र कानुनी सूचना';

  @override
  String get privacyNoticeSubtitle =>
      'Vaddi Pro अफलाइन व्यक्तिगत खाता र क्याल्कुलेटर हो।';

  @override
  String get saveCalculation => 'गणना बचत';

  @override
  String get savedCalculations => 'बचत गरिएका गणना';

  @override
  String get exportPdfTitle => 'खाता विवरण (PDF)';

  @override
  String get exportPdfSubtitle => 'ग्राहक र बाँकी सारांश प्रिन्ट गर्नुहोस्';

  @override
  String get exportCsvTitle => 'खाता निर्यात (CSV)';

  @override
  String get exportCsvSubtitle => 'CSV डाटा सेयर वा कपी गर्नुहोस्';

  @override
  String get promissoryNoteTitle => 'तमसुक (नमुना PDF)';

  @override
  String get promissoryNoteSubtitle => 'प्रिन्ट योग्य सम्झौता नमुना';

  @override
  String get portfolioBreakdown => 'पोर्टफोलियो विवरण';

  @override
  String get enterPinToUnlock => 'अनलक गर्न पिन राख्नुहोस्';

  @override
  String get unlock => 'अनलक';

  @override
  String get cancel => 'रद्द';

  @override
  String get save => 'बचत';

  @override
  String get close => 'बन्द';

  @override
  String get themePreset => 'थिम शैली';

  @override
  String get hideFinancialAmounts => 'रकम लुकाउनुहोस्';

  @override
  String get clearAllLocalData => 'सबै लोकल डाटा मेटाउनुहोस्';

  @override
  String get clearAllLocalDataSubtitle =>
      'सबै ग्राहक, खाता र भुक्तानी मेटाउनुहोस्';

  @override
  String get clearAllDialogTitle => 'सबै लोकल डाटा मेटाउने?';

  @override
  String get clearAllDialogBody =>
      'यस यन्त्रबाट सबै ग्राहक, खाता र भुक्तानी स्थायी रूपमा मेटिनेछन्।';

  @override
  String get deleteAll => 'सबै मेटाउनुहोस्';

  @override
  String get allLocalDataCleared => 'सबै लोकल डाटा मेटाइयो।';

  @override
  String get restore => 'पुनर्स्थापना';

  @override
  String get backupCopiedShared => 'ब्याकअप JSON कपी र सेयर गरियो।';

  @override
  String get invalidBackupJson => 'अमान्य ब्याकअप JSON ढाँचा।';

  @override
  String restoredCountMessage(int customers, int entries) {
    return '$customers ग्राहक र $entries खाता पुनर्स्थापना गरियो।';
  }

  @override
  String get incorrectPin => 'गलत पिन';

  @override
  String get offlineStatus => 'अफलाइन';

  @override
  String get recentCustomers => 'हालका ग्राहक';

  @override
  String get upcomingReminders => 'आगामी म्याद';

  @override
  String get givenLabel => 'दिइएको';

  @override
  String get takenLabel => 'लिइएको';

  @override
  String get activeLabel => 'सक्रिय';

  @override
  String get settledLabel => 'चुक्ता';

  @override
  String get overdueLabel => 'म्याद नाघेको';

  @override
  String get dueSoonLabel => 'छिट्टै';

  @override
  String get deleteLabel => 'मेटाउनुहोस्';

  @override
  String get shareLabel => 'सेयर';

  @override
  String get doneLabel => 'सम्पन्न';

  @override
  String get backLabel => 'पछाडि';

  @override
  String get calculationSaved => 'गणना बचत गरियो।';

  @override
  String get noSavedCalculations => 'अहिलेसम्म कुनै बचत गणना छैन।';

  @override
  String get calculationTitleHint => 'शीर्षक';

  @override
  String get entriesTab => 'खाता';

  @override
  String get customersTab => 'ग्राहक';

  @override
  String get addEntry => 'खाता थप्नुहोस्';

  @override
  String get addCustomer => 'ग्राहक थप्नुहोस्';

  @override
  String get searchHint => 'ग्राहक वा फोन खोज्नुहोस्...';

  @override
  String get newCustomerTitle => 'नयाँ ग्राहक';

  @override
  String get editCustomerTitle => 'ग्राहक सम्पादन';

  @override
  String get fullNameRequired => 'पूरा नाम *';

  @override
  String get phoneNumberLabel => 'फोन नम्बर';

  @override
  String get addressLabel => 'ठेगाना';

  @override
  String get notesOptionalLabel => 'टिप्पणी (ऐच्छिक)';

  @override
  String get newLedgerEntryTitle => 'नयाँ खाता';

  @override
  String get customerLabel => 'ग्राहक';

  @override
  String get ledgerBookLabel => 'खाता किताब';

  @override
  String get viewAndSettle => 'हेर्नुहोस् र चुक्ता';

  @override
  String get deleteEntryTitle => 'खाता मेटाउने?';

  @override
  String get deleteEntryBody => 'यो खाता र यसका सबै भुक्तानी मेटिनेछन्।';

  @override
  String get deleteCustomerTitle => 'ग्राहक मेटाउने?';

  @override
  String deleteCustomerBody(String name) {
    return 'के तपाईं $name लाई मेटाउन निश्चित हुनुहुन्छ?';
  }

  @override
  String get cannotDeleteCustomerWithEntries =>
      'खाता भएका ग्राहक मेटाउन सकिँदैन।';

  @override
  String get partialPayment => 'आंशिक भुक्तानी';

  @override
  String get fullSettle => 'पूर्ण चुक्ता';

  @override
  String get recordPaymentTitle => 'भुक्तानी राख्नुहोस्';

  @override
  String get reviewConfirmPaymentTitle => 'भुक्तानी जाँच र पुष्टि गर्नुहोस्';

  @override
  String get paymentAmountLabel => 'भुक्तानी रकम (₹)';

  @override
  String get paymentMethodLabel => 'माध्यम';

  @override
  String get methodCash => 'नगद';

  @override
  String get methodUpi => 'यूपीआई (UPI)';

  @override
  String get methodBankTransfer => 'बैंक ट्रान्सफर';

  @override
  String get allocationRuleLabel => 'बाँडफाँड नियम';

  @override
  String get ruleInterestFirst => 'पहिले ब्याज';

  @override
  String get rulePrincipalFirst => 'पहिले साँवा';

  @override
  String get ruleProportional => 'समानुपातिक';

  @override
  String get confirmPayment => 'भुक्तानी पुष्टि गर्नुहोस्';

  @override
  String get reviewLabel => 'जाँच';

  @override
  String get paymentRecordedTitle => 'भुक्तानी दर्ता भयो';

  @override
  String get shareReceipt => 'रसिद सेयर गर्नुहोस्';

  @override
  String get noPaymentsYet => 'अहिलेसम्म कुनै भुक्तानी छैन।';

  @override
  String get deletePaymentTitle => 'भुक्तानी मेटाउने?';

  @override
  String get csvCopiedShared => 'CSV कपी र सेयर गरियो।';

  @override
  String get generatePdf => 'PDF बनाउनुहोस्';

  @override
  String get lenderNameLabel => 'ऋणदाताको नाम';

  @override
  String get borrowerNameLabel => 'ऋणीको नाम';

  @override
  String get interestTermsLabel => 'ब्याज सर्त';

  @override
  String get repaymentTermsLabel => 'फिर्ता सर्त';
}
