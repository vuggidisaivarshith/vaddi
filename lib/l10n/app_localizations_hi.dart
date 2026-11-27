// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Hindi (`hi`).
class AppLocalizationsHi extends AppLocalizations {
  AppLocalizationsHi([String locale = 'hi']) : super(locale);

  @override
  String get appTitle => 'वड्डी प्रो';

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
  String get totalMoneyLent => 'दिया गया पैसा';

  @override
  String get totalMoneyBorrowed => 'लिया गया पैसा';

  @override
  String get interestReceivable => 'प्राप्त होने वाला ब्याज';

  @override
  String get interestPayable => 'देय ब्याज';

  @override
  String get quickActions => 'त्वरित कार्य';

  @override
  String get openCalculator => 'ब्याज कैलकुलेटर';

  @override
  String get recentActivity => 'हाल की गतिविधि';

  @override
  String get noTransactionsYet => 'अभी तक कोई खाता प्रविष्टि नहीं है।';

  @override
  String get calculatorTitle => 'ब्याज कैलकुलेटर';

  @override
  String get principalAmount => 'मूलधन राशि (₹)';

  @override
  String get interestRate => 'ब्याज दर';

  @override
  String get rateUnit => 'दर इकाई';

  @override
  String get ratePer100Month => '₹100 प्रति माह (₹)';

  @override
  String get rateAnnualPercent => '% प्रति वर्ष';

  @override
  String get rateMonthlyPercent => '% प्रति माह';

  @override
  String get interestType => 'ब्याज का प्रकार';

  @override
  String get typeVillageVaddi => 'ग्रामीण वड्डी';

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
  String get freqHalfYearly => 'अर्ध-वार्षिक';

  @override
  String get freqYearly => 'वार्षिक';

  @override
  String get startDate => 'प्रारंभ तिथि';

  @override
  String get endDate => 'अंतिम तिथि';

  @override
  String get calculate => 'गणना करें';

  @override
  String get reset => 'रीसेट';

  @override
  String get resultSummary => 'गणना विवरण';

  @override
  String get durationLabel => 'अवधि';

  @override
  String get principalLabel => 'मूलधन';

  @override
  String get interestAmountLabel => 'ब्याज राशि';

  @override
  String get totalPayableLabel => 'कुल देय राशि';

  @override
  String get effectiveRateLabel => 'प्रभावी दर';

  @override
  String get ledgerPlaceholderTitle => 'पैसा खाता';

  @override
  String get ledgerPlaceholderBody =>
      'ग्राहक विवरण और ऑफ़लाइन डेटाबेस चरण 3 में जोड़ा जाएगा।';

  @override
  String get reportsPlaceholderTitle => 'रिपोर्ट और विवरण';

  @override
  String get reportsPlaceholderBody =>
      'चार्ट, PDF और वचन पत्र चरण 5 में जोड़े जाएंगे।';

  @override
  String get profileTitle => 'सेटिंग्स';

  @override
  String get languageSetting => 'भाषा';

  @override
  String get themeSetting => 'थीम';

  @override
  String get themeSystem => 'सिस्टम डिफ़ॉल्ट';

  @override
  String get themeLight => 'लाइट';

  @override
  String get themeDark => 'डार्क';

  @override
  String get storageModeTitle => 'ऑफ़लाइन स्टोरेज';

  @override
  String get storageModeSubtitle =>
      'सभी डेटा केवल आपके डिवाइस पर सुरक्षित रूप से संग्रहीत है।';

  @override
  String get invalidInputError => 'कृपया मान्य मूलधन और ब्याज दर दर्ज करें।';

  @override
  String get invalidDateError =>
      'अंतिम तिथि प्रारंभ तिथि से पहले नहीं हो सकती।';

  @override
  String get appPinLock => 'ऐप पिन लॉक';

  @override
  String get pinEnabledSubtitle => '4-अंकीय पिन सक्षम है';

  @override
  String get pinDisabledSubtitle =>
      'अपने वित्तीय खाते को 4-अंकीय पिन से सुरक्षित करें';

  @override
  String get setPin => 'पिन सेट करें';

  @override
  String get disablePin => 'बंद करें';

  @override
  String get lockAppNow => 'अभी लॉक करें';

