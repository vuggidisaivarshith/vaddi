// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Panjabi Punjabi (`pa`).
class AppLocalizationsPa extends AppLocalizations {
  AppLocalizationsPa([String locale = 'pa']) : super(locale);

  @override
  String get appTitle => 'Vaddi Pro';

  @override
  String get navHome => 'Home';

  @override
  String get navCalculator => 'Calculator';

  @override
  String get navLedger => 'Ledger';

  @override
  String get navReports => 'Reports';

  @override
  String get navProfile => 'Profile';

  @override
  String get dashboardTitle => 'Financial Summary';

  @override
  String get totalMoneyLent => 'Money Given (Lent)';

  @override
  String get totalMoneyBorrowed => 'Money Taken (Borrowed)';

  @override
  String get interestReceivable => 'Interest Receivable';

  @override
  String get interestPayable => 'Interest Payable';

  @override
  String get quickActions => 'Quick Actions';

  @override
  String get openCalculator => 'Interest Calculator';

  @override
  String get recentActivity => 'Recent Activity';

  @override
  String get noTransactionsYet =>
      'No ledger entries yet. Start by calculating interest or adding a record in Phase 3.';

  @override
  String get calculatorTitle => 'Vaddi Calculator';

  @override
  String get principalAmount => 'Principal Amount (₹)';

  @override
  String get interestRate => 'Interest Rate';

  @override
  String get rateUnit => 'Rate Unit';

  @override
  String get ratePer100Month => '₹ per ₹100 / month';

  @override
  String get rateAnnualPercent => '% per annum';

  @override
  String get rateMonthlyPercent => '% per month';

  @override
  String get interestType => 'Interest Type';

  @override
  String get typeVillageVaddi => 'Village Vaddi';

  @override
  String get typeSimple => 'Simple Interest';

  @override
  String get typeCompound => 'Compound Interest';

  @override
  String get compoundingFrequency => 'Compounding';

  @override
  String get freqMonthly => 'Monthly';

  @override
  String get freqQuarterly => 'Quarterly';

  @override
  String get freqHalfYearly => 'Half-Yearly';

  @override
  String get freqYearly => 'Yearly';

  @override
  String get startDate => 'Start Date';

  @override
  String get endDate => 'End Date';

  @override
  String get calculate => 'Calculate';

  @override
  String get reset => 'Reset';

  @override
  String get resultSummary => 'Calculation Breakdown';

  @override
  String get durationLabel => 'Duration';

  @override
  String get principalLabel => 'Principal';

  @override
  String get interestAmountLabel => 'Interest Amount';

  @override
  String get totalPayableLabel => 'Total Payable';

  @override
  String get effectiveRateLabel => 'Effective Rate';

  @override
  String get ledgerPlaceholderTitle => 'Money Ledger';

  @override
  String get ledgerPlaceholderBody =>
      'Customer accounts, lending/borrowing entries, and offline SQLite storage will be added in Phase 3.';

  @override
  String get reportsPlaceholderTitle => 'Reports & Statements';

  @override
  String get reportsPlaceholderBody =>
      'Charts, PDF/CSV statements, and Promissory Note templates will be added in Phase 5.';

  @override
  String get profileTitle => 'Settings & Profile';

  @override
  String get languageSetting => 'Language';

  @override
  String get themeSetting => 'Appearance';

  @override
  String get themeSystem => 'System Default';

  @override
  String get themeLight => 'Light';

  @override
  String get themeDark => 'Dark';

  @override
  String get storageModeTitle => 'Offline-Only Storage';

  @override
  String get storageModeSubtitle =>
      'All data is stored locally on your device. No account or cloud login required.';

  @override
  String get invalidInputError =>
      'Please enter a valid positive principal and interest rate.';

  @override
  String get invalidDateError => 'End date must be on or after start date.';

  @override
  String get appPinLock => 'App PIN Lock';

  @override
  String get pinEnabledSubtitle => '4-digit PIN is enabled';

  @override
  String get pinDisabledSubtitle =>
      'Protect your financial ledger with a 4-digit PIN';

  @override
  String get setPin => 'Set PIN';

  @override
  String get disablePin => 'Disable';

  @override
  String get lockAppNow => 'Lock App Now';

  @override
  String get exportBackupTitle => 'Export Local Backup (JSON)';

  @override
  String get exportBackupSubtitle =>
      'Copy or share your complete offline database';

  @override
  String get restoreBackupTitle => 'Restore from Backup (JSON)';

  @override
  String get restoreBackupSubtitle =>
      'Paste a previously exported Vaddi Pro JSON backup';

  @override
  String get privacyNoticeTitle => 'Privacy & Legal Notice';

  @override
  String get privacyNoticeSubtitle =>
      'Vaddi Pro is an offline personal record-keeping & calculator tool. No personal financial data leaves your device.';

  @override
  String get saveCalculation => 'Save Calculation';

  @override
  String get savedCalculations => 'Saved Calculations';

  @override
  String get exportPdfTitle => 'Export Ledger Statement (PDF)';

  @override
  String get exportPdfSubtitle =>
      'Print or save complete customer & balance summary';

  @override
  String get exportCsvTitle => 'Export Ledger (CSV)';

  @override
  String get exportCsvSubtitle => 'Share or copy spreadsheet-ready CSV data';

  @override
  String get promissoryNoteTitle => 'Promissory Note (Template PDF)';

  @override
  String get promissoryNoteSubtitle =>
      'Generate printable agreement template (non-legal)';

  @override
  String get portfolioBreakdown => 'Portfolio Breakdown';

  @override
  String get enterPinToUnlock => 'Enter PIN to Unlock';

  @override
  String get unlock => 'Unlock';

  @override
  String get cancel => 'Cancel';

  @override
  String get save => 'Save';

  @override
  String get close => 'Close';
}
