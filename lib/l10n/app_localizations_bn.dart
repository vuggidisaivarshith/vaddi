// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Bengali Bangla (`bn`).
class AppLocalizationsBn extends AppLocalizations {
  AppLocalizationsBn([String locale = 'bn']) : super(locale);

  @override
  String get appTitle => 'সুদ প্রো';

  @override
  String get navHome => 'হোম';

  @override
  String get navCalculator => 'ক্যালকুলেটর';

  @override
  String get navLedger => 'খাতা';

  @override
  String get navReports => 'রিপোর্ট';

  @override
  String get navProfile => 'সেটিংস';

  @override
  String get dashboardTitle => 'আর্থিক সারসংক্ষেপ';

  @override
  String get totalMoneyLent => 'দেওয়া টাকা';

  @override
  String get totalMoneyBorrowed => 'নেওয়া টাকা';

  @override
  String get interestReceivable => 'প্রাপ্য সুদ';

  @override
  String get interestPayable => 'দেয় সুদ';

  @override
  String get quickActions => 'দ্রুত কাজ';

  @override
  String get openCalculator => 'সুদ ক্যালকুলেটর';

  @override
  String get recentActivity => 'সাম্প্রতিক লেনদেন';

  @override
  String get noTransactionsYet => 'এখনো কোনো হিসাব লেখা হয়নি।';

  @override
  String get calculatorTitle => 'সুদ ক্যালকুলেটর';

  @override
  String get principalAmount => 'আসল টাকা (₹)';

  @override
  String get interestRate => 'সুদের হার';

  @override
  String get rateUnit => 'হারের একক';

  @override
  String get ratePer100Month => '₹100-তে মাসিক (₹)';

  @override
  String get rateAnnualPercent => '% বার্ষিক';

  @override
  String get rateMonthlyPercent => '% মাসিক';

  @override
  String get interestType => 'সুদের ধরন';

  @override
  String get typeVillageVaddi => 'গ্রামীণ সুদ';

  @override
  String get typeSimple => 'সরল সুদ';

  @override
  String get typeCompound => 'চক্রবৃদ্ধি সুদ';

  @override
  String get compoundingFrequency => 'চক্রবৃদ্ধি সময়কাল';

  @override
  String get freqMonthly => 'মাসিক';

  @override
  String get freqQuarterly => 'ত্রৈমাসিক';

  @override
  String get freqHalfYearly => 'ষান্মাসিক';

  @override
  String get freqYearly => 'বার্ষিক';

  @override
  String get startDate => 'শুরুর তারিখ';

  @override
  String get endDate => 'শেষ তারিখ';

  @override
  String get calculate => 'হিসাব করুন';

  @override
  String get reset => 'রিসেট';

  @override
  String get resultSummary => 'হিসাবের বিবরণ';

  @override
  String get durationLabel => 'সময়কাল';

  @override
  String get principalLabel => 'আসল';

  @override
  String get interestAmountLabel => 'সুদের পরিমাণ';

  @override
  String get totalPayableLabel => 'মোট দেয়';

  @override
  String get effectiveRateLabel => 'সুদের হার';

  @override
  String get ledgerPlaceholderTitle => 'টাকার খাতা';

  @override
  String get ledgerPlaceholderBody => 'গ্রাহকের বিবরণ।';

  @override
  String get reportsPlaceholderTitle => 'রিপোর্ট';

  @override
  String get reportsPlaceholderBody => 'PDF ও CSV রিপোর্ট।';

  @override
  String get profileTitle => 'সেটিংস';

  @override
  String get languageSetting => 'ভাষা';

  @override
  String get themeSetting => 'থিম';

  @override
  String get themeSystem => 'সিস্টেম';

  @override
  String get themeLight => 'লাইট';

  @override
  String get themeDark => 'ডার্ক';

  @override
  String get storageModeTitle => 'অফলাইন স্টোরেজ';

  @override
  String get storageModeSubtitle =>
      'সব তথ্য শুধুমাত্র আপনার ডিভাইসে সংরক্ষিত থাকে।';

  @override
  String get invalidInputError => 'অনুগ্রহ করে সঠিক আসল ও সুদের হার দিন।';

  @override
  String get invalidDateError => 'শেষ তারিখ শুরুর তারিখের আগে হতে পারবে না।';

  @override
  String get appPinLock => 'অ্যাপ পিন লক';

  @override
  String get pinEnabledSubtitle => '৪-সংখ্যার পিন সক্রিয় আছে';

  @override
  String get pinDisabledSubtitle =>
      '৪-সংখ্যার পিন দিয়ে আপনার হিসাব সুরক্ষিত করুন';