  @override
  String get exportBackupTitle => 'लोकल बैकअप निर्यात करें (JSON)';

  @override
  String get exportBackupSubtitle =>
      'अपना पूरा ऑफ़लाइन डेटाबेस कॉपी या शेयर करें';

  @override
  String get restoreBackupTitle => 'बैकअप से पुनर्स्थापित करें (JSON)';

  @override
  String get restoreBackupSubtitle =>
      'पहले से निर्यात किया गया वड्डी प्रो JSON बैकअप पेस्ट करें';

  @override
  String get privacyNoticeTitle => 'गोपनीयता और कानूनी सूचना';

  @override
  String get privacyNoticeSubtitle =>
      'वड्डी प्रो एक ऑफ़लाइन व्यक्तिगत रिकॉर्ड और कैलकुलेटर टूल है। कोई भी डेटा आपके डिवाइस से बाहर नहीं जाता।';

  @override
  String get saveCalculation => 'गणना सहेजें';

  @override
  String get savedCalculations => 'सहेजी गई गणनाएँ';

  @override
  String get exportPdfTitle => 'खाता विवरण निर्यात करें (PDF)';

  @override
  String get exportPdfSubtitle => 'पूर्ण ग्राहक और शेष सारांश प्रिंट या सहेजें';

  @override
  String get exportCsvTitle => 'खाता निर्यात करें (CSV)';

  @override
  String get exportCsvSubtitle =>
      'स्प्रेडशीट के लिए CSV डेटा शेयर या कॉपी करें';

  @override
  String get promissoryNoteTitle => 'वचन पत्र (टेम्पलेट PDF)';

  @override
  String get promissoryNoteSubtitle =>
      'प्रिंट करने योग्य अनुबंध टेम्पलेट (कानूनी नहीं)';

  @override
  String get portfolioBreakdown => 'पोर्टफोलियो विवरण';

  @override
  String get enterPinToUnlock => 'अनलॉक करने के लिए पिन दर्ज करें';

  @override
  String get unlock => 'अनलॉक';

  @override
  String get cancel => 'रद्द करें';

  @override
  String get save => 'सहेजें';

  @override
  String get close => 'बंद करें';

  @override
  String get themePreset => 'थीम शैली';

  @override
  String get hideFinancialAmounts => 'राशि छिपाएं';

  @override
  String get clearAllLocalData => 'सभी लोकल डेटा हटाएं';

  @override
  String get clearAllLocalDataSubtitle =>
      'सभी ग्राहक, खाते, भुगतान, लॉग और सहेजी गई गणनाएं हटाएं';

  @override
  String get clearAllDialogTitle => 'सभी लोकल डेटा हटाएं?';

  @override
  String get clearAllDialogBody =>
      'यह इस डिवाइस से सभी ग्राहकों, खाता प्रविष्टियों, भुगतानों और सहेजी गई गणनाओं को स्थायी रूप से हटा देगा।';

  @override
  String get deleteAll => 'सभी हटाएं';

  @override
  String get allLocalDataCleared => 'सभी लोकल खाता डेटा हटा दिया गया।';

  @override
  String get restore => 'पुनर्स्थापित करें';

  @override
  String get backupCopiedShared => 'बैकअप JSON कॉपी और शेयर किया गया।';

  @override
  String get invalidBackupJson => 'अमान्य बैकअप JSON प्रारूप।';

  @override
  String restoredCountMessage(int customers, int entries) {
    return '$customers ग्राहक और $entries प्रविष्टियाँ पुनर्स्थापित की गईं।';
  }

  @override
  String get incorrectPin => 'गलत पिन';

  @override
  String get offlineStatus => 'ऑफ़लाइन';

  @override
  String get recentCustomers => 'हाल के ग्राहक';

  @override
  String get upcomingReminders => 'आगामी देय तिथियाँ';

  @override
  String get givenLabel => 'दिया गया';

  @override
  String get takenLabel => 'लिया गया';

  @override
  String get activeLabel => 'सक्रिय';

  @override
  String get settledLabel => 'निपटान पूर्ण';

  @override
  String get overdueLabel => 'अतिदेय';

  @override
  String get dueSoonLabel => 'शीघ्र देय';

  @override
  String get deleteLabel => 'हटाएं';

