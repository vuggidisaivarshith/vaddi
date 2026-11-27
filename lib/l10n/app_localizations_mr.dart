// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Marathi (`mr`).
class AppLocalizationsMr extends AppLocalizations {
  AppLocalizationsMr([String locale = 'mr']) : super(locale);

  @override
  String get appTitle => 'व्याज प्रो';

  @override
  String get navHome => 'होम';

  @override
  String get navCalculator => 'कॅल्क्युलेटर';

  @override
  String get navLedger => 'खाते';

  @override
  String get navReports => 'अहवाल';

  @override
  String get navProfile => 'सेटिंग्ज';

  @override
  String get dashboardTitle => 'आर्थिक सारांश';

  @override
  String get totalMoneyLent => 'दिलेले पैसे';

  @override
  String get totalMoneyBorrowed => 'घेतलेले पैसे';

  @override
  String get interestReceivable => 'येणारे व्याज';

  @override
  String get interestPayable => 'देय व्याज';

  @override
  String get quickActions => 'त्वरित कृती';

  @override
  String get openCalculator => 'व्याज कॅल्क्युलेटर';

  @override
  String get recentActivity => 'अलीकडील व्यवहार';

  @override
  String get noTransactionsYet => 'अद्याप कोणतीही नोंद नाही.';

  @override
  String get calculatorTitle => 'व्याज कॅल्क्युलेटर';

  @override
  String get principalAmount => 'मुद्दल रक्कम (₹)';

  @override
  String get interestRate => 'व्याज दर';

  @override
  String get rateUnit => 'दर एकक';

  @override
  String get ratePer100Month => '₹100 प्रति महिना (₹)';

  @override
  String get rateAnnualPercent => '% वार्षिक';

  @override
  String get rateMonthlyPercent => '% मासिक';

  @override
  String get interestType => 'व्याज प्रकार';

  @override
  String get typeVillageVaddi => 'ग्रामीण व्याज';

  @override
  String get typeSimple => 'सरळ व्याज';

  @override
  String get typeCompound => 'चक्रवाढ व्याज';

  @override
  String get compoundingFrequency => 'चक्रवाढ कालावधी';

  @override
  String get freqMonthly => 'मासिक';

  @override
  String get freqQuarterly => 'त्रैमासिक';

  @override
  String get freqHalfYearly => 'सहामाही';

  @override
  String get freqYearly => 'वार्षिक';

  @override
  String get startDate => 'सुरुवात तारीख';

  @override
  String get endDate => 'शेवट तारीख';

  @override
  String get calculate => 'गणना करा';

  @override
  String get reset => 'रीसेट';

  @override
  String get resultSummary => 'गणना तपशील';

  @override
  String get durationLabel => 'कालावधी';

  @override
  String get principalLabel => 'मुद्दल';

  @override
  String get interestAmountLabel => 'व्याज रक्कम';

  @override
  String get totalPayableLabel => 'एकूण देय रक्कम';

  @override
  String get effectiveRateLabel => 'व्याज दर';

  @override
  String get ledgerPlaceholderTitle => 'पैसा खाते';

  @override
  String get ledgerPlaceholderBody => 'ग्राहक तपशील.';

  @override
  String get reportsPlaceholderTitle => 'अहवाल';

  @override
  String get reportsPlaceholderBody => 'PDF आणि CSV अहवाल.';

  @override
  String get profileTitle => 'सेटिंग्ज';

  @override
  String get languageSetting => 'भाषा';

  @override
  String get themeSetting => 'थीम';

  @override
  String get themeSystem => 'सिस्टम';

  @override
  String get themeLight => 'लाईट';

  @override
  String get themeDark => 'डार्क';

  @override
  String get storageModeTitle => 'ऑफलाइन स्टोरेज';

  @override
  String get storageModeSubtitle =>
      'सर्व डेटा फक्त तुमच्या डिव्हाइसवर सुरक्षित राहील.';

  @override
  String get invalidInputError => 'कृपया वैध मुद्दल आणि व्याज दर टाका.';

  @override
  String get invalidDateError =>
      'शेवटची तारीख सुरुवातीच्या तारखेपूर्वी असू शकत नाही.';

  @override
  String get appPinLock => 'अॅप पिन लॉक';

  @override
  String get pinEnabledSubtitle => '4-अंकी पिन सक्षम आहे';