  @override
  String get setPin => 'পিন সেট করুন';

  @override
  String get disablePin => 'বন্ধ করুন';

  @override
  String get lockAppNow => 'এখনই লক করুন';

  @override
  String get exportBackupTitle => 'লোকাল ব্যাকআপ এক্সপোর্ট (JSON)';

  @override
  String get exportBackupSubtitle =>
      'আপনার সম্পূর্ণ অফলাইন ডেটাবেস কপি বা শেয়ার করুন';

  @override
  String get restoreBackupTitle => 'ব্যাকআপ থেকে রিস্টোর করুন (JSON)';

  @override
  String get restoreBackupSubtitle =>
      'আগে এক্সপোর্ট করা সুদ প্রো JSON ব্যাকআপ পেস্ট করুন';

  @override
  String get privacyNoticeTitle => 'গোপনীয়তা ও আইনি বিজ্ঞপ্তি';

  @override
  String get privacyNoticeSubtitle =>
      'সুদ প্রো একটি অফলাইন ব্যক্তিগত হিসাব ও ক্যালকুলেটর টুল। কোনো তথ্য আপনার ডিভাইসের বাইরে যায় না।';

  @override
  String get saveCalculation => 'হিসাব সংরক্ষণ করুন';

  @override
  String get savedCalculations => 'সংরক্ষিত হিসাবসমূহ';

  @override
  String get exportPdfTitle => 'খাতার বিবরণী এক্সপোর্ট (PDF)';

  @override
  String get exportPdfSubtitle =>
      'সম্পূর্ণ গ্রাহক ও বকেয়া সারাংশ প্রিন্ট বা সেভ করুন';

  @override
  String get exportCsvTitle => 'খাতা এক্সপোর্ট (CSV)';

  @override
  String get exportCsvSubtitle =>
      'স্প্রেডশিটের জন্য CSV ডেটা শেয়ার বা কপি করুন';

  @override
  String get promissoryNoteTitle => 'অঙ্গীকারপত্র (নমুনা PDF)';

  @override
  String get promissoryNoteSubtitle =>
      'প্রিন্টযোগ্য চুক্তির নমুনা (আইনি দলিল নয়)';

  @override
  String get portfolioBreakdown => 'পোর্টফোলিও বিবরণ';

  @override
  String get enterPinToUnlock => 'আনলক করতে পিন দিন';

  @override
  String get unlock => 'আনলক';

  @override
  String get cancel => 'বাতিল';

  @override
  String get save => 'সংরক্ষণ';

  @override
  String get close => 'বন্ধ করুন';

  @override
  String get themePreset => 'থিম স্টাইল';

  @override
  String get hideFinancialAmounts => 'টাকার পরিমাণ লুকান';

  @override
  String get clearAllLocalData => 'সব লোকাল ডেটা মুছে ফেলুন';

  @override
  String get clearAllLocalDataSubtitle =>
      'সব গ্রাহক, খাতা, পেমেন্ট এবং সংরক্ষিত হিসাব মুছুন';

  @override
  String get clearAllDialogTitle => 'সব লোকাল ডেটা মুছে ফেলবেন?';

  @override
  String get clearAllDialogBody =>
      'এই ডিভাইস থেকে সব গ্রাহক, খাতার হিসাব ও পেমেন্ট স্থায়ীভাবে মুছে যাবে।';

  @override
  String get deleteAll => 'সব মুছুন';

  @override
  String get allLocalDataCleared => 'সব লোকাল ডেটা মুছে ফেলা হয়েছে।';

  @override
  String get restore => 'রিস্টোর';

  @override
  String get backupCopiedShared => 'ব্যাকআপ JSON কপি ও শেয়ার করা হয়েছে।';

  @override
  String get invalidBackupJson => 'অবৈধ ব্যাকআপ JSON ফরম্যাট।';

  @override
  String restoredCountMessage(int customers, int entries) {
    return '$customers জন গ্রাহক ও $entries টি হিসাব রিস্টোর হয়েছে।';
  }

  @override
  String get incorrectPin => 'ভুল পিন';

  @override
  String get offlineStatus => 'অফলাইন';

  @override
  String get recentCustomers => 'সাম্প্রতিক গ্রাহক';

  @override
  String get upcomingReminders => 'আসন্ন পরিশোধের তারিখ';

  @override
  String get givenLabel => 'দেওয়া';

  @override
  String get takenLabel => 'নেওয়া';

  @override
  String get activeLabel => 'সক্রিয়';

  @override
  String get settledLabel => 'নিষ্পত্তি হয়েছে';

  @override
  String get overdueLabel => 'মেয়াদ উত্তীর্ণ';

