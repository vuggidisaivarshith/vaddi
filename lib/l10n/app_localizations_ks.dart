// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Kashmiri (`ks`).
class AppLocalizationsKs extends AppLocalizations {
  AppLocalizationsKs([String locale = 'ks']) : super(locale);

  @override
  String get appTitle => 'Vaddi Pro';

  @override
  String get navHome => 'گھر';

  @override
  String get navCalculator => 'کیلکولیٹر';

  @override
  String get navLedger => 'کھاتہ';

  @override
  String get navReports => 'رپورٹ';

  @override
  String get navProfile => 'ترتیب';

  @override
  String get dashboardTitle => 'مالی خلاصہ';

  @override
  String get totalMoneyLent => 'دیتھ پیسہ';

  @override
  String get totalMoneyBorrowed => 'نیتھ پیسہ';

  @override
  String get interestReceivable => 'میالن وول سود';

  @override
  String get interestPayable => 'دیون وول سود';

  @override
  String get quickActions => 'جلدی کام';

  @override
  String get openCalculator => 'سود کیلکولیٹر';

  @override
  String get recentActivity => 'حالیہ لین دین';

  @override
  String get noTransactionsYet => 'وُنہِ تام کانہہ کھاتہ چھُ نہِ۔';

  @override
  String get calculatorTitle => 'سود کیلکولیٹر';

  @override
  String get principalAmount => 'اصل رقم (₹)';

  @override
  String get interestRate => 'سود شرح';

  @override
  String get rateUnit => 'شرح اکائی';

  @override
  String get ratePer100Month => '₹100 فی ریتھ (₹)';

  @override
  String get rateAnnualPercent => '% سالانہ';

  @override
  String get rateMonthlyPercent => '% ماہانہ';

  @override
  String get interestType => 'سود قسم';

  @override
  String get typeVillageVaddi => 'گامی سود';

  @override
  String get typeSimple => 'سادہ سود';

  @override
  String get typeCompound => 'مرکب سود';

  @override
  String get compoundingFrequency => 'مرکب مدو';

  @override
  String get freqMonthly => 'ماہانہ';

  @override
  String get freqQuarterly => 'سہ ماہی';

  @override
  String get freqHalfYearly => 'ششماہی';

  @override
  String get freqYearly => 'سالانہ';

  @override
  String get startDate => 'شروع تاریخ';

  @override
  String get endDate => 'آخری تاریخ';

  @override
  String get calculate => 'حساب کریو';

  @override
  String get reset => 'ری سیٹ';

  @override
  String get resultSummary => 'حساب تفصیل';

  @override
  String get durationLabel => 'مدت';

  @override
  String get principalLabel => 'اصل رقم';

  @override
  String get interestAmountLabel => 'سود رقم';

  @override
  String get totalPayableLabel => 'کل دیون';

  @override
  String get effectiveRateLabel => 'سود شرح';

  @override
  String get ledgerPlaceholderTitle => 'پیسہ کھاتہ';

  @override
  String get ledgerPlaceholderBody => 'گاہک تفصیل۔';

  @override
  String get reportsPlaceholderTitle => 'رپورٹس';

  @override
  String get reportsPlaceholderBody => 'PDF تہٕ CSV رپورٹس۔';

  @override
  String get profileTitle => 'ترتیب';

  @override
  String get languageSetting => 'زبان';

  @override
  String get themeSetting => 'تھیم';

  @override
  String get themeSystem => 'سسٹم';

  @override
  String get themeLight => 'لائٹ';

  @override
  String get themeDark => 'ڈارک';

  @override
  String get storageModeTitle => 'آف لائن اسٹوریج';

  @override
  String get storageModeSubtitle =>
      'سوری ڈیٹا چھُ صرف تُہندِس ڈیوائسس پیٹھ محفوظ۔';

  @override
  String get invalidInputError =>
      'مہربانی کریتھ صحیح اصل رقم تہٕ سود شرح درج کریو۔';

  @override
  String get invalidDateError =>
      'آخری تاریخ ہیکہِ نہِ شروع تاریخہِ برونٹھ آستھ۔';

  @override
  String get appPinLock => 'ایپ پن لاک';

