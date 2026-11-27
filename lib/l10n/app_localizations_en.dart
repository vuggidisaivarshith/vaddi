// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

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

  @override
  String get themePreset => 'Theme Preset';

  @override
  String get hideFinancialAmounts => 'Hide Financial Amounts';

  @override
  String get clearAllLocalData => 'Clear All Local Data';

  @override
  String get clearAllLocalDataSubtitle =>
      'Delete all customers, entries, payments, logs, and saved calculations';

  @override
  String get clearAllDialogTitle => 'Clear All Local Data?';

  @override
  String get clearAllDialogBody =>
      'This will permanently delete all customers, ledger entries, payments, audit logs, and saved calculations from this device.';

  @override
  String get deleteAll => 'Delete All';

  @override
  String get allLocalDataCleared => 'All local ledger data cleared.';

  @override
  String get restore => 'Restore';

  @override
  String get backupCopiedShared => 'Backup JSON copied & shared.';

  @override
  String get invalidBackupJson => 'Invalid backup JSON format.';

  @override
  String restoredCountMessage(int customers, int entries) {
    return 'Restored $customers customers and $entries entries.';
  }

  @override
  String get incorrectPin => 'Incorrect PIN';

  @override
  String get offlineStatus => 'Offline';

  @override
  String get recentCustomers => 'Recent Customers';

  @override
  String get upcomingReminders => 'Upcoming Reminders';

  @override
  String get givenLabel => 'Given';

  @override
  String get takenLabel => 'Taken';

  @override
  String get activeLabel => 'Active';

  @override
  String get settledLabel => 'Settled';

  @override
  String get overdueLabel => 'Overdue';

  @override
  String get dueSoonLabel => 'Due Soon';

  @override
  String get deleteLabel => 'Delete';

  @override
  String get shareLabel => 'Share';

  @override
  String get doneLabel => 'Done';

  @override
  String get backLabel => 'Back';

  @override
  String get calculationSaved => 'Calculation saved.';

  @override
  String get noSavedCalculations => 'No saved calculations yet.';

  @override
  String get calculationTitleHint => 'Title (e.g. Plot Advance)';

  @override
  String get entriesTab => 'Entries';

  @override
  String get customersTab => 'Customers';

  @override
  String get addEntry => 'Add Entry';

  @override
  String get addCustomer => 'Add Customer';

  @override
  String get searchHint => 'Search customer, phone, or notes...';

  @override
  String get newCustomerTitle => 'New Customer';

  @override
  String get editCustomerTitle => 'Edit Customer';

  @override
  String get fullNameRequired => 'Full Name *';

  @override
  String get phoneNumberLabel => 'Phone Number';

  @override
  String get addressLabel => 'Address';

  @override
  String get notesOptionalLabel => 'Notes (optional)';

  @override
  String get newLedgerEntryTitle => 'New Ledger Entry';

  @override
  String get customerLabel => 'Customer';

  @override
  String get ledgerBookLabel => 'Ledger Book (e.g. Personal, Business)';

  @override
  String get viewAndSettle => 'View & Settle';

  @override
  String get deleteEntryTitle => 'Delete Entry?';

  @override
  String get deleteEntryBody =>
      'This will delete this ledger entry and all its recorded payments.';

  @override
  String get deleteCustomerTitle => 'Delete Customer?';

  @override
  String deleteCustomerBody(String name) {
    return 'Are you sure you want to delete $name?';
  }

  @override
  String get cannotDeleteCustomerWithEntries =>
      'Cannot delete customer with existing ledger entries.';

  @override
  String get partialPayment => 'Partial Payment';

  @override
  String get fullSettle => 'Full Settle';

  @override
  String get recordPaymentTitle => 'Record Payment';

  @override
  String get reviewConfirmPaymentTitle => 'Review & Confirm Payment';

  @override
  String get paymentAmountLabel => 'Payment Amount (₹)';

  @override
  String get paymentMethodLabel => 'Method';

  @override
  String get methodCash => 'Cash';

  @override
  String get methodUpi => 'UPI';

  @override
  String get methodBankTransfer => 'Bank Transfer';

  @override
  String get allocationRuleLabel => 'Allocation Rule';

  @override
  String get ruleInterestFirst => 'Interest First';

  @override
  String get rulePrincipalFirst => 'Principal First';

  @override
  String get ruleProportional => 'Proportional';

  @override
  String get confirmPayment => 'Confirm Payment';

  @override
  String get reviewLabel => 'Review';

  @override
  String get paymentRecordedTitle => 'Payment Recorded';

  @override
  String get shareReceipt => 'Share Receipt';

  @override
  String get noPaymentsYet => 'No payments recorded yet.';

  @override
  String get deletePaymentTitle => 'Delete Payment?';

  @override
  String get csvCopiedShared => 'CSV copied to clipboard & shared.';

  @override
  String get generatePdf => 'Generate PDF';

  @override
  String get lenderNameLabel => 'Lender Name';

  @override
  String get borrowerNameLabel => 'Borrower Name';

  @override
  String get interestTermsLabel => 'Interest Terms';

  @override
  String get repaymentTermsLabel => 'Repayment Terms';
}