  @override
  String get dueSoonLabel => 'শীঘ্রই দেয়';

  @override
  String get deleteLabel => 'মুছুন';

  @override
  String get shareLabel => 'শেয়ার';

  @override
  String get doneLabel => 'সম্পন্ন';

  @override
  String get backLabel => 'পিছনে';

  @override
  String get calculationSaved => 'হিসাব সংরক্ষিত হয়েছে।';

  @override
  String get noSavedCalculations => 'এখনো কোনো সংরক্ষিত হিসাব নেই।';

  @override
  String get calculationTitleHint => 'শিরোনাম (যেমন: প্লট অগ্রিম)';

  @override
  String get entriesTab => 'হিসাব';

  @override
  String get customersTab => 'গ্রাহক';

  @override
  String get addEntry => 'হিসাব যোগ করুন';

  @override
  String get addCustomer => 'গ্রাহক যোগ করুন';

  @override
  String get searchHint => 'গ্রাহক, ফোন বা নোট খুঁজুন...';

  @override
  String get newCustomerTitle => 'নতুন গ্রাহক';

  @override
  String get editCustomerTitle => 'গ্রাহক সম্পাদনা';

  @override
  String get fullNameRequired => 'পুরো নাম *';

  @override
  String get phoneNumberLabel => 'ফোন নম্বর';

  @override
  String get addressLabel => 'ঠিকানা';

  @override
  String get notesOptionalLabel => 'নোট (ঐচ্ছিক)';

  @override
  String get newLedgerEntryTitle => 'নতুন খাতার হিসাব';

  @override
  String get customerLabel => 'গ্রাহক';

  @override
  String get ledgerBookLabel => 'খাতার বই (যেমন: ব্যক্তিগত, ব্যবসা)';

  @override
  String get viewAndSettle => 'দেখুন ও নিষ্পত্তি';

  @override
  String get deleteEntryTitle => 'হিসাব মুছবেন?';

  @override
  String get deleteEntryBody => 'এই হিসাব এবং এর সব পেমেন্ট মুছে যাবে।';

  @override
  String get deleteCustomerTitle => 'গ্রাহক মুছবেন?';

  @override
  String deleteCustomerBody(String name) {
    return 'আপনি কি $name-কে মুছে ফেলতে নিশ্চিত?';
  }

  @override
  String get cannotDeleteCustomerWithEntries =>
      'হিসাব থাকা গ্রাহককে মুছে ফেলা যাবে না।';

  @override
  String get partialPayment => 'আংশিক পেমেন্ট';

  @override
  String get fullSettle => 'সম্পূর্ণ নিষ্পত্তি';

  @override
  String get recordPaymentTitle => 'পেমেন্ট লিখুন';

  @override
  String get reviewConfirmPaymentTitle => 'পেমেন্ট যাচাই ও নিশ্চিত করুন';

  @override
  String get paymentAmountLabel => 'পেমেন্টের পরিমাণ (₹)';

  @override
  String get paymentMethodLabel => 'মাধ্যম';

  @override
  String get methodCash => 'নগদ';

  @override
  String get methodUpi => 'ইউপিআই (UPI)';

  @override
  String get methodBankTransfer => 'ব্যাংক ট্রান্সফার';

  @override
  String get allocationRuleLabel => 'সমন্বয় নিয়ম';

  @override
  String get ruleInterestFirst => 'আগে সুদ';

  @override
  String get rulePrincipalFirst => 'আগে আসল';

  @override
  String get ruleProportional => 'আনুপাতিক';

  @override
  String get confirmPayment => 'পেমেন্ট নিশ্চিত করুন';

  @override
  String get reviewLabel => 'যাচাই করুন';

  @override
  String get paymentRecordedTitle => 'পেমেন্ট লেখা হয়েছে';

  @override
  String get shareReceipt => 'রসিদ শেয়ার করুন';

  @override
  String get noPaymentsYet => 'এখনো কোনো পেমেন্ট লেখা হয়নি।';

  @override
  String get deletePaymentTitle => 'পেমেন্ট মুছবেন?';

  @override
  String get csvCopiedShared => 'CSV কপি ও শেয়ার করা হয়েছে।';

  @override
  String get generatePdf => 'PDF তৈরি করুন';

  @override
  String get lenderNameLabel => 'ঋণদাতার নাম';

  @override
  String get borrowerNameLabel => 'ঋণগ্রহীতার নাম';

  @override
  String get interestTermsLabel => 'সুদের শর্তাবলী';

  @override
  String get repaymentTermsLabel => 'পরিশোধের শর্তাবলী';
}
