// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Maithili (`mai`).
class AppLocalizationsMai extends AppLocalizations {
  AppLocalizationsMai([String locale = 'mai']) : super(locale);

  @override
  String get appTitle => 'Vaddi Pro';

  @override
  String get navHome => 'होम';

  @override
  String get navCalculator => 'कैलकुलेटर';

  @override
  String get navLedger => 'खाता';

  @override
  String get navReports => 'रिपोर्ट';

  @override
  String get navProfile => 'सेटिंग्स';

  @override
  String get dashboardTitle => 'वित्तीय सारांश';

  @override
  String get totalMoneyLent => 'देल गेल पइसा';

  @override
  String get totalMoneyBorrowed => 'लेल गेल पइसा';

  @override
  String get interestReceivable => 'पएबाक सूद';

  @override
  String get interestPayable => 'देबाक सूद';

  @override
  String get quickActions => 'त्वरित काज';

  @override
  String get openCalculator => 'सूद कैलकुलेटर';

  @override
  String get recentActivity => 'हालक लेन-देन';

  @override
  String get noTransactionsYet => 'अखन धरि कोनो खाता नहि अछि।';

  @override
  String get calculatorTitle => 'सूद कैलकुलेटर';

  @override
  String get principalAmount => 'मूलधन (₹)';

  @override
  String get interestRate => 'सूद दर';

  @override
  String get rateUnit => 'दर इकाई';

  @override
  String get ratePer100Month => '₹100 प्रति माह (₹)';

  @override
  String get rateAnnualPercent => '% वार्षिक';

  @override
  String get rateMonthlyPercent => '% मासिक';

  @override
  String get interestType => 'सूदक प्रकार';

  @override
  String get typeVillageVaddi => 'गामक सूद';

  @override
  String get typeSimple => 'साधारण सूद';

  @override
  String get typeCompound => 'चक्रवृद्धि सूद';

  @override
  String get compoundingFrequency => 'चक्रवृद्धि अवधि';

  @override
  String get freqMonthly => 'मासिक';

  @override
  String get freqQuarterly => 'तिमाही';

  @override
  String get freqHalfYearly => 'छमाही';

  @override
  String get freqYearly => 'वार्षिक';

  @override
  String get startDate => 'शुरू तिथि';

  @override
  String get endDate => 'अंतिम तिथि';

  @override
  String get calculate => 'गणना करू';

  @override
  String get reset => 'रीसेट';

  @override
  String get resultSummary => 'गणना विवरण';

  @override
  String get durationLabel => 'अवधि';

  @override
  String get principalLabel => 'मूलधन';

  @override
  String get interestAmountLabel => 'सूद राशि';

  @override
  String get totalPayableLabel => 'कुल देय';

  @override
  String get effectiveRateLabel => 'प्रभावी दर';

  @override
  String get ledgerPlaceholderTitle => 'पइसा खाता';

  @override
  String get ledgerPlaceholderBody => 'ग्राहक विवरण।';

  @override
  String get reportsPlaceholderTitle => 'रिपोर्ट';

  @override
  String get reportsPlaceholderBody => 'PDF आ CSV रिपोर्ट।';

  @override
  String get profileTitle => 'सेटिंग्स';

  @override
  String get languageSetting => 'भाषा';

  @override
  String get themeSetting => 'थीम';

  @override
  String get themeSystem => 'सिस्टम';

  @override
  String get themeLight => 'लाइट';

  @override
  String get themeDark => 'डार्क';

  @override
  String get storageModeTitle => 'ऑफलाइन संग्रहण';

  @override
  String get storageModeSubtitle =>
      'सभ डेटा अहींक डिवाइस पर सुरक्षित रहैत अछि।';

  @override
  String get invalidInputError => 'कृपया सही मूलधन आ सूद दर लिखू।';

  @override
  String get invalidDateError =>
      'अंतिम तिथि शुरू तिथि सँ पहिने नहि भऽ सकैत अछि।';

  @override
  String get appPinLock => 'ऐप पिन लॉक';