  @override
  String get pinEnabledSubtitle => '4 ہندسن ہُند پن چھُ چالو';

  @override
  String get pinDisabledSubtitle => '4 ہندسن ہُند پن سیتھ کھاتہ محفوظ کریو';

  @override
  String get setPin => 'پن سیٹ کریو';

  @override
  String get disablePin => 'بند کریو';

  @override
  String get lockAppNow => 'وُنہِ لاک کریو';

  @override
  String get exportBackupTitle => 'مقامی بیک اپ برآمد (JSON)';

  @override
  String get exportBackupSubtitle => 'مکمل آف لائن ڈیٹا کاپی یا شیئر کریو';

  @override
  String get restoreBackupTitle => 'بیک اپ پؠٹھ بحال کریو (JSON)';

  @override
  String get restoreBackupSubtitle => 'برونٹھ برآمد کورمت JSON پیسٹ کریو';

  @override
  String get privacyNoticeTitle => 'رازداری تہٕ قانونی نوٹس';

  @override
  String get privacyNoticeSubtitle =>
      'Vaddi Pro چھُ اکھ آف لائن ذاتی کھاتہ تہٕ کیلکولیٹر۔';

  @override
  String get saveCalculation => 'حساب محفوظ کریو';

  @override
  String get savedCalculations => 'محفوظ حساب';

  @override
  String get exportPdfTitle => 'کھاتہ اسٹیٹمنٹ (PDF)';

  @override
  String get exportPdfSubtitle => 'گاہک تہٕ بقایا خلاصہ پرنٹ کریو';

  @override
  String get exportCsvTitle => 'کھاتہ برآمد (CSV)';

  @override
  String get exportCsvSubtitle => 'CSV ڈیٹا شیئر یا کاپی کریو';

  @override
  String get promissoryNoteTitle => 'اقرار نامہ (نمونہ PDF)';

  @override
  String get promissoryNoteSubtitle => 'پرنٹ قابل معاہدہ نمونہ';

  @override
  String get portfolioBreakdown => 'پورٹ فولیو تفصیل';

  @override
  String get enterPinToUnlock => 'کھولنہٕ خٲطرٕ پن درج کریو';

  @override
  String get unlock => 'کھولیو';

  @override
  String get cancel => 'منسوخ';

  @override
  String get save => 'محفوظ';

  @override
  String get close => 'بند';

  @override
  String get themePreset => 'تھیم انداز';

  @override
  String get hideFinancialAmounts => 'رقم چھپٲیو';

  @override
  String get clearAllLocalData => 'سوری مقامی ڈیٹا صاف کریو';

  @override
  String get clearAllLocalDataSubtitle => 'سوری گاہک، کھاتہ تہٕ ادائیگی ہٹٲیو';

  @override
  String get clearAllDialogTitle => 'سوری مقامی ڈیٹا ہٹٲیوا؟';

  @override
  String get clearAllDialogBody =>
      'امہِ ڈیوائسہٕ پؠٹھ گژھن سوری گاہک، کھاتہ تہٕ ادائیگی ہمیشہ خٲطرٕ ختم۔';

  @override
  String get deleteAll => 'سوری ہٹٲیو';

  @override
  String get allLocalDataCleared => 'سوری مقامی ڈیٹا صاف گو۔';

  @override
  String get restore => 'بحال';

  @override
  String get backupCopiedShared => 'بیک اپ JSON کاپی تہٕ شیئر گو۔';

  @override
  String get invalidBackupJson => 'غلط بیک اپ JSON فارمیٹ۔';

  @override
  String restoredCountMessage(int customers, int entries) {
    return '$customers گاہک تہٕ $entries اندراج بحال گٔیہِ۔';
  }

  @override
  String get incorrectPin => 'غلط پن';

  @override
  String get offlineStatus => 'آف لائن';

  @override
  String get recentCustomers => 'حالیہ گاہک';

  @override
  String get upcomingReminders => 'آنے والہِ تاریخہٕ';

  @override
  String get givenLabel => 'دیتھ';

  @override
  String get takenLabel => 'نیتھ';

  @override
  String get activeLabel => 'چالو';

  @override
  String get settledLabel => 'مکمل';

  @override
  String get overdueLabel => 'مدت گذرِمت';

