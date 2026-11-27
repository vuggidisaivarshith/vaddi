// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Sanskrit (`sa`).
class AppLocalizationsSa extends AppLocalizations {
  AppLocalizationsSa([String locale = 'sa']) : super(locale);

  @override
  String get appTitle => 'Vaddi Pro';

  @override
  String get navHome => 'गृहम्';

  @override
  String get navCalculator => 'गणकम्';

  @override
  String get navLedger => 'पञ्जिका';

  @override
  String get navReports => 'प्रतिवेदनम्';

  @override
  String get navProfile => 'विन्यासः';

  @override
  String get dashboardTitle => 'आर्थिकसारांशः';

  @override
  String get totalMoneyLent => 'दत्तं धनम्';

  @override
  String get totalMoneyBorrowed => 'गृहीतं धनम्';

  @override
  String get interestReceivable => 'प्राप्यं वृद्धिशुल्कम्';

  @override
  String get interestPayable => 'देयं वृद्धिशुल्कम्';

  @override
  String get quickActions => 'त्वरितकार्याणि';

  @override
  String get openCalculator => 'वृद्धिगणकम्';

  @override
  String get recentActivity => 'नूतनव्यवहाराः';

  @override
  String get noTransactionsYet => 'अद्यापि कोऽपि व्यवहारः नास्ति।';

  @override
  String get calculatorTitle => 'वृद्धिगणकम्';

  @override
  String get principalAmount => 'मूलधनम् (₹)';

  @override
  String get interestRate => 'वृद्धिदरः';

  @override
  String get rateUnit => 'दरमानम्';

  @override
  String get ratePer100Month => 'प्रति ₹100 मासिकम् (₹)';

  @override
  String get rateAnnualPercent => '% वार्षिकम्';

  @override
  String get rateMonthlyPercent => '% मासिकम्';

  @override
  String get interestType => 'वृद्धिप्रकारः';

  @override
  String get typeVillageVaddi => 'ग्रामीणवृद्धिः';

  @override
  String get typeSimple => 'सरलवृद्धिः';

  @override
  String get typeCompound => 'चक्रवृद्धिः';

  @override
  String get compoundingFrequency => 'चक्रवृद्धिकालः';

  @override
  String get freqMonthly => 'मासिकम्';

  @override
  String get freqQuarterly => 'त्रैमासिकम्';

  @override
  String get freqHalfYearly => 'अर्धवार्षिकम्';

  @override
  String get freqYearly => 'वार्षिकम्';

  @override
  String get startDate => 'आरम्भदिनाङ्कः';

  @override
  String get endDate => 'अन्तिमदिनाङ्कः';

  @override
  String get calculate => 'गणयतु';

  @override
  String get reset => 'पुनः स्थापयतु';

  @override
  String get resultSummary => 'गणनाविवरणम्';

  @override
  String get durationLabel => 'अवधिः';

  @override
  String get principalLabel => 'मूलधनम्';

  @override
  String get interestAmountLabel => 'वृद्धिशुल्कम्';

  @override
  String get totalPayableLabel => 'सकलदेयम्';

  @override
  String get effectiveRateLabel => 'प्रभावी दरः';

  @override
  String get ledgerPlaceholderTitle => 'धनपञ्जिका';

  @override
  String get ledgerPlaceholderBody => 'ग्राहकविवरणम्।';

  @override
  String get reportsPlaceholderTitle => 'प्रतिवेदनानि';

  @override
  String get reportsPlaceholderBody => 'PDF तथा CSV प्रतिवेदनानि।';

  @override
  String get profileTitle => 'विन्यासः';

  @override
  String get languageSetting => 'भाषा';

  @override
  String get themeSetting => 'रूपम्';

  @override
  String get themeSystem => 'तन्त्राधारितम्';

  @override
  String get themeLight => 'प्रकाशः';

  @override
  String get themeDark => 'तमः';

  @override
  String get storageModeTitle => 'ऑफलाइन-सङ्ग्रहः';

  @override
  String get storageModeSubtitle =>
      'सर्वं दत्तं केवलं भवतः यन्त्रे सुरक्षितम् अस्ति।';

  @override
  String get invalidInputError => 'कृपया उचितं मूलधनं वृद्धिदरं च लिखतु।';

  @override
  String get invalidDateError =>
      'अन्तिमदिनाङ्कः आरम्भदिनाङ्कात् पूर्वं न भवितुम् अर्हति।';

  @override
  String get appPinLock => 'अनुप्रयोग-पिन-बन्धः';