  @override
  String get pinEnabledSubtitle => '४-अंकक पिन चालू अछि';

  @override
  String get pinDisabledSubtitle => '४-अंकक पिन सँ खाता सुरक्षित करू';

  @override
  String get setPin => 'पिन सेट करू';

  @override
  String get disablePin => 'बन्द करू';

  @override
  String get lockAppNow => 'अखन लॉक करू';

  @override
  String get exportBackupTitle => 'लोकल बैकअप निर्यात (JSON)';

  @override
  String get exportBackupSubtitle => 'संपूर्ण ऑफलाइन डेटा कॉपी वा शेयर करू';

  @override
  String get restoreBackupTitle => 'बैकअप सँ पुनर्स्थापित करू (JSON)';

  @override
  String get restoreBackupSubtitle => 'पहिने निर्यात कएल JSON पेस्ट करू';

  @override
  String get privacyNoticeTitle => 'गोपनीयता आ कानूनी सूचना';

  @override
  String get privacyNoticeSubtitle =>
      'Vaddi Pro एकटा ऑफलाइन व्यक्तिगत खाता आ कैलकुलेटर अछि।';

  @override
  String get saveCalculation => 'गणना सहेजू';

  @override
  String get savedCalculations => 'सहेजल गणना';

  @override
  String get exportPdfTitle => 'खाता विवरण (PDF)';

  @override
  String get exportPdfSubtitle => 'ग्राहक आ बकाया सारांश प्रिंट करू';

  @override
  String get exportCsvTitle => 'खाता निर्यात (CSV)';

  @override
  String get exportCsvSubtitle => 'CSV डेटा शेयर वा कॉपी करू';

  @override
  String get promissoryNoteTitle => 'वचन पत्र (नमुना PDF)';

  @override
  String get promissoryNoteSubtitle => 'प्रिंट करबा योग्य अनुबंध नमुना';

  @override
  String get portfolioBreakdown => 'पोर्टफोलियो विवरण';

  @override
  String get enterPinToUnlock => 'खोलबाक लेल पिन लिखू';

  @override
  String get unlock => 'खोलू';

  @override
  String get cancel => 'रद्द';

  @override
  String get save => 'सहेजू';

  @override
  String get close => 'बन्द';

  @override
  String get themePreset => 'थीम शैली';

  @override
  String get hideFinancialAmounts => 'राशि नुकाउ';

  @override
  String get clearAllLocalData => 'सभ लोकल डेटा हटाउ';

  @override
  String get clearAllLocalDataSubtitle => 'सभ ग्राहक, खाता आ भुगतान हटाउ';

  @override
  String get clearAllDialogTitle => 'सभ लोकल डेटा हटाबी?';

  @override
  String get clearAllDialogBody =>
      'एहि डिवाइस सँ सभ ग्राहक, खाता आ भुगतान स्थायी रूप सँ मिट जाएत।';

  @override
  String get deleteAll => 'सभ हटाउ';

  @override
  String get allLocalDataCleared => 'सभ लोकल डेटा हटा देल गेल।';

  @override
  String get restore => 'पुनर्स्थापित';

  @override
  String get backupCopiedShared => 'बैकअप JSON कॉपी आ शेयर कएल गेल।';

  @override
  String get invalidBackupJson => 'अमान्य बैकअप JSON प्रारूप।';

  @override
  String restoredCountMessage(int customers, int entries) {
    return '$customers ग्राहक आ $entries प्रविष्टि पुनर्स्थापित भेल।';
  }

  @override
  String get incorrectPin => 'गलत पिन';

  @override
  String get offlineStatus => 'ऑफलाइन';

  @override
  String get recentCustomers => 'हालक ग्राहक';

  @override
  String get upcomingReminders => 'आगाँक तिथि';

  @override
  String get givenLabel => 'देल गेल';

  @override
  String get takenLabel => 'लेल गेल';

  @override
  String get activeLabel => 'सक्रिय';

  @override
  String get settledLabel => 'निपटारा';

  @override
  String get overdueLabel => 'समय बीतल';

  @override
  String get dueSoonLabel => 'जल्दी';