  @override
  String get shareLabel => 'शेयर करें';

  @override
  String get doneLabel => 'पूर्ण';

  @override
  String get backLabel => 'पीछे';

  @override
  String get calculationSaved => 'गणना सहेजी गई।';

  @override
  String get noSavedCalculations => 'अभी तक कोई सहेजी गई गणना नहीं है।';

  @override
  String get calculationTitleHint => 'शीर्षक (जैसे प्लॉट एडवांस)';

  @override
  String get entriesTab => 'प्रविष्टियाँ';

  @override
  String get customersTab => 'ग्राहक';

  @override
  String get addEntry => 'प्रविष्टि जोड़ें';

  @override
  String get addCustomer => 'ग्राहक जोड़ें';

  @override
  String get searchHint => 'ग्राहक, फ़ोन या नोट्स खोजें...';

  @override
  String get newCustomerTitle => 'नया ग्राहक';

  @override
  String get editCustomerTitle => 'ग्राहक संपादित करें';

  @override
  String get fullNameRequired => 'पूरा नाम *';

  @override
  String get phoneNumberLabel => 'फ़ोन नंबर';

  @override
  String get addressLabel => 'पता';

  @override
  String get notesOptionalLabel => 'नोट्स (वैकल्पिक)';

  @override
  String get newLedgerEntryTitle => 'नई खाता प्रविष्टि';

  @override
  String get customerLabel => 'ग्राहक';

  @override
  String get ledgerBookLabel => 'खाता बही (जैसे व्यक्तिगत, व्यापार)';

  @override
  String get viewAndSettle => 'देखें और निपटान करें';

  @override
  String get deleteEntryTitle => 'प्रविष्टि हटाएं?';

  @override
  String get deleteEntryBody =>
      'यह इस खाता प्रविष्टि और इसके सभी भुगतानों को हटा देगा।';

  @override
  String get deleteCustomerTitle => 'ग्राहक हटाएं?';

  @override
  String deleteCustomerBody(String name) {
    return 'क्या आप वाकई $name को हटाना चाहते हैं?';
  }

  @override
  String get cannotDeleteCustomerWithEntries =>
      'मौजूदा खाता प्रविष्टियों वाले ग्राहक को हटाया नहीं जा सकता।';

  @override
  String get partialPayment => 'आंशिक भुगतान';

  @override
  String get fullSettle => 'पूर्ण निपटान';

  @override
  String get recordPaymentTitle => 'भुगतान दर्ज करें';

  @override
  String get reviewConfirmPaymentTitle => 'भुगतान की समीक्षा और पुष्टि करें';

  @override
  String get paymentAmountLabel => 'भुगतान राशि (₹)';

  @override
  String get paymentMethodLabel => 'माध्यम';

  @override
  String get methodCash => 'नकद';

  @override
  String get methodUpi => 'यूपीआई (UPI)';

  @override
  String get methodBankTransfer => 'बैंक ट्रांसफर';

  @override
  String get allocationRuleLabel => 'समायोजन नियम';

  @override
  String get ruleInterestFirst => 'पहले ब्याज';

  @override
  String get rulePrincipalFirst => 'पहले मूलधन';

  @override
  String get ruleProportional => 'आनुपातिक';

  @override
  String get confirmPayment => 'भुगतान की पुष्टि करें';

  @override
  String get reviewLabel => 'समीक्षा करें';

  @override
  String get paymentRecordedTitle => 'भुगतान दर्ज हुआ';

  @override
  String get shareReceipt => 'रसीद शेयर करें';

  @override
  String get noPaymentsYet => 'अभी तक कोई भुगतान दर्ज नहीं है।';

  @override
  String get deletePaymentTitle => 'भुगतान हटाएं?';

  @override
  String get csvCopiedShared => 'CSV क्लिपबोर्ड पर कॉपी और शेयर किया गया।';

  @override
  String get generatePdf => 'PDF बनाएं';

  @override
  String get lenderNameLabel => 'ऋणदाता का नाम';

  @override
  String get borrowerNameLabel => 'उधारकर्ता का नाम';

  @override
  String get interestTermsLabel => 'ब्याज की शर्तें';

  @override
  String get repaymentTermsLabel => 'चुकौती की शर्तें';
}