  @override
  String get pinDisabledSubtitle =>
      'तुमचे आर्थिक खाते 4-अंकी पिनने सुरक्षित करा';

  @override
  String get setPin => 'पिन सेट करा';

  @override
  String get disablePin => 'बंद करा';

  @override
  String get lockAppNow => 'आता लॉक करा';

  @override
  String get exportBackupTitle => 'लोकल बॅकअप निर्यात (JSON)';

  @override
  String get exportBackupSubtitle =>
      'तुमचा संपूर्ण ऑफलाइन डेटाबेस कॉपी किंवा शेअर करा';

  @override
  String get restoreBackupTitle => 'बॅकअपमधून पुनर्संचयित करा (JSON)';

  @override
  String get restoreBackupSubtitle =>
      'पूर्वी निर्यात केलेला व्याज प्रो JSON बॅकअप पेस्ट करा';

  @override
  String get privacyNoticeTitle => 'गोपनीयता आणि कायदेशीर सूचना';

  @override
  String get privacyNoticeSubtitle =>
      'व्याज प्रो हे ऑफलाइन वैयक्तिक नोंद व कॅल्क्युलेटर साधन आहे. कोणताही डेटा डिव्हाइसबाहेर जात नाही.';

  @override
  String get saveCalculation => 'गणना जतन करा';

  @override
  String get savedCalculations => 'जतन केलेल्या गणना';

  @override
  String get exportPdfTitle => 'खाते विवरण निर्यात (PDF)';

  @override
  String get exportPdfSubtitle =>
      'संपूर्ण ग्राहक आणि शिल्लक सारांश प्रिंट किंवा जतन करा';

  @override
  String get exportCsvTitle => 'खाते निर्यात (CSV)';

  @override
  String get exportCsvSubtitle => 'स्प्रेडशीटसाठी CSV डेटा शेअर किंवा कॉपी करा';

  @override
  String get promissoryNoteTitle => 'वचनचिठ्ठी (नमुना PDF)';

  @override
  String get promissoryNoteSubtitle =>
      'प्रिंट करण्यायोग्य करार नमुना (कायदेशीर नाही)';

  @override
  String get portfolioBreakdown => 'पोर्टफोलिओ तपशील';

  @override
  String get enterPinToUnlock => 'अनलॉक करण्यासाठी पिन टाका';

  @override
  String get unlock => 'अनलॉक';

  @override
  String get cancel => 'रद्द करा';

  @override
  String get save => 'जतन करा';

  @override
  String get close => 'बंद करा';

  @override
  String get themePreset => 'थीम प्रकार';

  @override
  String get hideFinancialAmounts => 'रक्कम लपवा';

  @override
  String get clearAllLocalData => 'सर्व लोकल डेटा पुसून टाका';

  @override
  String get clearAllLocalDataSubtitle =>
      'सर्व ग्राहक, नोंदी, पेमेंट्स आणि गणना पुसून टाका';

  @override
  String get clearAllDialogTitle => 'सर्व लोकल डेटा पुसून टाकायचा?';

  @override
  String get clearAllDialogBody =>
      'या डिव्हाइसवरील सर्व ग्राहक, खाते नोंदी आणि पेमेंट्स कायमचे हटवले जातील.';

  @override
  String get deleteAll => 'सर्व हटवा';

  @override
  String get allLocalDataCleared => 'सर्व लोकल डेटा पुसून टाकला.';

  @override
  String get restore => 'पुनर्संचयित करा';

  @override
  String get backupCopiedShared => 'बॅकअप JSON कॉपी आणि शेअर केला.';

  @override
  String get invalidBackupJson => 'अवैध बॅकअप JSON स्वरूप.';

  @override
  String restoredCountMessage(int customers, int entries) {
    return '$customers ग्राहक आणि $entries नोंदी पुनर्संचयित केल्या.';
  }

  @override
  String get incorrectPin => 'चुकीचा पिन';

  @override
  String get offlineStatus => 'ऑफलाइन';

  @override
  String get recentCustomers => 'अलीकडील ग्राहक';

  @override
  String get upcomingReminders => 'आगामी देय तारखा';

  @override
  String get givenLabel => 'दिलेले';

  @override
  String get takenLabel => 'घेतलेले';

  @override
  String get activeLabel => 'सक्रिय';

  @override
  String get settledLabel => 'पूर्ण';