  @override
  String get pinEnabledSubtitle => '४-अङ्क-पिन सक्रियः अस्ति';

  @override
  String get pinDisabledSubtitle => '४-अङ्क-पिनद्वारा पञ्जिकां रक्षतु';

  @override
  String get setPin => 'पिन स्थापयतु';

  @override
  String get disablePin => 'निष्क्रियं करोतु';

  @override
  String get lockAppNow => 'अधुना बध्नातु';

  @override
  String get exportBackupTitle => 'स्थानीय-रक्षणम् निर्यातयतु (JSON)';

  @override
  String get exportBackupSubtitle =>
      'सम्पूर्णं ऑफलाइन-दत्तं प्रतिलिखतु वा प्रेषयतु';

  @override
  String get restoreBackupTitle => 'रक्षणात् पुनः स्थापयतु (JSON)';

  @override
  String get restoreBackupSubtitle => 'पूर्वनिर्यातितं JSON अत्र स्थापयतु';

  @override
  String get privacyNoticeTitle => 'गोपनीयता तथा विधिकसूचना';

  @override
  String get privacyNoticeSubtitle =>
      'Vaddi Pro ऑफलाइन-व्यक्तिगत-पञ्जिका तथा गणकम् अस्ति।';

  @override
  String get saveCalculation => 'गणनां रक्षतु';

  @override
  String get savedCalculations => 'रक्षिताः गणनाः';

  @override
  String get exportPdfTitle => 'पञ्जिकाविवरणम् (PDF)';

  @override
  String get exportPdfSubtitle => 'ग्राहक-अवशिष्ट-सारांशं मुद्रयतु';

  @override
  String get exportCsvTitle => 'पञ्जिका निर्यातयतु (CSV)';

  @override
  String get exportCsvSubtitle => 'CSV दत्तं प्रेषयतु वा प्रतिलिखतु';

  @override
  String get promissoryNoteTitle => 'प्रतिज्ञापत्रम् (प्रारूपम् PDF)';

  @override
  String get promissoryNoteSubtitle => 'मुद्रणयोग्यं प्रतिज्ञापत्रप्रारूपम्';

  @override
  String get portfolioBreakdown => 'विभागविवरणम्';

  @override
  String get enterPinToUnlock => 'मोचनाय पिनं लिखतु';

  @override
  String get unlock => 'मोचयतु';

  @override
  String get cancel => 'निरस्तम्';

  @override
  String get save => 'रक्षतु';

  @override
  String get close => 'पिदधातु';

  @override
  String get themePreset => 'रूपशैली';

  @override
  String get hideFinancialAmounts => 'राशीः गोपयतु';

  @override
  String get clearAllLocalData => 'सर्वं स्थानीयदत्तं मार्जयतु';

  @override
  String get clearAllLocalDataSubtitle =>
      'सर्वान् ग्राहकान् पञ्जिकाः भुक्तीः च मार्जयतु';

  @override
  String get clearAllDialogTitle => 'सर्वं स्थानीयदत्तं मार्जनीयम्?';

  @override
  String get clearAllDialogBody =>
      'अस्मात् यन्त्रात् सर्वे ग्राहकाः पञ्जिकाः भुक्तयः च शाश्वतं नष्टाः भविष्यन्ति।';

  @override
  String get deleteAll => 'सर्वं मार्जयतु';

  @override
  String get allLocalDataCleared => 'सर्वं स्थानीयदत्तं मार्जितम्।';

  @override
  String get restore => 'पुनः स्थापयतु';

  @override
  String get backupCopiedShared => 'रक्षणं JSON प्रतिलिखितं प्रेषितं च।';

  @override
  String get invalidBackupJson => 'अमान्यं रक्षण-JSON रूपम्।';

  @override
  String restoredCountMessage(int customers, int entries) {
    return '$customers ग्राहकाः $entries पञ्जिकाः च पुनः स्थापिताः।';
  }

  @override
  String get incorrectPin => 'अशुद्धः पिनः';

  @override
  String get offlineStatus => 'ऑफलाइन';

  @override
  String get recentCustomers => 'नूतनग्राहकाः';

  @override
  String get upcomingReminders => 'आगामि-स्मारिकाः';

  @override
  String get givenLabel => 'दत्तम्';

  @override
  String get takenLabel => 'गृहीतम्';

  @override
  String get activeLabel => 'सक्रियम्';

  @override
  String get settledLabel => 'समाप्तम्';

  @override
  String get overdueLabel => 'अतिक्रान्तम्';

