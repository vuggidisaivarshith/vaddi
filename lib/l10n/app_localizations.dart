import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_as.dart';
import 'app_localizations_bn.dart';
import 'app_localizations_brx.dart';
import 'app_localizations_doi.dart';
import 'app_localizations_en.dart';
import 'app_localizations_gu.dart';
import 'app_localizations_hi.dart';
import 'app_localizations_kn.dart';
import 'app_localizations_kok.dart';
import 'app_localizations_ks.dart';
import 'app_localizations_mai.dart';
import 'app_localizations_ml.dart';
import 'app_localizations_mni.dart';
import 'app_localizations_mr.dart';
import 'app_localizations_ne.dart';
import 'app_localizations_or.dart';
import 'app_localizations_pa.dart';
import 'app_localizations_sa.dart';
import 'app_localizations_sat.dart';
import 'app_localizations_sd.dart';
import 'app_localizations_ta.dart';
import 'app_localizations_te.dart';
import 'app_localizations_ur.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
      : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
    delegate,
    GlobalMaterialLocalizations.delegate,
    GlobalCupertinoLocalizations.delegate,
    GlobalWidgetsLocalizations.delegate,
  ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('as'),
    Locale('bn'),
    Locale('brx'),
    Locale('doi'),
    Locale('en'),
    Locale('gu'),
    Locale('hi'),
    Locale('kn'),
    Locale('kok'),
    Locale('ks'),
    Locale('mai'),
    Locale('ml'),
    Locale('mni'),
    Locale('mr'),
    Locale('ne'),
    Locale('or'),
    Locale('pa'),
    Locale('sa'),
    Locale('sat'),
    Locale('sd'),
    Locale('ta'),
    Locale('te'),
    Locale('ur')
  ];

  /// Application title
  ///
  /// In en, this message translates to:
  /// **'Vaddi Pro'**
  String get appTitle;

  /// No description provided for @navHome.
  ///
  /// In en, this message translates to:
  /// **'Home'**
  String get navHome;

  /// No description provided for @navCalculator.
  ///
  /// In en, this message translates to:
  /// **'Calculator'**
  String get navCalculator;

  /// No description provided for @navLedger.
  ///
  /// In en, this message translates to:
  /// **'Ledger'**
  String get navLedger;

  /// No description provided for @navReports.
  ///
  /// In en, this message translates to:
  /// **'Reports'**
  String get navReports;

  /// No description provided for @navProfile.
  ///
  /// In en, this message translates to:
  /// **'Profile'**
  String get navProfile;

  /// No description provided for @dashboardTitle.
  ///
  /// In en, this message translates to:
  /// **'Financial Summary'**
  String get dashboardTitle;

  /// No description provided for @totalMoneyLent.
  ///
  /// In en, this message translates to:
  /// **'Money Given (Lent)'**
  String get totalMoneyLent;

  /// No description provided for @totalMoneyBorrowed.
  ///
  /// In en, this message translates to:
  /// **'Money Taken (Borrowed)'**
  String get totalMoneyBorrowed;

  /// No description provided for @interestReceivable.
  ///
  /// In en, this message translates to:
  /// **'Interest Receivable'**
  String get interestReceivable;

  /// No description provided for @interestPayable.
  ///
  /// In en, this message translates to:
  /// **'Interest Payable'**
  String get interestPayable;

  /// No description provided for @quickActions.
  ///
  /// In en, this message translates to:
  /// **'Quick Actions'**
  String get quickActions;

  /// No description provided for @openCalculator.
  ///
  /// In en, this message translates to:
  /// **'Interest Calculator'**
  String get openCalculator;

  /// No description provided for @recentActivity.
  ///
  /// In en, this message translates to:
  /// **'Recent Activity'**
  String get recentActivity;

  /// No description provided for @noTransactionsYet.
  ///
  /// In en, this message translates to:
  /// **'No ledger entries yet. Start by calculating interest or adding a record in Phase 3.'**
  String get noTransactionsYet;

  /// No description provided for @calculatorTitle.
  ///
  /// In en, this message translates to:
  /// **'Vaddi Calculator'**
  String get calculatorTitle;

  /// No description provided for @principalAmount.
  ///
  /// In en, this message translates to:
  /// **'Principal Amount (₹)'**
  String get principalAmount;

  /// No description provided for @interestRate.
  ///
  /// In en, this message translates to:
  /// **'Interest Rate'**
  String get interestRate;

  /// No description provided for @rateUnit.
  ///
  /// In en, this message translates to:
  /// **'Rate Unit'**
  String get rateUnit;

  /// No description provided for @ratePer100Month.
  ///
  /// In en, this message translates to:
  /// **'₹ per ₹100 / month'**
  String get ratePer100Month;

  /// No description provided for @rateAnnualPercent.
  ///
  /// In en, this message translates to:
  /// **'% per annum'**
  String get rateAnnualPercent;

  /// No description provided for @rateMonthlyPercent.
  ///
  /// In en, this message translates to:
  /// **'% per month'**
  String get rateMonthlyPercent;

  /// No description provided for @interestType.
  ///
  /// In en, this message translates to:
  /// **'Interest Type'**
  String get interestType;

  /// No description provided for @typeVillageVaddi.
  ///
  /// In en, this message translates to:
  /// **'Village Vaddi'**
  String get typeVillageVaddi;

  /// No description provided for @typeSimple.
  ///
  /// In en, this message translates to:
  /// **'Simple Interest'**
  String get typeSimple;

  /// No description provided for @typeCompound.
  ///
  /// In en, this message translates to:
  /// **'Compound Interest'**
  String get typeCompound;

  /// No description provided for @compoundingFrequency.
  ///
  /// In en, this message translates to:
  /// **'Compounding'**
  String get compoundingFrequency;

  /// No description provided for @freqMonthly.
  ///
  /// In en, this message translates to:
  /// **'Monthly'**
  String get freqMonthly;

  /// No description provided for @freqQuarterly.
  ///
  /// In en, this message translates to:
  /// **'Quarterly'**
  String get freqQuarterly;

  /// No description provided for @freqHalfYearly.
  ///
  /// In en, this message translates to:
  /// **'Half-Yearly'**
  String get freqHalfYearly;

  /// No description provided for @freqYearly.
  ///
  /// In en, this message translates to:
  /// **'Yearly'**
  String get freqYearly;

  /// No description provided for @startDate.
  ///
  /// In en, this message translates to:
  /// **'Start Date'**
  String get startDate;

  /// No description provided for @endDate.
  ///
  /// In en, this message translates to:
  /// **'End Date'**
  String get endDate;

  /// No description provided for @calculate.
  ///
  /// In en, this message translates to:
  /// **'Calculate'**
  String get calculate;

  /// No description provided for @reset.
  ///
  /// In en, this message translates to:
  /// **'Reset'**
  String get reset;

  /// No description provided for @resultSummary.
  ///
  /// In en, this message translates to:
  /// **'Calculation Breakdown'**
  String get resultSummary;

  /// No description provided for @durationLabel.
  ///
  /// In en, this message translates to:
  /// **'Duration'**
  String get durationLabel;

  /// No description provided for @principalLabel.
  ///
  /// In en, this message translates to:
  /// **'Principal'**
  String get principalLabel;

  /// No description provided for @interestAmountLabel.
  ///
  /// In en, this message translates to:
  /// **'Interest Amount'**
  String get interestAmountLabel;

  /// No description provided for @totalPayableLabel.
  ///
  /// In en, this message translates to:
  /// **'Total Payable'**
  String get totalPayableLabel;

  /// No description provided for @effectiveRateLabel.
  ///
  /// In en, this message translates to:
  /// **'Effective Rate'**
  String get effectiveRateLabel;

  /// No description provided for @ledgerPlaceholderTitle.
  ///
  /// In en, this message translates to:
  /// **'Money Ledger'**
  String get ledgerPlaceholderTitle;

  /// No description provided for @ledgerPlaceholderBody.
  ///
  /// In en, this message translates to:
  /// **'Customer accounts, lending/borrowing entries, and offline SQLite storage will be added in Phase 3.'**
  String get ledgerPlaceholderBody;

  /// No description provided for @reportsPlaceholderTitle.
  ///
  /// In en, this message translates to:
  /// **'Reports & Statements'**
  String get reportsPlaceholderTitle;

  /// No description provided for @reportsPlaceholderBody.
  ///
  /// In en, this message translates to:
  /// **'Charts, PDF/CSV statements, and Promissory Note templates will be added in Phase 5.'**
  String get reportsPlaceholderBody;

  /// No description provided for @profileTitle.
  ///
  /// In en, this message translates to:
  /// **'Settings & Profile'**
  String get profileTitle;

  /// No description provided for @languageSetting.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get languageSetting;

  /// No description provided for @themeSetting.
  ///
  /// In en, this message translates to:
  /// **'Appearance'**
  String get themeSetting;

  /// No description provided for @themeSystem.
  ///
  /// In en, this message translates to:
  /// **'System Default'**
  String get themeSystem;

  /// No description provided for @themeLight.
  ///
  /// In en, this message translates to:
  /// **'Light'**
  String get themeLight;

  /// No description provided for @themeDark.
  ///
  /// In en, this message translates to:
  /// **'Dark'**
  String get themeDark;

  /// No description provided for @storageModeTitle.
  ///
  /// In en, this message translates to:
  /// **'Offline-Only Storage'**
  String get storageModeTitle;

  /// No description provided for @storageModeSubtitle.
  ///
  /// In en, this message translates to:
  /// **'All data is stored locally on your device. No account or cloud login required.'**
  String get storageModeSubtitle;

  /// No description provided for @invalidInputError.
  ///
  /// In en, this message translates to:
  /// **'Please enter a valid positive principal and interest rate.'**
  String get invalidInputError;

  /// No description provided for @invalidDateError.
  ///
  /// In en, this message translates to:
  /// **'End date must be on or after start date.'**
  String get invalidDateError;

  /// No description provided for @appPinLock.
  ///
  /// In en, this message translates to:
  /// **'App PIN Lock'**
  String get appPinLock;

  /// No description provided for @pinEnabledSubtitle.
  ///
  /// In en, this message translates to:
  /// **'4-digit PIN is enabled'**
  String get pinEnabledSubtitle;

  /// No description provided for @pinDisabledSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Protect your financial ledger with a 4-digit PIN'**
  String get pinDisabledSubtitle;

  /// No description provided for @setPin.
  ///
  /// In en, this message translates to:
  /// **'Set PIN'**
  String get setPin;

  /// No description provided for @disablePin.
  ///
  /// In en, this message translates to:
  /// **'Disable'**
  String get disablePin;

  /// No description provided for @lockAppNow.
  ///
  /// In en, this message translates to:
  /// **'Lock App Now'**
  String get lockAppNow;

  /// No description provided for @exportBackupTitle.
  ///
  /// In en, this message translates to:
  /// **'Export Local Backup (JSON)'**
  String get exportBackupTitle;

  /// No description provided for @exportBackupSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Copy or share your complete offline database'**
  String get exportBackupSubtitle;

  /// No description provided for @restoreBackupTitle.
  ///
  /// In en, this message translates to:
  /// **'Restore from Backup (JSON)'**
  String get restoreBackupTitle;

  /// No description provided for @restoreBackupSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Paste a previously exported Vaddi Pro JSON backup'**
  String get restoreBackupSubtitle;

  /// No description provided for @privacyNoticeTitle.
  ///
  /// In en, this message translates to:
  /// **'Privacy & Legal Notice'**
  String get privacyNoticeTitle;

  /// No description provided for @privacyNoticeSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Vaddi Pro is an offline personal record-keeping & calculator tool. No personal financial data leaves your device.'**
  String get privacyNoticeSubtitle;

  /// No description provided for @saveCalculation.
  ///
  /// In en, this message translates to:
  /// **'Save Calculation'**
  String get saveCalculation;

  /// No description provided for @savedCalculations.
  ///
  /// In en, this message translates to:
  /// **'Saved Calculations'**
  String get savedCalculations;

  /// No description provided for @exportPdfTitle.
  ///
  /// In en, this message translates to:
  /// **'Export Ledger Statement (PDF)'**
  String get exportPdfTitle;

  /// No description provided for @exportPdfSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Print or save complete customer & balance summary'**
  String get exportPdfSubtitle;

  /// No description provided for @exportCsvTitle.
  ///
  /// In en, this message translates to:
  /// **'Export Ledger (CSV)'**
  String get exportCsvTitle;

  /// No description provided for @exportCsvSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Share or copy spreadsheet-ready CSV data'**
  String get exportCsvSubtitle;

  /// No description provided for @promissoryNoteTitle.
  ///
  /// In en, this message translates to:
  /// **'Promissory Note (Template PDF)'**
  String get promissoryNoteTitle;

  /// No description provided for @promissoryNoteSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Generate printable agreement template (non-legal)'**
  String get promissoryNoteSubtitle;

  /// No description provided for @portfolioBreakdown.
  ///
  /// In en, this message translates to:
  /// **'Portfolio Breakdown'**
  String get portfolioBreakdown;

  /// No description provided for @enterPinToUnlock.
  ///
  /// In en, this message translates to:
  /// **'Enter PIN to Unlock'**
  String get enterPinToUnlock;

  /// No description provided for @unlock.
  ///
  /// In en, this message translates to:
  /// **'Unlock'**
  String get unlock;

  /// No description provided for @cancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get cancel;

  /// No description provided for @save.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get save;

  /// No description provided for @close.
  ///
  /// In en, this message translates to:
  /// **'Close'**
  String get close;

  /// No description provided for @themePreset.
  ///
  /// In en, this message translates to:
  /// **'Theme Preset'**
  String get themePreset;

  /// No description provided for @hideFinancialAmounts.
  ///
  /// In en, this message translates to:
  /// **'Hide Financial Amounts'**
  String get hideFinancialAmounts;

  /// No description provided for @clearAllLocalData.
  ///
  /// In en, this message translates to:
  /// **'Clear All Local Data'**
  String get clearAllLocalData;

  /// No description provided for @clearAllLocalDataSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Delete all customers, entries, payments, logs, and saved calculations'**
  String get clearAllLocalDataSubtitle;

  /// No description provided for @clearAllDialogTitle.
  ///
  /// In en, this message translates to:
  /// **'Clear All Local Data?'**
  String get clearAllDialogTitle;

  /// No description provided for @clearAllDialogBody.
  ///
  /// In en, this message translates to:
  /// **'This will permanently delete all customers, ledger entries, payments, audit logs, and saved calculations from this device.'**
  String get clearAllDialogBody;

  /// No description provided for @deleteAll.
  ///
  /// In en, this message translates to:
  /// **'Delete All'**
  String get deleteAll;

  /// No description provided for @allLocalDataCleared.
  ///
  /// In en, this message translates to:
  /// **'All local ledger data cleared.'**
  String get allLocalDataCleared;

  /// No description provided for @restore.
  ///
  /// In en, this message translates to:
  /// **'Restore'**
  String get restore;

  /// No description provided for @backupCopiedShared.
  ///
  /// In en, this message translates to:
  /// **'Backup JSON copied & shared.'**
  String get backupCopiedShared;

  /// No description provided for @invalidBackupJson.
  ///
  /// In en, this message translates to:
  /// **'Invalid backup JSON format.'**
  String get invalidBackupJson;

  /// No description provided for @restoredCountMessage.
  ///
  /// In en, this message translates to:
  /// **'Restored {customers} customers and {entries} entries.'**
  String restoredCountMessage(int customers, int entries);

  /// No description provided for @incorrectPin.
  ///
  /// In en, this message translates to:
  /// **'Incorrect PIN'**
  String get incorrectPin;

  /// No description provided for @offlineStatus.
  ///
  /// In en, this message translates to:
  /// **'Offline'**
  String get offlineStatus;

  /// No description provided for @recentCustomers.
  ///
  /// In en, this message translates to:
  /// **'Recent Customers'**
  String get recentCustomers;

  /// No description provided for @upcomingReminders.
  ///
  /// In en, this message translates to:
  /// **'Upcoming Reminders'**
  String get upcomingReminders;

  /// No description provided for @givenLabel.
  ///
  /// In en, this message translates to:
  /// **'Given'**
  String get givenLabel;

  /// No description provided for @takenLabel.
  ///
  /// In en, this message translates to:
  /// **'Taken'**
  String get takenLabel;

  /// No description provided for @activeLabel.
  ///
  /// In en, this message translates to:
  /// **'Active'**
  String get activeLabel;

  /// No description provided for @settledLabel.
  ///
  /// In en, this message translates to:
  /// **'Settled'**
  String get settledLabel;

  /// No description provided for @overdueLabel.
  ///
  /// In en, this message translates to:
  /// **'Overdue'**
  String get overdueLabel;

  /// No description provided for @dueSoonLabel.
  ///
  /// In en, this message translates to:
  /// **'Due Soon'**
  String get dueSoonLabel;

  /// No description provided for @deleteLabel.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get deleteLabel;

  /// No description provided for @shareLabel.
  ///
  /// In en, this message translates to:
  /// **'Share'**
  String get shareLabel;

  /// No description provided for @doneLabel.
  ///
  /// In en, this message translates to:
  /// **'Done'**
  String get doneLabel;

  /// No description provided for @backLabel.
  ///
  /// In en, this message translates to:
  /// **'Back'**
  String get backLabel;

  /// No description provided for @calculationSaved.
  ///
  /// In en, this message translates to:
  /// **'Calculation saved.'**
  String get calculationSaved;

  /// No description provided for @noSavedCalculations.
  ///
  /// In en, this message translates to:
  /// **'No saved calculations yet.'**
  String get noSavedCalculations;

  /// No description provided for @calculationTitleHint.
  ///
  /// In en, this message translates to:
  /// **'Title (e.g. Plot Advance)'**
  String get calculationTitleHint;

  /// No description provided for @entriesTab.
  ///
  /// In en, this message translates to:
  /// **'Entries'**
  String get entriesTab;

  /// No description provided for @customersTab.
  ///
  /// In en, this message translates to:
  /// **'Customers'**
  String get customersTab;

  /// No description provided for @addEntry.
  ///
  /// In en, this message translates to:
  /// **'Add Entry'**
  String get addEntry;

  /// No description provided for @addCustomer.
  ///
  /// In en, this message translates to:
  /// **'Add Customer'**
  String get addCustomer;

  /// No description provided for @searchHint.
  ///
  /// In en, this message translates to:
  /// **'Search customer, phone, or notes...'**
  String get searchHint;

  /// No description provided for @newCustomerTitle.
  ///
  /// In en, this message translates to:
  /// **'New Customer'**
  String get newCustomerTitle;

  /// No description provided for @editCustomerTitle.
  ///
  /// In en, this message translates to:
  /// **'Edit Customer'**
  String get editCustomerTitle;

  /// No description provided for @fullNameRequired.
  ///
  /// In en, this message translates to:
  /// **'Full Name *'**
  String get fullNameRequired;

  /// No description provided for @phoneNumberLabel.
  ///
  /// In en, this message translates to:
  /// **'Phone Number'**
  String get phoneNumberLabel;

  /// No description provided for @addressLabel.
  ///
  /// In en, this message translates to:
  /// **'Address'**
  String get addressLabel;

  /// No description provided for @notesOptionalLabel.
  ///
  /// In en, this message translates to:
  /// **'Notes (optional)'**
  String get notesOptionalLabel;

  /// No description provided for @newLedgerEntryTitle.
  ///
  /// In en, this message translates to:
  /// **'New Ledger Entry'**
  String get newLedgerEntryTitle;

  /// No description provided for @customerLabel.
  ///
  /// In en, this message translates to:
  /// **'Customer'**
  String get customerLabel;

  /// No description provided for @ledgerBookLabel.
  ///
  /// In en, this message translates to:
  /// **'Ledger Book (e.g. Personal, Business)'**
  String get ledgerBookLabel;

  /// No description provided for @viewAndSettle.
  ///
  /// In en, this message translates to:
  /// **'View & Settle'**
  String get viewAndSettle;

  /// No description provided for @deleteEntryTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete Entry?'**
  String get deleteEntryTitle;

  /// No description provided for @deleteEntryBody.
  ///
  /// In en, this message translates to:
  /// **'This will delete this ledger entry and all its recorded payments.'**
  String get deleteEntryBody;

  /// No description provided for @deleteCustomerTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete Customer?'**
  String get deleteCustomerTitle;

  /// No description provided for @deleteCustomerBody.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to delete {name}?'**
  String deleteCustomerBody(String name);

  /// No description provided for @cannotDeleteCustomerWithEntries.
  ///
  /// In en, this message translates to:
  /// **'Cannot delete customer with existing ledger entries.'**
  String get cannotDeleteCustomerWithEntries;

  /// No description provided for @partialPayment.
  ///
  /// In en, this message translates to:
  /// **'Partial Payment'**
  String get partialPayment;

  /// No description provided for @fullSettle.
  ///
  /// In en, this message translates to:
  /// **'Full Settle'**
  String get fullSettle;

  /// No description provided for @recordPaymentTitle.
  ///
  /// In en, this message translates to:
  /// **'Record Payment'**
  String get recordPaymentTitle;

  /// No description provided for @reviewConfirmPaymentTitle.
  ///
  /// In en, this message translates to:
  /// **'Review & Confirm Payment'**
  String get reviewConfirmPaymentTitle;

  /// No description provided for @paymentAmountLabel.
  ///
  /// In en, this message translates to:
  /// **'Payment Amount (₹)'**
  String get paymentAmountLabel;

  /// No description provided for @paymentMethodLabel.
  ///
  /// In en, this message translates to:
  /// **'Method'**
  String get paymentMethodLabel;

  /// No description provided for @methodCash.
  ///
  /// In en, this message translates to:
  /// **'Cash'**
  String get methodCash;

  /// No description provided for @methodUpi.
  ///
  /// In en, this message translates to:
  /// **'UPI'**
  String get methodUpi;

  /// No description provided for @methodBankTransfer.
  ///
  /// In en, this message translates to:
  /// **'Bank Transfer'**
  String get methodBankTransfer;

  /// No description provided for @allocationRuleLabel.
  ///
  /// In en, this message translates to:
  /// **'Allocation Rule'**
  String get allocationRuleLabel;

  /// No description provided for @ruleInterestFirst.
  ///
  /// In en, this message translates to:
  /// **'Interest First'**
  String get ruleInterestFirst;

  /// No description provided for @rulePrincipalFirst.
  ///
  /// In en, this message translates to:
  /// **'Principal First'**
  String get rulePrincipalFirst;

  /// No description provided for @ruleProportional.
  ///
  /// In en, this message translates to:
  /// **'Proportional'**
  String get ruleProportional;

  /// No description provided for @confirmPayment.
  ///
  /// In en, this message translates to:
  /// **'Confirm Payment'**
  String get confirmPayment;

  /// No description provided for @reviewLabel.
  ///
  /// In en, this message translates to:
  /// **'Review'**
  String get reviewLabel;

  /// No description provided for @paymentRecordedTitle.
  ///
  /// In en, this message translates to:
  /// **'Payment Recorded'**
  String get paymentRecordedTitle;

  /// No description provided for @shareReceipt.
  ///
  /// In en, this message translates to:
  /// **'Share Receipt'**
  String get shareReceipt;

  /// No description provided for @noPaymentsYet.
  ///
  /// In en, this message translates to:
  /// **'No payments recorded yet.'**
  String get noPaymentsYet;

  /// No description provided for @deletePaymentTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete Payment?'**
  String get deletePaymentTitle;

  /// No description provided for @csvCopiedShared.
  ///
  /// In en, this message translates to:
  /// **'CSV copied to clipboard & shared.'**
  String get csvCopiedShared;

  /// No description provided for @generatePdf.
  ///
  /// In en, this message translates to:
  /// **'Generate PDF'**
  String get generatePdf;

  /// No description provided for @lenderNameLabel.
  ///
  /// In en, this message translates to:
  /// **'Lender Name'**
  String get lenderNameLabel;

  /// No description provided for @borrowerNameLabel.
  ///
  /// In en, this message translates to:
  /// **'Borrower Name'**
  String get borrowerNameLabel;

  /// No description provided for @interestTermsLabel.
  ///
  /// In en, this message translates to:
  /// **'Interest Terms'**
  String get interestTermsLabel;

  /// No description provided for @repaymentTermsLabel.
  ///
  /// In en, this message translates to:
  /// **'Repayment Terms'**
  String get repaymentTermsLabel;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) => <String>[
        'as',
        'bn',
        'brx',
        'doi',
        'en',
        'gu',
        'hi',
        'kn',
        'kok',
        'ks',
        'mai',
        'ml',
        'mni',
        'mr',
        'ne',
        'or',
        'pa',
        'sa',
        'sat',
        'sd',
        'ta',
        'te',
        'ur'
      ].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'as':
      return AppLocalizationsAs();
    case 'bn':
      return AppLocalizationsBn();
    case 'brx':
      return AppLocalizationsBrx();
    case 'doi':
      return AppLocalizationsDoi();
    case 'en':
      return AppLocalizationsEn();
    case 'gu':
      return AppLocalizationsGu();
    case 'hi':
      return AppLocalizationsHi();
    case 'kn':
      return AppLocalizationsKn();
    case 'kok':
      return AppLocalizationsKok();
    case 'ks':
      return AppLocalizationsKs();
    case 'mai':
      return AppLocalizationsMai();
    case 'ml':
      return AppLocalizationsMl();
    case 'mni':
      return AppLocalizationsMni();
    case 'mr':
      return AppLocalizationsMr();
    case 'ne':
      return AppLocalizationsNe();
    case 'or':
      return AppLocalizationsOr();
    case 'pa':
      return AppLocalizationsPa();
    case 'sa':
      return AppLocalizationsSa();
    case 'sat':
      return AppLocalizationsSat();
    case 'sd':
      return AppLocalizationsSd();
    case 'ta':
      return AppLocalizationsTa();
    case 'te':
      return AppLocalizationsTe();
    case 'ur':
      return AppLocalizationsUr();
  }

  throw FlutterError(
      'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
      'an issue with the localizations generation tool. Please file an issue '
      'on GitHub with a reproducible sample app and the gen-l10n configuration '
      'that was used.');
}