  @override
  String get overdueLabel => 'मुदत संपलेली';

  @override
  String get dueSoonLabel => 'लवकरच देय';

  @override
  String get deleteLabel => 'हटवा';

  @override
  String get shareLabel => 'शेअर करा';

  @override
  String get doneLabel => 'पूर्ण';

  @override
  String get backLabel => 'मागे';

  @override
  String get calculationSaved => 'गणना जतन केली.';

  @override
  String get noSavedCalculations => 'अद्याप कोणत्याही जतन केलेल्या गणना नाहीत.';

  @override
  String get calculationTitleHint => 'शीर्षक (उदा. प्लॉट अ‍ॅडव्हान्स)';

  @override
  String get entriesTab => 'नोंदी';

  @override
  String get customersTab => 'ग्राहक';

  @override
  String get addEntry => 'नोंद जोडा';

  @override
  String get addCustomer => 'ग्राहक जोडा';

  @override
  String get searchHint => 'ग्राहक, फोन किंवा टीप शोधा...';

  @override
  String get newCustomerTitle => 'नवीन ग्राहक';

  @override
  String get editCustomerTitle => 'ग्राहक संपादित करा';

  @override
  String get fullNameRequired => 'पूर्ण नाव *';

  @override
  String get phoneNumberLabel => 'फोन नंबर';

  @override
  String get addressLabel => 'पत्ता';

  @override
  String get notesOptionalLabel => 'टीप (ऐच्छिक)';

  @override
  String get newLedgerEntryTitle => 'नवीन खाते नोंद';

  @override
  String get customerLabel => 'ग्राहक';

  @override
  String get ledgerBookLabel => 'खाते वही (उदा. वैयक्तिक, व्यवसाय)';

  @override
  String get viewAndSettle => 'पहा व निपटारा';

  @override
  String get deleteEntryTitle => 'नोंद हटवायची?';

  @override
  String get deleteEntryBody => 'ही नोंद आणि तिची सर्व पेमेंट्स हटवली जातील.';

  @override
  String get deleteCustomerTitle => 'ग्राहक हटवायचा?';

  @override
  String deleteCustomerBody(String name) {
    return 'तुम्हाला खात्री आहे की $name ला हटवायचे?';
  }

  @override
  String get cannotDeleteCustomerWithEntries =>
      'नोंदी असलेल्या ग्राहकाला हटवता येत नाही.';

  @override
  String get partialPayment => 'अंशतः पेमेंट';

  @override
  String get fullSettle => 'पूर्ण निपटारा';

  @override
  String get recordPaymentTitle => 'पेमेंट नोंदवा';

  @override
  String get reviewConfirmPaymentTitle => 'पेमेंट तपासा आणि पुष्टी करा';

  @override
  String get paymentAmountLabel => 'पेमेंट रक्कम (₹)';

  @override
  String get paymentMethodLabel => 'पद्धत';

  @override
  String get methodCash => 'रोख';

  @override
  String get methodUpi => 'यूपीआय (UPI)';

  @override
  String get methodBankTransfer => 'बँक ट्रान्सफर';

  @override
  String get allocationRuleLabel => 'वाटप नियम';

  @override
  String get ruleInterestFirst => 'आधी व्याज';

  @override
  String get rulePrincipalFirst => 'आधी मुद्दल';

  @override
  String get ruleProportional => 'प्रमाणात';

  @override
  String get confirmPayment => 'पेमेंट पुष्टी करा';

  @override
  String get reviewLabel => 'तपासा';

  @override
  String get paymentRecordedTitle => 'पेमेंट नोंदवले';

  @override
  String get shareReceipt => 'पावती शेअर करा';

  @override
  String get noPaymentsYet => 'अद्याप कोणतेही पेमेंट नोंदवलेले नाही.';

  @override
  String get deletePaymentTitle => 'पेमेंट हटवायचे?';

  @override
  String get csvCopiedShared => 'CSV कॉपी आणि शेअर केले.';

  @override
  String get generatePdf => 'PDF तयार करा';

  @override
  String get lenderNameLabel => 'सावकाराचे नाव';

  @override
  String get borrowerNameLabel => 'कर्जदाराचे नाव';

  @override
  String get interestTermsLabel => 'व्याजाच्या अटी';

  @override
  String get repaymentTermsLabel => 'परतफेडीच्या अटी';
}