  @override
  String get dueSoonLabel => 'शीघ्रं देयम्';

  @override
  String get deleteLabel => 'मार्जयतु';

  @override
  String get shareLabel => 'प्रेषयतु';

  @override
  String get doneLabel => 'सम्पन्नम्';

  @override
  String get backLabel => 'पृष्ठतः';

  @override
  String get calculationSaved => 'गणना रक्षिता।';

  @override
  String get noSavedCalculations => 'अद्यापि कापि रक्षिता गणना नास्ति।';

  @override
  String get calculationTitleHint => 'शीर्षकम्';

  @override
  String get entriesTab => 'प्रविष्टयः';

  @override
  String get customersTab => 'ग्राहकाः';

  @override
  String get addEntry => 'प्रविष्टिं योजयतु';

  @override
  String get addCustomer => 'ग्राहकं योजयतु';

  @override
  String get searchHint => 'ग्राहकं दूरभाषं वा अन्विष्यतु...';

  @override
  String get newCustomerTitle => 'नूतनः ग्राहकः';

  @override
  String get editCustomerTitle => 'ग्राहकं सम्पादयतु';

  @override
  String get fullNameRequired => 'पूर्णं नाम *';

  @override
  String get phoneNumberLabel => 'दूरभाषसङ्ख्या';

  @override
  String get addressLabel => 'संकेतः';

  @override
  String get notesOptionalLabel => 'टिप्पणी (ऐच्छिकी)';

  @override
  String get newLedgerEntryTitle => 'नूतना पञ्जिकाप्रविष्टिः';

  @override
  String get customerLabel => 'ग्राहकः';

  @override
  String get ledgerBookLabel => 'पञ्जिकापुस्तकम्';

  @override
  String get viewAndSettle => 'पश्यतु समापयतु च';

  @override
  String get deleteEntryTitle => 'प्रविष्टिः मार्जनीया?';

  @override
  String get deleteEntryBody =>
      'इयं प्रविष्टिः अस्याः सर्वाः भुक्तयः च नष्टाः भविष्यन्ति।';

  @override
  String get deleteCustomerTitle => 'ग्राहकः मार्जनीयः?';

  @override
  String deleteCustomerBody(String name) {
    return 'किं भवान् $name इत्येतं मार्जयितुम् इच्छति?';
  }

  @override
  String get cannotDeleteCustomerWithEntries =>
      'प्रविष्टियुक्तः ग्राहकः मार्जयितुं न शक्यते।';

  @override
  String get partialPayment => 'आंशिकभुक्तिः';

  @override
  String get fullSettle => 'पूर्णसमाप्तिः';

  @override
  String get recordPaymentTitle => 'भुक्तिं लिखतु';

  @override
  String get reviewConfirmPaymentTitle => 'भुक्तिं परीक्ष्य पुष्टीकरोतु';

  @override
  String get paymentAmountLabel => 'भुक्तिराशिः (₹)';

  @override
  String get paymentMethodLabel => 'विधिः';

  @override
  String get methodCash => 'नगदम्';

  @override
  String get methodUpi => 'UPI';

  @override
  String get methodBankTransfer => 'बैंक-प्रेषणम्';

  @override
  String get allocationRuleLabel => 'विभाजननियमः';

  @override
  String get ruleInterestFirst => 'प्रथमं वृद्धिशुल्कम्';

  @override
  String get rulePrincipalFirst => 'प्रथमं मूलधनम्';

  @override
  String get ruleProportional => 'आनुपातिकम्';

  @override
  String get confirmPayment => 'भुक्तिं पुष्टीकरोतु';

  @override
  String get reviewLabel => 'परीक्षतु';

  @override
  String get paymentRecordedTitle => 'भुक्तिः लिखिता';

  @override
  String get shareReceipt => 'प्राप्तिपत्रं प्रेषयतु';

  @override
  String get noPaymentsYet => 'अद्यापि कापि भुक्तिः नास्ति।';

  @override
  String get deletePaymentTitle => 'भुक्तिः मार्जनीया?';

  @override
  String get csvCopiedShared => 'CSV प्रतिलिखितं प्रेषितं च।';

  @override
  String get generatePdf => 'PDF रचयतु';

  @override
  String get lenderNameLabel => 'ऋणदातुः नाम';

  @override
  String get borrowerNameLabel => 'ऋणग्रहीतुः नाम';

  @override
  String get interestTermsLabel => 'वृद्धिनियमाः';

  @override
  String get repaymentTermsLabel => 'प्रत्यर्पणनियमाः';
}