  @override
  String get dueSoonLabel => 'جلدی';

  @override
  String get deleteLabel => 'ہٹٲیو';

  @override
  String get shareLabel => 'شیئر';

  @override
  String get doneLabel => 'مکمل';

  @override
  String get backLabel => 'واپس';

  @override
  String get calculationSaved => 'حساب محفوظ گو۔';

  @override
  String get noSavedCalculations => 'وُنہِ تام کانہہ محفوظ حساب چھُ نہِ۔';

  @override
  String get calculationTitleHint => 'عنوان';

  @override
  String get entriesTab => 'اندراج';

  @override
  String get customersTab => 'گاہک';

  @override
  String get addEntry => 'اندراج شامل کریو';

  @override
  String get addCustomer => 'گاہک شامل کریو';

  @override
  String get searchHint => 'گاہک یا فون ژھانڈیو...';

  @override
  String get newCustomerTitle => 'نو گاہک';

  @override
  String get editCustomerTitle => 'گاہک ترمیم';

  @override
  String get fullNameRequired => 'مکمل ناو *';

  @override
  String get phoneNumberLabel => 'فون نمبر';

  @override
  String get addressLabel => 'پتہ';

  @override
  String get notesOptionalLabel => 'نوٹ (اختیاری)';

  @override
  String get newLedgerEntryTitle => 'نو کھاتہ اندراج';

  @override
  String get customerLabel => 'گاہک';

  @override
  String get ledgerBookLabel => 'کھاتہ کتاب';

  @override
  String get viewAndSettle => 'وُچھیو تہٕ تصفیہ کریو';

  @override
  String get deleteEntryTitle => 'اندراج ہٹٲیوا؟';

  @override
  String get deleteEntryBody =>
      'یہِ اندراج تہٕ امہِ چہِ سوری ادائیگی گژھن ختم۔';

  @override
  String get deleteCustomerTitle => 'گاہک ہٹٲیوا؟';

  @override
  String deleteCustomerBody(String name) {
    return 'تُہہِ چھا یقین زِ $name ہٹٲیو؟';
  }

  @override
  String get cannotDeleteCustomerWithEntries =>
      'اندراج وول گاہک ہیکہِ نہِ ہٹٲوتھ۔';

  @override
  String get partialPayment => 'جزوی ادائیگی';

  @override
  String get fullSettle => 'مکمل تصفیہ';

  @override
  String get recordPaymentTitle => 'ادائیگی درج کریو';

  @override
  String get reviewConfirmPaymentTitle => 'ادائیگی جانچ تہٕ تصدیق کریو';

  @override
  String get paymentAmountLabel => 'ادائیگی رقم (₹)';

  @override
  String get paymentMethodLabel => 'طریقہ';

  @override
  String get methodCash => 'نقد';

  @override
  String get methodUpi => 'یو پی آئی (UPI)';

  @override
  String get methodBankTransfer => 'بینک ٹرانسفر';

  @override
  String get allocationRuleLabel => 'تقسیم اصول';

  @override
  String get ruleInterestFirst => 'پہلے سود';

  @override
  String get rulePrincipalFirst => 'پہلے اصل';

  @override
  String get ruleProportional => 'متناسب';

  @override
  String get confirmPayment => 'ادائیگی تصدیق کریو';

  @override
  String get reviewLabel => 'جانچ';

  @override
  String get paymentRecordedTitle => 'ادائیگی درج گٔیہِ';

  @override
  String get shareReceipt => 'رسید شیئر کریو';

  @override
  String get noPaymentsYet => 'وُنہِ تام کانہہ ادائیگی چھَ نہِ۔';

  @override
  String get deletePaymentTitle => 'ادائیگی ہٹٲیوا؟';

  @override
  String get csvCopiedShared => 'CSV کاپی تہٕ شیئر گو۔';

  @override
  String get generatePdf => 'PDF بنٲیو';

  @override
  String get lenderNameLabel => 'قرض دین والہِ سُند ناو';

  @override
  String get borrowerNameLabel => 'قرض نین والہِ سُند ناو';

  @override
  String get interestTermsLabel => 'سود شرائط';

  @override
  String get repaymentTermsLabel => 'واپسی شرائط';
}