  @override
  String get deleteLabel => 'हटाउ';

  @override
  String get shareLabel => 'शेयर';

  @override
  String get doneLabel => 'सम्पन्न';

  @override
  String get backLabel => 'पाछाँ';

  @override
  String get calculationSaved => 'गणना सहेजल गेल।';

  @override
  String get noSavedCalculations => 'अखन धरि कोनो सहेजल गणना नहि अछि।';

  @override
  String get calculationTitleHint => 'शीर्षक';

  @override
  String get entriesTab => 'प्रविष्टि';

  @override
  String get customersTab => 'ग्राहक';

  @override
  String get addEntry => 'प्रविष्टि जोड़ू';

  @override
  String get addCustomer => 'ग्राहक जोड़ू';

  @override
  String get searchHint => 'ग्राहक वा फोन खोजू...';

  @override
  String get newCustomerTitle => 'नव ग्राहक';

  @override
  String get editCustomerTitle => 'ग्राहक संपादन';

  @override
  String get fullNameRequired => 'पूरा नाम *';

  @override
  String get phoneNumberLabel => 'फोन नंबर';

  @override
  String get addressLabel => 'पता';

  @override
  String get notesOptionalLabel => 'नोट्स (वैकल्पिक)';

  @override
  String get newLedgerEntryTitle => 'नव खाता प्रविष्टि';

  @override
  String get customerLabel => 'ग्राहक';

  @override
  String get ledgerBookLabel => 'खाता बही';

  @override
  String get viewAndSettle => 'देखू आ निपटारा करू';

  @override
  String get deleteEntryTitle => 'प्रविष्टि हटाबी?';

  @override
  String get deleteEntryBody => 'ई प्रविष्टि आ एकर सभ भुगतान मिट जाएत।';

  @override
  String get deleteCustomerTitle => 'ग्राहक हटाबी?';

  @override
  String deleteCustomerBody(String name) {
    return 'की अहाँ $name केँ हटाबय चाहैत छी?';
  }

  @override
  String get cannotDeleteCustomerWithEntries =>
      'प्रविष्टि वला ग्राहक नहि हटाएल जा सकैत।';

  @override
  String get partialPayment => 'आंशिक भुगतान';

  @override
  String get fullSettle => 'पूर्ण निपटारा';

  @override
  String get recordPaymentTitle => 'भुगतान लिखू';

  @override
  String get reviewConfirmPaymentTitle => 'भुगतान जाँच आ पुष्टि करू';

  @override
  String get paymentAmountLabel => 'भुगतान राशि (₹)';

  @override
  String get paymentMethodLabel => 'तरीका';

  @override
  String get methodCash => 'नकद';

  @override
  String get methodUpi => 'UPI';

  @override
  String get methodBankTransfer => 'बैंक ट्रांसफर';

  @override
  String get allocationRuleLabel => 'बँटवारा नियम';

  @override
  String get ruleInterestFirst => 'पहिने सूद';

  @override
  String get rulePrincipalFirst => 'पहिने मूलधन';

  @override
  String get ruleProportional => 'आनुपातिक';

  @override
  String get confirmPayment => 'भुगतान पुष्टि करू';

  @override
  String get reviewLabel => 'जाँचू';

  @override
  String get paymentRecordedTitle => 'भुगतान लिखल गेल';

  @override
  String get shareReceipt => 'रसीद शेयर करू';

  @override
  String get noPaymentsYet => 'अखन धरि कोनो भुगतान नहि अछि।';

  @override
  String get deletePaymentTitle => 'भुगतान हटाबी?';

  @override
  String get csvCopiedShared => 'CSV कॉपी आ शेयर कएल गेल।';

  @override
  String get generatePdf => 'PDF बनाउ';

  @override
  String get lenderNameLabel => 'ऋणदाताक नाम';

  @override
  String get borrowerNameLabel => 'ऋणीक नाम';

  @override
  String get interestTermsLabel => 'सूद शर्त';

  @override
  String get repaymentTermsLabel => 'वापसी शर्त';
}
