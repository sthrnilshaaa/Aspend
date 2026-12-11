import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_ar.dart';
import 'app_localizations_de.dart';
import 'app_localizations_en.dart';
import 'app_localizations_es.dart';
import 'app_localizations_fa.dart';
import 'app_localizations_fr.dart';
import 'app_localizations_hi.dart';
import 'app_localizations_ja.dart';
import 'app_localizations_pt.dart';
import 'app_localizations_ru.dart';
import 'app_localizations_zh.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'generated/app_localizations.dart';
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
    Locale('ar'),
    Locale('de'),
    Locale('en'),
    Locale('es'),
    Locale('fa'),
    Locale('fr'),
    Locale('hi'),
    Locale('ja'),
    Locale('pt'),
    Locale('ru'),
    Locale('zh')
  ];

  /// No description provided for @appName.
  ///
  /// In en, this message translates to:
  /// **'Aspends'**
  String get appName;

  /// No description provided for @appTagline.
  ///
  /// In en, this message translates to:
  /// **'Smart spending, simplified.'**
  String get appTagline;

  /// No description provided for @totalBalance.
  ///
  /// In en, this message translates to:
  /// **'Total Balance'**
  String get totalBalance;

  /// No description provided for @income.
  ///
  /// In en, this message translates to:
  /// **'Income'**
  String get income;

  /// No description provided for @expense.
  ///
  /// In en, this message translates to:
  /// **'Expense'**
  String get expense;

  /// No description provided for @monthlyBudget.
  ///
  /// In en, this message translates to:
  /// **'Monthly Budget'**
  String get monthlyBudget;

  /// No description provided for @transactions.
  ///
  /// In en, this message translates to:
  /// **'Transactions'**
  String get transactions;

  /// No description provided for @recentTransactions.
  ///
  /// In en, this message translates to:
  /// **'Recent Transactions'**
  String get recentTransactions;

  /// No description provided for @seeAll.
  ///
  /// In en, this message translates to:
  /// **'See All'**
  String get seeAll;

  /// No description provided for @settings.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get settings;

  /// No description provided for @language.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get language;

  /// No description provided for @theme.
  ///
  /// In en, this message translates to:
  /// **'Theme'**
  String get theme;

  /// No description provided for @darkMode.
  ///
  /// In en, this message translates to:
  /// **'Dark Mode'**
  String get darkMode;

  /// No description provided for @lightMode.
  ///
  /// In en, this message translates to:
  /// **'Light Mode'**
  String get lightMode;

  /// No description provided for @systemDefault.
  ///
  /// In en, this message translates to:
  /// **'System Default'**
  String get systemDefault;

  /// No description provided for @adaptiveColor.
  ///
  /// In en, this message translates to:
  /// **'Adaptive Color'**
  String get adaptiveColor;

  /// No description provided for @customColor.
  ///
  /// In en, this message translates to:
  /// **'Custom Color'**
  String get customColor;

  /// No description provided for @backup.
  ///
  /// In en, this message translates to:
  /// **'Backup & Restore'**
  String get backup;

  /// No description provided for @export.
  ///
  /// In en, this message translates to:
  /// **'Export Data'**
  String get export;

  /// No description provided for @import.
  ///
  /// In en, this message translates to:
  /// **'Import Data'**
  String get import;

  /// No description provided for @privacyPolicy.
  ///
  /// In en, this message translates to:
  /// **'Privacy Policy'**
  String get privacyPolicy;

  /// No description provided for @telegramSupport.
  ///
  /// In en, this message translates to:
  /// **'Telegram Support'**
  String get telegramSupport;

  /// No description provided for @addTransaction.
  ///
  /// In en, this message translates to:
  /// **'Add Transaction'**
  String get addTransaction;

  /// No description provided for @editTransaction.
  ///
  /// In en, this message translates to:
  /// **'Edit Transaction'**
  String get editTransaction;

  /// No description provided for @deleteTransaction.
  ///
  /// In en, this message translates to:
  /// **'Delete Transaction'**
  String get deleteTransaction;

  /// No description provided for @amount.
  ///
  /// In en, this message translates to:
  /// **'Amount'**
  String get amount;

  /// No description provided for @category.
  ///
  /// In en, this message translates to:
  /// **'Category'**
  String get category;

  /// No description provided for @account.
  ///
  /// In en, this message translates to:
  /// **'Account'**
  String get account;

  /// No description provided for @date.
  ///
  /// In en, this message translates to:
  /// **'Date'**
  String get date;

  /// No description provided for @note.
  ///
  /// In en, this message translates to:
  /// **'Note (Optional)'**
  String get note;

  /// No description provided for @save.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get save;

  /// No description provided for @cancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get cancel;

  /// No description provided for @delete.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get delete;

  /// No description provided for @search.
  ///
  /// In en, this message translates to:
  /// **'Search transactions...'**
  String get search;

  /// No description provided for @noTransactions.
  ///
  /// In en, this message translates to:
  /// **'No transactions found'**
  String get noTransactions;

  /// No description provided for @voiceInput.
  ///
  /// In en, this message translates to:
  /// **'Voice Input'**
  String get voiceInput;

  /// No description provided for @speechUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Speech recognition unavailable'**
  String get speechUnavailable;

  /// No description provided for @microPermissionDenied.
  ///
  /// In en, this message translates to:
  /// **'Microphone permission denied'**
  String get microPermissionDenied;

  /// No description provided for @microPermissionTitle.
  ///
  /// In en, this message translates to:
  /// **'Microphone Access Required'**
  String get microPermissionTitle;

  /// No description provided for @microPermissionDesc.
  ///
  /// In en, this message translates to:
  /// **'Aspends requires microphone access to let you input transaction details via voice commands. Your voice inputs are parsed completely offline on your device and are never uploaded or shared.'**
  String get microPermissionDesc;

  /// No description provided for @microPermissionGrant.
  ///
  /// In en, this message translates to:
  /// **'Enable Voice'**
  String get microPermissionGrant;

  /// No description provided for @appearance.
  ///
  /// In en, this message translates to:
  /// **'Appearance'**
  String get appearance;

  /// No description provided for @security.
  ///
  /// In en, this message translates to:
  /// **'Security'**
  String get security;

  /// No description provided for @autoDetection.
  ///
  /// In en, this message translates to:
  /// **'Auto Transaction Detection'**
  String get autoDetection;

  /// No description provided for @backupExport.
  ///
  /// In en, this message translates to:
  /// **'Backup & Export'**
  String get backupExport;

  /// No description provided for @dataManagement.
  ///
  /// In en, this message translates to:
  /// **'Data Management'**
  String get dataManagement;

  /// No description provided for @budgetingBalance.
  ///
  /// In en, this message translates to:
  /// **'Budgeting & Balance'**
  String get budgetingBalance;

  /// No description provided for @customDropdowns.
  ///
  /// In en, this message translates to:
  /// **'Custom Dropdown Items'**
  String get customDropdowns;

  /// No description provided for @appInformation.
  ///
  /// In en, this message translates to:
  /// **'App Information'**
  String get appInformation;

  /// No description provided for @developedBy.
  ///
  /// In en, this message translates to:
  /// **'Developed with ❤️ by Sthrnilshaa'**
  String get developedBy;

  /// No description provided for @chooseTheme.
  ///
  /// In en, this message translates to:
  /// **'Choose your preferred theme'**
  String get chooseTheme;

  /// No description provided for @appLock.
  ///
  /// In en, this message translates to:
  /// **'App Lock'**
  String get appLock;

  /// No description provided for @appLockDesc.
  ///
  /// In en, this message translates to:
  /// **'Require device authentication to open app'**
  String get appLockDesc;

  /// No description provided for @upiId.
  ///
  /// In en, this message translates to:
  /// **'UPI ID'**
  String get upiId;

  /// No description provided for @upiIdDesc.
  ///
  /// In en, this message translates to:
  /// **'Set your UPI ID for money requests'**
  String get upiIdDesc;

  /// No description provided for @upiName.
  ///
  /// In en, this message translates to:
  /// **'Display Name'**
  String get upiName;

  /// No description provided for @upiNameDesc.
  ///
  /// In en, this message translates to:
  /// **'Optional: Name shown in UPI request'**
  String get upiNameDesc;

  /// No description provided for @personUpiIdHelp.
  ///
  /// In en, this message translates to:
  /// **'UPI is India\'s instant payment network (format: name@bank). This field only appears while your app currency is set to Indian Rupee (₹).'**
  String get personUpiIdHelp;

  /// No description provided for @analytics.
  ///
  /// In en, this message translates to:
  /// **'Analytics'**
  String get analytics;

  /// No description provided for @people.
  ///
  /// In en, this message translates to:
  /// **'Peoples'**
  String get people;

  /// No description provided for @charts.
  ///
  /// In en, this message translates to:
  /// **'Charts'**
  String get charts;

  /// No description provided for @sortBy.
  ///
  /// In en, this message translates to:
  /// **'Sort By'**
  String get sortBy;

  /// No description provided for @holdToRecord.
  ///
  /// In en, this message translates to:
  /// **'Hold to record transaction'**
  String get holdToRecord;

  /// No description provided for @couldNotFindAmount.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t find amount. Try: \'Spent 500 on Food\''**
  String get couldNotFindAmount;

  /// No description provided for @savedAmount.
  ///
  /// In en, this message translates to:
  /// **'Saved {amount} for {category}'**
  String savedAmount(String amount, String category);

  /// No description provided for @logsDeleted.
  ///
  /// In en, this message translates to:
  /// **'Deleted {count} logs'**
  String logsDeleted(int count);

  /// No description provided for @patternsIgnored.
  ///
  /// In en, this message translates to:
  /// **'Permanently ignored {count} patterns'**
  String patternsIgnored(int count);

  /// No description provided for @transactionsCount.
  ///
  /// In en, this message translates to:
  /// **'{count} transactions'**
  String transactionsCount(int count);

  /// No description provided for @recheckComplete.
  ///
  /// In en, this message translates to:
  /// **'Recheck complete'**
  String get recheckComplete;

  /// No description provided for @aboutApp.
  ///
  /// In en, this message translates to:
  /// **'About Aspends'**
  String get aboutApp;

  /// No description provided for @developerDesigner.
  ///
  /// In en, this message translates to:
  /// **'Developer & Designer'**
  String get developerDesigner;

  /// No description provided for @leadDesigner.
  ///
  /// In en, this message translates to:
  /// **'Lead Designer'**
  String get leadDesigner;

  /// No description provided for @developer.
  ///
  /// In en, this message translates to:
  /// **'Developer'**
  String get developer;

  /// No description provided for @supportLegal.
  ///
  /// In en, this message translates to:
  /// **'Support & Legal'**
  String get supportLegal;

  /// No description provided for @privacyPolicyDesc.
  ///
  /// In en, this message translates to:
  /// **'Read our privacy policy document'**
  String get privacyPolicyDesc;

  /// No description provided for @helpSupport.
  ///
  /// In en, this message translates to:
  /// **'Help & Support'**
  String get helpSupport;

  /// No description provided for @telegramSupportDesc.
  ///
  /// In en, this message translates to:
  /// **'Join our Telegram for support'**
  String get telegramSupportDesc;

  /// No description provided for @projectInfo.
  ///
  /// In en, this message translates to:
  /// **'Project Info'**
  String get projectInfo;

  /// No description provided for @openSource.
  ///
  /// In en, this message translates to:
  /// **'Open Source'**
  String get openSource;

  /// No description provided for @openSourceDesc.
  ///
  /// In en, this message translates to:
  /// **'Proudly open source on GitHub'**
  String get openSourceDesc;

  /// No description provided for @licenses.
  ///
  /// In en, this message translates to:
  /// **'Open Source Licenses'**
  String get licenses;

  /// No description provided for @licensesDesc.
  ///
  /// In en, this message translates to:
  /// **'View third-party licenses used in this app'**
  String get licensesDesc;

  /// No description provided for @rateApp.
  ///
  /// In en, this message translates to:
  /// **'Rate Aspends'**
  String get rateApp;

  /// No description provided for @rateAppDesc.
  ///
  /// In en, this message translates to:
  /// **'Support us with a 5-star rating'**
  String get rateAppDesc;

  /// No description provided for @couldNotLaunchUrl.
  ///
  /// In en, this message translates to:
  /// **'Could not launch URL'**
  String get couldNotLaunchUrl;

  /// No description provided for @errorWithDetails.
  ///
  /// In en, this message translates to:
  /// **'Error: {error}'**
  String errorWithDetails(String error);

  /// No description provided for @madeWithLove.
  ///
  /// In en, this message translates to:
  /// **'Made with ❤️ for better finance'**
  String get madeWithLove;

  /// No description provided for @howAspendWorks.
  ///
  /// In en, this message translates to:
  /// **'HOW ASPEND WORKS'**
  String get howAspendWorks;

  /// No description provided for @howItWorksTitle1.
  ///
  /// In en, this message translates to:
  /// **'1. Intelligent Interception'**
  String get howItWorksTitle1;

  /// No description provided for @howItWorksDesc1.
  ///
  /// In en, this message translates to:
  /// **'A secure, battery-optimized background service listens for incoming SMS and banking notifications.'**
  String get howItWorksDesc1;

  /// No description provided for @howItWorksTitle2.
  ///
  /// In en, this message translates to:
  /// **'2. Zero-Cloud Local Parsing'**
  String get howItWorksTitle2;

  /// No description provided for @howItWorksDesc2.
  ///
  /// In en, this message translates to:
  /// **'Smart offline algorithms extract amounts, categories, and merchants instantly—100% on your device.'**
  String get howItWorksDesc2;

  /// No description provided for @howItWorksTitle3.
  ///
  /// In en, this message translates to:
  /// **'3. Offline Auto-Recovery'**
  String get howItWorksTitle3;

  /// No description provided for @howItWorksDesc3.
  ///
  /// In en, this message translates to:
  /// **'Every time you open or resume Aspend, it auto-scans history for missed transactions during your absence.'**
  String get howItWorksDesc3;

  /// No description provided for @howItWorksTitle4.
  ///
  /// In en, this message translates to:
  /// **'4. Ultimate Privacy Lock'**
  String get howItWorksTitle4;

  /// No description provided for @howItWorksDesc4.
  ///
  /// In en, this message translates to:
  /// **'No servers, no web requests. Your financial data is protected locally inside encrypted Hive storage.'**
  String get howItWorksDesc4;

  /// No description provided for @autoDetectionSetup.
  ///
  /// In en, this message translates to:
  /// **'Auto-Detection Setup'**
  String get autoDetectionSetup;

  /// No description provided for @autoDetectionSetupDesc.
  ///
  /// In en, this message translates to:
  /// **'To detect transactions automatically, Aspends needs SMS permission. Notification access is optional and also picks up alerts from payment apps. Everything is read on your device, fully offline — your messages are never uploaded or shared.'**
  String get autoDetectionSetupDesc;

  /// No description provided for @notificationAccess.
  ///
  /// In en, this message translates to:
  /// **'2. Notification Access (Optional)'**
  String get notificationAccess;

  /// No description provided for @notificationAccessDesc.
  ///
  /// In en, this message translates to:
  /// **'Allows reading transaction notification alerts from bank and payment apps to record them automatically.'**
  String get notificationAccessDesc;

  /// No description provided for @smsPermission.
  ///
  /// In en, this message translates to:
  /// **'1. SMS Permission'**
  String get smsPermission;

  /// No description provided for @smsPermissionDesc.
  ///
  /// In en, this message translates to:
  /// **'Allows reading incoming transaction SMS alerts from your banks to record them automatically.'**
  String get smsPermissionDesc;

  /// No description provided for @finishSetup.
  ///
  /// In en, this message translates to:
  /// **'Finish Setup'**
  String get finishSetup;

  /// No description provided for @grant.
  ///
  /// In en, this message translates to:
  /// **'Grant'**
  String get grant;

  /// No description provided for @appNameShort.
  ///
  /// In en, this message translates to:
  /// **'Aspends'**
  String get appNameShort;

  /// No description provided for @splashTagline.
  ///
  /// In en, this message translates to:
  /// **'Smart Money Management'**
  String get splashTagline;

  /// No description provided for @budget.
  ///
  /// In en, this message translates to:
  /// **'Budget'**
  String get budget;

  /// No description provided for @overBudgetBy.
  ///
  /// In en, this message translates to:
  /// **'⚠️ Over by {amount}'**
  String overBudgetBy(String amount);

  /// No description provided for @balanceDetailsTitle.
  ///
  /// In en, this message translates to:
  /// **'Balance Details'**
  String get balanceDetailsTitle;

  /// No description provided for @editBalanceTitle.
  ///
  /// In en, this message translates to:
  /// **'Edit Balance'**
  String get editBalanceTitle;

  /// No description provided for @tapHoldToEditBalance.
  ///
  /// In en, this message translates to:
  /// **'Tap and hold to edit balance'**
  String get tapHoldToEditBalance;

  /// No description provided for @longPressBalanceCardHint.
  ///
  /// In en, this message translates to:
  /// **'Long press the balance card on the home screen'**
  String get longPressBalanceCardHint;

  /// No description provided for @newBalanceLabel.
  ///
  /// In en, this message translates to:
  /// **'New Balance'**
  String get newBalanceLabel;

  /// No description provided for @viewAll.
  ///
  /// In en, this message translates to:
  /// **'View all'**
  String get viewAll;

  /// No description provided for @searchHint.
  ///
  /// In en, this message translates to:
  /// **'Search categories or notes...'**
  String get searchHint;

  /// No description provided for @emptyWalletTitle.
  ///
  /// In en, this message translates to:
  /// **'Your wallet is quiet'**
  String get emptyWalletTitle;

  /// No description provided for @emptyWalletDesc.
  ///
  /// In en, this message translates to:
  /// **'Start by adding a transaction manually or enable auto-detection to track your spending effortlessly.'**
  String get emptyWalletDesc;

  /// No description provided for @addPerson.
  ///
  /// In en, this message translates to:
  /// **'Add Person'**
  String get addPerson;

  /// No description provided for @addNewPerson.
  ///
  /// In en, this message translates to:
  /// **'Add New Person'**
  String get addNewPerson;

  /// No description provided for @editPerson.
  ///
  /// In en, this message translates to:
  /// **'Edit Person'**
  String get editPerson;

  /// No description provided for @addPhoto.
  ///
  /// In en, this message translates to:
  /// **'Add Photo'**
  String get addPhoto;

  /// No description provided for @personName.
  ///
  /// In en, this message translates to:
  /// **'Person Name'**
  String get personName;

  /// No description provided for @youGet.
  ///
  /// In en, this message translates to:
  /// **'You Own'**
  String get youGet;

  /// No description provided for @youGive.
  ///
  /// In en, this message translates to:
  /// **'You Borrow'**
  String get youGive;

  /// No description provided for @youWillGet.
  ///
  /// In en, this message translates to:
  /// **'You will Own'**
  String get youWillGet;

  /// No description provided for @youWillGive.
  ///
  /// In en, this message translates to:
  /// **'You will Borrow'**
  String get youWillGive;

  /// No description provided for @noPeopleYet.
  ///
  /// In en, this message translates to:
  /// **'No people added yet'**
  String get noPeopleYet;

  /// No description provided for @searchPeople.
  ///
  /// In en, this message translates to:
  /// **'Search people...'**
  String get searchPeople;

  /// No description provided for @enterNameHint.
  ///
  /// In en, this message translates to:
  /// **'Enter the name of the person you want to track transactions with'**
  String get enterNameHint;

  /// No description provided for @updateDetailsHint.
  ///
  /// In en, this message translates to:
  /// **'Update the details for this person'**
  String get updateDetailsHint;

  /// No description provided for @expenses.
  ///
  /// In en, this message translates to:
  /// **'Expenses'**
  String get expenses;

  /// No description provided for @history.
  ///
  /// In en, this message translates to:
  /// **'History'**
  String get history;

  /// No description provided for @overview.
  ///
  /// In en, this message translates to:
  /// **'Overview'**
  String get overview;

  /// No description provided for @trends.
  ///
  /// In en, this message translates to:
  /// **'Trends'**
  String get trends;

  /// No description provided for @categories.
  ///
  /// In en, this message translates to:
  /// **'Categories'**
  String get categories;

  /// No description provided for @noDataFound.
  ///
  /// In en, this message translates to:
  /// **'No data records found'**
  String get noDataFound;

  /// No description provided for @appColor.
  ///
  /// In en, this message translates to:
  /// **'App Color'**
  String get appColor;

  /// No description provided for @selectColor.
  ///
  /// In en, this message translates to:
  /// **'Select a custom app color'**
  String get selectColor;

  /// No description provided for @welcomeTitle.
  ///
  /// In en, this message translates to:
  /// **'Welcome to Aspends Tracker'**
  String get welcomeTitle;

  /// No description provided for @welcomeSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Your personal finance companion'**
  String get welcomeSubtitle;

  /// No description provided for @welcomeDesc.
  ///
  /// In en, this message translates to:
  /// **'Track your income, expenses, and manage your money with ease. Stay on top of your financial goals.'**
  String get welcomeDesc;

  /// No description provided for @smartTrackingTitle.
  ///
  /// In en, this message translates to:
  /// **'Smart Transaction Tracking'**
  String get smartTrackingTitle;

  /// No description provided for @smartTrackingSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Organize your finances'**
  String get smartTrackingSubtitle;

  /// No description provided for @smartTrackingDesc.
  ///
  /// In en, this message translates to:
  /// **'Categorize transactions, add notes, and get detailed insights into your spending patterns.'**
  String get smartTrackingDesc;

  /// No description provided for @peopleTrackingTitle.
  ///
  /// In en, this message translates to:
  /// **'Person-to-Person Tracking'**
  String get peopleTrackingTitle;

  /// No description provided for @peopleTrackingSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Manage shared expenses'**
  String get peopleTrackingSubtitle;

  /// No description provided for @peopleTrackingDesc.
  ///
  /// In en, this message translates to:
  /// **'Track money you owe or are owed by others. Perfect for roommates, friends, and family.'**
  String get peopleTrackingDesc;

  /// No description provided for @analyticsTitle.
  ///
  /// In en, this message translates to:
  /// **'Beautiful Analytics'**
  String get analyticsTitle;

  /// No description provided for @analyticsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Visualize your data'**
  String get analyticsSubtitle;

  /// No description provided for @analyticsDesc.
  ///
  /// In en, this message translates to:
  /// **'Charts and graphs help you understand your spending habits and financial trends.'**
  String get analyticsDesc;

  /// No description provided for @offlineTitle.
  ///
  /// In en, this message translates to:
  /// **'Fully Offline'**
  String get offlineTitle;

  /// No description provided for @offlineSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Your data stays private'**
  String get offlineSubtitle;

  /// No description provided for @offlineDesc.
  ///
  /// In en, this message translates to:
  /// **'All your financial data is stored locally on your device. No internet required, complete privacy.'**
  String get offlineDesc;

  /// No description provided for @autoDetectTitle.
  ///
  /// In en, this message translates to:
  /// **'Auto Transaction Detection'**
  String get autoDetectTitle;

  /// No description provided for @autoDetectSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Smart & Automated'**
  String get autoDetectSubtitle;

  /// No description provided for @autoDetectDesc.
  ///
  /// In en, this message translates to:
  /// **'Automatically detect transactions from banking notifications. No more manual entry - your transactions are captured instantly!'**
  String get autoDetectDesc;

  /// No description provided for @readyTitle.
  ///
  /// In en, this message translates to:
  /// **'Ready to Start?'**
  String get readyTitle;

  /// No description provided for @readySubtitle.
  ///
  /// In en, this message translates to:
  /// **'Let\'s begin your journey'**
  String get readySubtitle;

  /// No description provided for @readyDesc.
  ///
  /// In en, this message translates to:
  /// **'You\'re all set! Start tracking your finances and take control of your money today.'**
  String get readyDesc;

  /// No description provided for @introFeaturesLabel.
  ///
  /// In en, this message translates to:
  /// **'What you can do'**
  String get introFeaturesLabel;

  /// No description provided for @introCurrencyTitle.
  ///
  /// In en, this message translates to:
  /// **'Choose Your Currency'**
  String get introCurrencyTitle;

  /// No description provided for @introCurrencySubtitle.
  ///
  /// In en, this message translates to:
  /// **'Every amount, in your currency'**
  String get introCurrencySubtitle;

  /// No description provided for @introCurrencyDesc.
  ///
  /// In en, this message translates to:
  /// **'Pick the currency you spend in day to day. We\'ll format every amount to match — you can change this anytime in Settings.'**
  String get introCurrencyDesc;

  /// No description provided for @introCurrencyDetectedLabel.
  ///
  /// In en, this message translates to:
  /// **'Detected from your device'**
  String get introCurrencyDetectedLabel;

  /// No description provided for @introTrustOffline.
  ///
  /// In en, this message translates to:
  /// **'100% On-Device'**
  String get introTrustOffline;

  /// No description provided for @introTrustPrivate.
  ///
  /// In en, this message translates to:
  /// **'Nothing Ever Uploaded'**
  String get introTrustPrivate;

  /// No description provided for @introTrustControl.
  ///
  /// In en, this message translates to:
  /// **'Turn Off Anytime'**
  String get introTrustControl;

  /// No description provided for @introAutoDetectOffLabel.
  ///
  /// In en, this message translates to:
  /// **'Auto-Detection Off'**
  String get introAutoDetectOffLabel;

  /// No description provided for @settingUpApp.
  ///
  /// In en, this message translates to:
  /// **'Setting up your app...'**
  String get settingUpApp;

  /// No description provided for @skip.
  ///
  /// In en, this message translates to:
  /// **'Skip'**
  String get skip;

  /// No description provided for @next.
  ///
  /// In en, this message translates to:
  /// **'Next'**
  String get next;

  /// No description provided for @getStarted.
  ///
  /// In en, this message translates to:
  /// **'Get Started'**
  String get getStarted;

  /// No description provided for @requestMoney.
  ///
  /// In en, this message translates to:
  /// **'Request Money'**
  String get requestMoney;

  /// No description provided for @requestMoneyTooltip.
  ///
  /// In en, this message translates to:
  /// **'Request Money via UPI'**
  String get requestMoneyTooltip;

  /// No description provided for @generateQr.
  ///
  /// In en, this message translates to:
  /// **'Generate Payment QR'**
  String get generateQr;

  /// No description provided for @sortByNameAZ.
  ///
  /// In en, this message translates to:
  /// **'Name (A-Z)'**
  String get sortByNameAZ;

  /// No description provided for @sortByNameZA.
  ///
  /// In en, this message translates to:
  /// **'Name (Z-A)'**
  String get sortByNameZA;

  /// No description provided for @sortByBalanceHighest.
  ///
  /// In en, this message translates to:
  /// **'Balance (Highest)'**
  String get sortByBalanceHighest;

  /// No description provided for @sortByBalanceLowest.
  ///
  /// In en, this message translates to:
  /// **'Balance (Lowest)'**
  String get sortByBalanceLowest;

  /// No description provided for @upiIdNotSet.
  ///
  /// In en, this message translates to:
  /// **'UPI ID not set for this person. Please add it from edit.'**
  String get upiIdNotSet;

  /// No description provided for @couldNotFindUpiApp.
  ///
  /// In en, this message translates to:
  /// **'Could not find a UPI payment app'**
  String get couldNotFindUpiApp;

  /// No description provided for @noTransactionsYet.
  ///
  /// In en, this message translates to:
  /// **'No transactions yet'**
  String get noTransactionsYet;

  /// No description provided for @addFirstTransaction.
  ///
  /// In en, this message translates to:
  /// **'Add your first transaction with the person'**
  String get addFirstTransaction;

  /// No description provided for @settleBalance.
  ///
  /// In en, this message translates to:
  /// **'Settle Balance'**
  String get settleBalance;

  /// No description provided for @settleBalanceDesc.
  ///
  /// In en, this message translates to:
  /// **'This will add a transaction of {amount} to bring the balance to zero. Continue?'**
  String settleBalanceDesc(String amount);

  /// No description provided for @settle.
  ///
  /// In en, this message translates to:
  /// **'Settle'**
  String get settle;

  /// No description provided for @deletePerson.
  ///
  /// In en, this message translates to:
  /// **'Delete Person'**
  String get deletePerson;

  /// No description provided for @deletePersonDesc.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to delete {name}? This action cannot be undone.'**
  String deletePersonDesc(String name);

  /// No description provided for @deleteTransactionDesc.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to delete this transaction?'**
  String get deleteTransactionDesc;

  /// No description provided for @update.
  ///
  /// In en, this message translates to:
  /// **'Update'**
  String get update;

  /// No description provided for @sortTransactionsBy.
  ///
  /// In en, this message translates to:
  /// **'Sort Transactions By'**
  String get sortTransactionsBy;

  /// No description provided for @sortByDateRecent.
  ///
  /// In en, this message translates to:
  /// **'Date (Recent)'**
  String get sortByDateRecent;

  /// No description provided for @sortByDateOldest.
  ///
  /// In en, this message translates to:
  /// **'Date (Oldest)'**
  String get sortByDateOldest;

  /// No description provided for @sortByAmountHighest.
  ///
  /// In en, this message translates to:
  /// **'Amount (Highest)'**
  String get sortByAmountHighest;

  /// No description provided for @sortByAmountLowest.
  ///
  /// In en, this message translates to:
  /// **'Amount (Lowest)'**
  String get sortByAmountLowest;

  /// No description provided for @rangeAll.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get rangeAll;

  /// No description provided for @rangeDay.
  ///
  /// In en, this message translates to:
  /// **'Day'**
  String get rangeDay;

  /// No description provided for @rangeWeek.
  ///
  /// In en, this message translates to:
  /// **'Week'**
  String get rangeWeek;

  /// No description provided for @rangeMonth.
  ///
  /// In en, this message translates to:
  /// **'Month'**
  String get rangeMonth;

  /// No description provided for @rangeYear.
  ///
  /// In en, this message translates to:
  /// **'Year'**
  String get rangeYear;

  /// No description provided for @topCategory.
  ///
  /// In en, this message translates to:
  /// **'Top Category'**
  String get topCategory;

  /// No description provided for @noSpending.
  ///
  /// In en, this message translates to:
  /// **'No spending'**
  String get noSpending;

  /// No description provided for @avgDailySpend.
  ///
  /// In en, this message translates to:
  /// **'Avg. Daily Spend'**
  String get avgDailySpend;

  /// No description provided for @perDay.
  ///
  /// In en, this message translates to:
  /// **'Per day'**
  String get perDay;

  /// No description provided for @monitoredApps.
  ///
  /// In en, this message translates to:
  /// **'Monitored Apps'**
  String get monitoredApps;

  /// No description provided for @searchAppsHint.
  ///
  /// In en, this message translates to:
  /// **'Search payment or banking apps...'**
  String get searchAppsHint;

  /// No description provided for @noEligibleApps.
  ///
  /// In en, this message translates to:
  /// **'No eligible apps found'**
  String get noEligibleApps;

  /// No description provided for @noAppsMatchSearch.
  ///
  /// In en, this message translates to:
  /// **'No apps match your search'**
  String get noAppsMatchSearch;

  /// No description provided for @unknownApp.
  ///
  /// In en, this message translates to:
  /// **'Unknown App'**
  String get unknownApp;

  /// No description provided for @errorLoadingApps.
  ///
  /// In en, this message translates to:
  /// **'Error loading apps: {error}'**
  String errorLoadingApps(String error);

  /// No description provided for @selectedCount.
  ///
  /// In en, this message translates to:
  /// **'{count} Selected'**
  String selectedCount(int count);

  /// No description provided for @ignorePatternsTooltip.
  ///
  /// In en, this message translates to:
  /// **'Ignore Patterns'**
  String get ignorePatternsTooltip;

  /// No description provided for @deleteSelectedTooltip.
  ///
  /// In en, this message translates to:
  /// **'Delete Selected'**
  String get deleteSelectedTooltip;

  /// No description provided for @clearHistoryTitle.
  ///
  /// In en, this message translates to:
  /// **'Clear History?'**
  String get clearHistoryTitle;

  /// No description provided for @clearHistoryDesc.
  ///
  /// In en, this message translates to:
  /// **'This will delete all saved detection logs.'**
  String get clearHistoryDesc;

  /// No description provided for @clear.
  ///
  /// In en, this message translates to:
  /// **'Clear'**
  String get clear;

  /// No description provided for @transactionDetected.
  ///
  /// In en, this message translates to:
  /// **'Transaction Detected'**
  String get transactionDetected;

  /// No description provided for @notificationLogged.
  ///
  /// In en, this message translates to:
  /// **'Notification Logged'**
  String get notificationLogged;

  /// No description provided for @patternNotMatched.
  ///
  /// In en, this message translates to:
  /// **'Pattern not matched'**
  String get patternNotMatched;

  /// No description provided for @notificationDataTitle.
  ///
  /// In en, this message translates to:
  /// **'NOTIFICATION DATA'**
  String get notificationDataTitle;

  /// No description provided for @copiedToClipboard.
  ///
  /// In en, this message translates to:
  /// **'Message copied to clipboard'**
  String get copiedToClipboard;

  /// No description provided for @copy.
  ///
  /// In en, this message translates to:
  /// **'COPY'**
  String get copy;

  /// No description provided for @smsMessage.
  ///
  /// In en, this message translates to:
  /// **'SMS Message'**
  String get smsMessage;

  /// No description provided for @received.
  ///
  /// In en, this message translates to:
  /// **'Received'**
  String get received;

  /// No description provided for @paid.
  ///
  /// In en, this message translates to:
  /// **'Paid'**
  String get paid;

  /// No description provided for @listeningHint.
  ///
  /// In en, this message translates to:
  /// **'Listening...'**
  String get listeningHint;

  /// No description provided for @keepSpeaking.
  ///
  /// In en, this message translates to:
  /// **'Keep speaking...'**
  String get keepSpeaking;

  /// No description provided for @done.
  ///
  /// In en, this message translates to:
  /// **'Done'**
  String get done;

  /// No description provided for @fullBackupTitle.
  ///
  /// In en, this message translates to:
  /// **'Full Backup'**
  String get fullBackupTitle;

  /// No description provided for @fullBackupDesc.
  ///
  /// In en, this message translates to:
  /// **'Save all data and receipt photos to one file'**
  String get fullBackupDesc;

  /// No description provided for @restoreBackupTitle.
  ///
  /// In en, this message translates to:
  /// **'Restore Backup'**
  String get restoreBackupTitle;

  /// No description provided for @restoreBackupDesc.
  ///
  /// In en, this message translates to:
  /// **'Restore your data from a backup file'**
  String get restoreBackupDesc;

  /// No description provided for @backupCompleted.
  ///
  /// In en, this message translates to:
  /// **'Backup completed!'**
  String get backupCompleted;

  /// No description provided for @backupFailed.
  ///
  /// In en, this message translates to:
  /// **'Backup failed: {error}'**
  String backupFailed(String error);

  /// No description provided for @restoreCompleted.
  ///
  /// In en, this message translates to:
  /// **'Data restored successfully!'**
  String get restoreCompleted;

  /// No description provided for @restoreFailedCancelled.
  ///
  /// In en, this message translates to:
  /// **'Restore failed or cancelled'**
  String get restoreFailedCancelled;

  /// No description provided for @restoreFailed.
  ///
  /// In en, this message translates to:
  /// **'Restore failed: {error}'**
  String restoreFailed(String error);

  /// No description provided for @pdfExported.
  ///
  /// In en, this message translates to:
  /// **'PDF exported successfully!'**
  String get pdfExported;

  /// No description provided for @pdfExportFailed.
  ///
  /// In en, this message translates to:
  /// **'PDF export failed: {error}'**
  String pdfExportFailed(String error);

  /// No description provided for @peopleExported.
  ///
  /// In en, this message translates to:
  /// **'People data exported!'**
  String get peopleExported;

  /// No description provided for @peopleExportFailed.
  ///
  /// In en, this message translates to:
  /// **'People data export failed: {error}'**
  String peopleExportFailed(String error);

  /// No description provided for @allDataDeleted.
  ///
  /// In en, this message translates to:
  /// **'All data deleted successfully!'**
  String get allDataDeleted;

  /// No description provided for @introReset.
  ///
  /// In en, this message translates to:
  /// **'Intro reset successfully!'**
  String get introReset;

  /// No description provided for @selectRestoreMode.
  ///
  /// In en, this message translates to:
  /// **'Select Restore Mode'**
  String get selectRestoreMode;

  /// No description provided for @restoreModeDesc.
  ///
  /// In en, this message translates to:
  /// **'Choose how to handle existing transaction records during data restore.'**
  String get restoreModeDesc;

  /// No description provided for @mergeSkipDuplicates.
  ///
  /// In en, this message translates to:
  /// **'Merge & Skip Duplicates'**
  String get mergeSkipDuplicates;

  /// No description provided for @mergeSkipDesc.
  ///
  /// In en, this message translates to:
  /// **'Avoid duplicate entries while keeping all unique new items.'**
  String get mergeSkipDesc;

  /// No description provided for @overwriteConflicts.
  ///
  /// In en, this message translates to:
  /// **'Overwrite & Update Conflicts'**
  String get overwriteConflicts;

  /// No description provided for @overwriteConflictsDesc.
  ///
  /// In en, this message translates to:
  /// **'Replace existing transaction records with backup versions in case of conflicts.'**
  String get overwriteConflictsDesc;

  /// No description provided for @exportCsvTitle.
  ///
  /// In en, this message translates to:
  /// **'Export Transactions (CSV)'**
  String get exportCsvTitle;

  /// No description provided for @exportCsvDesc.
  ///
  /// In en, this message translates to:
  /// **'Export your transactions to CSV'**
  String get exportCsvDesc;

  /// No description provided for @exportCsvSuccess.
  ///
  /// In en, this message translates to:
  /// **'Export completed successfully!'**
  String get exportCsvSuccess;

  /// No description provided for @exportCsvFailed.
  ///
  /// In en, this message translates to:
  /// **'Export failed: {error}'**
  String exportCsvFailed(String error);

  /// No description provided for @exportPeopleTitle.
  ///
  /// In en, this message translates to:
  /// **'Export People Data'**
  String get exportPeopleTitle;

  /// No description provided for @exportPeopleDesc.
  ///
  /// In en, this message translates to:
  /// **'Backup people transactions'**
  String get exportPeopleDesc;

  /// No description provided for @exportPdfTitle.
  ///
  /// In en, this message translates to:
  /// **'Export as PDF'**
  String get exportPdfTitle;

  /// No description provided for @exportPdfDesc.
  ///
  /// In en, this message translates to:
  /// **'Generate PDF reports'**
  String get exportPdfDesc;

  /// No description provided for @biometricNotSupported.
  ///
  /// In en, this message translates to:
  /// **'Biometric authentication is not supported on this device'**
  String get biometricNotSupported;

  /// No description provided for @noBiometricMethods.
  ///
  /// In en, this message translates to:
  /// **'No biometric authentication methods available'**
  String get noBiometricMethods;

  /// No description provided for @authenticateReason.
  ///
  /// In en, this message translates to:
  /// **'Authenticate to enable app lock'**
  String get authenticateReason;

  /// No description provided for @authFailedAppLockNotEnabled.
  ///
  /// In en, this message translates to:
  /// **'Authentication failed. App lock not enabled.'**
  String get authFailedAppLockNotEnabled;

  /// No description provided for @appLockEnabledSuccess.
  ///
  /// In en, this message translates to:
  /// **'App lock enabled successfully'**
  String get appLockEnabledSuccess;

  /// No description provided for @appLockDisabledSuccess.
  ///
  /// In en, this message translates to:
  /// **'App lock disabled successfully'**
  String get appLockDisabledSuccess;

  /// No description provided for @failedToEnableAppLock.
  ///
  /// In en, this message translates to:
  /// **'Failed to enable app lock'**
  String get failedToEnableAppLock;

  /// No description provided for @failedToDisableAppLock.
  ///
  /// In en, this message translates to:
  /// **'Failed to disable app lock'**
  String get failedToDisableAppLock;

  /// No description provided for @pickAppColor.
  ///
  /// In en, this message translates to:
  /// **'Pick App Color'**
  String get pickAppColor;

  /// No description provided for @reset.
  ///
  /// In en, this message translates to:
  /// **'Reset'**
  String get reset;

  /// No description provided for @selectAction.
  ///
  /// In en, this message translates to:
  /// **'Select'**
  String get selectAction;

  /// No description provided for @appColorResetDefault.
  ///
  /// In en, this message translates to:
  /// **'App color reset to default!'**
  String get appColorResetDefault;

  /// No description provided for @deviceNotSupportBiometricsOrAuth.
  ///
  /// In en, this message translates to:
  /// **'Device does not support biometrics or device authentication.'**
  String get deviceNotSupportBiometricsOrAuth;

  /// No description provided for @appLockEnabledDot.
  ///
  /// In en, this message translates to:
  /// **'App lock enabled.'**
  String get appLockEnabledDot;

  /// No description provided for @appLockDisabledDot.
  ///
  /// In en, this message translates to:
  /// **'App lock disabled.'**
  String get appLockDisabledDot;

  /// No description provided for @cautionToUse.
  ///
  /// In en, this message translates to:
  /// **'Caution to use'**
  String get cautionToUse;

  /// No description provided for @autoDetectCautionDesc.
  ///
  /// In en, this message translates to:
  /// **'This feature is not 100% perfect but might work. All SMS and notification data are processed 100% locally on your device for absolute privacy.'**
  String get autoDetectCautionDesc;

  /// No description provided for @autoDetectSettingSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Automatically detect transactions from notifications'**
  String get autoDetectSettingSubtitle;

  /// No description provided for @permissionsRequiredNoAccess.
  ///
  /// In en, this message translates to:
  /// **'Permissions required: No notification or SMS access granted. Auto-detection cannot be enabled.'**
  String get permissionsRequiredNoAccess;

  /// No description provided for @noteNotificationAccessMissing.
  ///
  /// In en, this message translates to:
  /// **'Note: Notification access is missing. Only SMS detection will work.'**
  String get noteNotificationAccessMissing;

  /// No description provided for @noteSmsPermissionMissing.
  ///
  /// In en, this message translates to:
  /// **'Note: SMS permission is missing. Only Notification detection will work.'**
  String get noteSmsPermissionMissing;

  /// No description provided for @autoDetectionEnabledExclaim.
  ///
  /// In en, this message translates to:
  /// **'Auto-detection enabled!'**
  String get autoDetectionEnabledExclaim;

  /// No description provided for @autoDetectionDisabledExclaim.
  ///
  /// In en, this message translates to:
  /// **'Auto-detection disabled!'**
  String get autoDetectionDisabledExclaim;

  /// No description provided for @processRecentDataTitle.
  ///
  /// In en, this message translates to:
  /// **'Process Recent Data'**
  String get processRecentDataTitle;

  /// No description provided for @processRecentDataSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Scan recent notifications for transactions'**
  String get processRecentDataSubtitle;

  /// No description provided for @recentDataProcessed.
  ///
  /// In en, this message translates to:
  /// **'Recent data processed successfully!'**
  String get recentDataProcessed;

  /// No description provided for @errorProcessingData.
  ///
  /// In en, this message translates to:
  /// **'Error processing data'**
  String get errorProcessingData;

  /// No description provided for @testDetectionLogicTitle.
  ///
  /// In en, this message translates to:
  /// **'Test Detection Logic'**
  String get testDetectionLogicTitle;

  /// No description provided for @testDetectionLogicSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Simulate a notification to verify parsing'**
  String get testDetectionLogicSubtitle;

  /// No description provided for @showDetectionHistoryTitle.
  ///
  /// In en, this message translates to:
  /// **'Show Detection History'**
  String get showDetectionHistoryTitle;

  /// No description provided for @showDetectionHistorySubtitle.
  ///
  /// In en, this message translates to:
  /// **'View detailed logs of detected transactions'**
  String get showDetectionHistorySubtitle;

  /// No description provided for @autoDeleteUndetectedTitle.
  ///
  /// In en, this message translates to:
  /// **'Auto-delete undetected history'**
  String get autoDeleteUndetectedTitle;

  /// No description provided for @autoDeleteUndetectedSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Delete undetected items after 12 hours'**
  String get autoDeleteUndetectedSubtitle;

  /// No description provided for @detectionKeywordsTitle.
  ///
  /// In en, this message translates to:
  /// **'Detection Keywords'**
  String get detectionKeywordsTitle;

  /// No description provided for @detectionKeywordsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Words that trigger auto-detection'**
  String get detectionKeywordsSubtitle;

  /// No description provided for @detectionKeywordsSheetDesc.
  ///
  /// In en, this message translates to:
  /// **'These words or short phrases are matched against incoming bank messages to detect income (green) and expense (red) transactions automatically. Tap any keyword to edit or remove it.'**
  String get detectionKeywordsSheetDesc;

  /// No description provided for @keywordsInYourLanguage.
  ///
  /// In en, this message translates to:
  /// **'In Your Language'**
  String get keywordsInYourLanguage;

  /// No description provided for @keywordsEnglishSection.
  ///
  /// In en, this message translates to:
  /// **'English'**
  String get keywordsEnglishSection;

  /// No description provided for @keywordsOtherSection.
  ///
  /// In en, this message translates to:
  /// **'Other'**
  String get keywordsOtherSection;

  /// No description provided for @noKeywordsYet.
  ///
  /// In en, this message translates to:
  /// **'No keywords yet'**
  String get noKeywordsYet;

  /// No description provided for @addKeywordTitle.
  ///
  /// In en, this message translates to:
  /// **'Add Keyword'**
  String get addKeywordTitle;

  /// No description provided for @keywordHint.
  ///
  /// In en, this message translates to:
  /// **'e.g. credited, or a short phrase like \'money received\''**
  String get keywordHint;

  /// No description provided for @editKeywordTitle.
  ///
  /// In en, this message translates to:
  /// **'Edit Keyword'**
  String get editKeywordTitle;

  /// No description provided for @removeKeyword.
  ///
  /// In en, this message translates to:
  /// **'Remove Keyword'**
  String get removeKeyword;

  /// No description provided for @testParserDiagnosticTitle.
  ///
  /// In en, this message translates to:
  /// **'Test Parser Diagnostic'**
  String get testParserDiagnosticTitle;

  /// No description provided for @testParserDiagnosticDesc.
  ///
  /// In en, this message translates to:
  /// **'Enter a sample notification message to see how our parser handles it.'**
  String get testParserDiagnosticDesc;

  /// No description provided for @pasteNotificationHint.
  ///
  /// In en, this message translates to:
  /// **'Paste notification text here...'**
  String get pasteNotificationHint;

  /// No description provided for @statusBalanceSync.
  ///
  /// In en, this message translates to:
  /// **'Balance Sync'**
  String get statusBalanceSync;

  /// No description provided for @statusNoActionDetected.
  ///
  /// In en, this message translates to:
  /// **'No Action Detected'**
  String get statusNoActionDetected;

  /// No description provided for @transactionType.
  ///
  /// In en, this message translates to:
  /// **'Type'**
  String get transactionType;

  /// No description provided for @resultLabelMerchant.
  ///
  /// In en, this message translates to:
  /// **'Merchant'**
  String get resultLabelMerchant;

  /// No description provided for @resultLabelBank.
  ///
  /// In en, this message translates to:
  /// **'Bank'**
  String get resultLabelBank;

  /// No description provided for @balanceLabel.
  ///
  /// In en, this message translates to:
  /// **'Balance'**
  String get balanceLabel;

  /// No description provided for @resultLabelConfidence.
  ///
  /// In en, this message translates to:
  /// **'Confidence'**
  String get resultLabelConfidence;

  /// No description provided for @unknown.
  ///
  /// In en, this message translates to:
  /// **'Unknown'**
  String get unknown;

  /// No description provided for @general.
  ///
  /// In en, this message translates to:
  /// **'General'**
  String get general;

  /// No description provided for @notAvailable.
  ///
  /// In en, this message translates to:
  /// **'N/A'**
  String get notAvailable;

  /// No description provided for @close.
  ///
  /// In en, this message translates to:
  /// **'Close'**
  String get close;

  /// No description provided for @parseText.
  ///
  /// In en, this message translates to:
  /// **'Parse Text'**
  String get parseText;

  /// No description provided for @deleteAllDataTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete All Data'**
  String get deleteAllDataTitle;

  /// No description provided for @deleteAllDataWarningSubtitle.
  ///
  /// In en, this message translates to:
  /// **'⚠️ This action cannot be undone'**
  String get deleteAllDataWarningSubtitle;

  /// No description provided for @resetIntroTitle.
  ///
  /// In en, this message translates to:
  /// **'Reset Intro'**
  String get resetIntroTitle;

  /// No description provided for @resetIntroSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Show intro screens again'**
  String get resetIntroSubtitle;

  /// No description provided for @incomeCategories.
  ///
  /// In en, this message translates to:
  /// **'Income Categories'**
  String get incomeCategories;

  /// No description provided for @incomeCategoriesDesc.
  ///
  /// In en, this message translates to:
  /// **'Manage categories for income'**
  String get incomeCategoriesDesc;

  /// No description provided for @expenseCategories.
  ///
  /// In en, this message translates to:
  /// **'Expense Categories'**
  String get expenseCategories;

  /// No description provided for @expenseCategoriesDesc.
  ///
  /// In en, this message translates to:
  /// **'Manage categories for expenses'**
  String get expenseCategoriesDesc;

  /// No description provided for @accountsTitle.
  ///
  /// In en, this message translates to:
  /// **'Accounts'**
  String get accountsTitle;

  /// No description provided for @accountsDesc.
  ///
  /// In en, this message translates to:
  /// **'Manage your accounts'**
  String get accountsDesc;

  /// No description provided for @enterNamePlaceholder.
  ///
  /// In en, this message translates to:
  /// **'Enter name...'**
  String get enterNamePlaceholder;

  /// No description provided for @aboutAppSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Developer, Privacy, Support & More'**
  String get aboutAppSubtitle;

  /// No description provided for @setMonthlySpendingLimit.
  ///
  /// In en, this message translates to:
  /// **'Set a monthly spending limit'**
  String get setMonthlySpendingLimit;

  /// No description provided for @joinPreviousMonthBalanceTitle.
  ///
  /// In en, this message translates to:
  /// **'Join Previous Month Balance'**
  String get joinPreviousMonthBalanceTitle;

  /// No description provided for @joinPreviousMonthBalanceDesc.
  ///
  /// In en, this message translates to:
  /// **'Include previous month balance in current total'**
  String get joinPreviousMonthBalanceDesc;

  /// No description provided for @setMonthlyBudgetTitle.
  ///
  /// In en, this message translates to:
  /// **'Set Monthly Budget'**
  String get setMonthlyBudgetTitle;

  /// No description provided for @budgetAmountLabel.
  ///
  /// In en, this message translates to:
  /// **'Budget Amount'**
  String get budgetAmountLabel;

  /// No description provided for @budgetUpdated.
  ///
  /// In en, this message translates to:
  /// **'Budget updated!'**
  String get budgetUpdated;

  /// No description provided for @confirmDeleteTitle.
  ///
  /// In en, this message translates to:
  /// **'Confirm Delete'**
  String get confirmDeleteTitle;

  /// No description provided for @confirmDeleteAllDesc.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to delete all transactions and reset your balance? This action cannot be undone.'**
  String get confirmDeleteAllDesc;

  /// No description provided for @deleteAllButton.
  ///
  /// In en, this message translates to:
  /// **'Delete All'**
  String get deleteAllButton;

  /// No description provided for @failedDeleteAllData.
  ///
  /// In en, this message translates to:
  /// **'Failed to delete all data. Please try again.'**
  String get failedDeleteAllData;

  /// No description provided for @resetIntroConfirmDesc.
  ///
  /// In en, this message translates to:
  /// **'This will show the intro screens again the next time you open the app. Your data will remain unchanged.'**
  String get resetIntroConfirmDesc;

  /// No description provided for @editFieldTitle.
  ///
  /// In en, this message translates to:
  /// **'Edit {field}'**
  String editFieldTitle(String field);

  /// No description provided for @enterFieldHint.
  ///
  /// In en, this message translates to:
  /// **'Enter {field}'**
  String enterFieldHint(String field);

  /// No description provided for @statusLabel.
  ///
  /// In en, this message translates to:
  /// **'Status: {status}'**
  String statusLabel(String status);

  /// No description provided for @manageItemsTitle.
  ///
  /// In en, this message translates to:
  /// **'Manage {type}s'**
  String manageItemsTitle(String type);

  /// No description provided for @noItemsFound.
  ///
  /// In en, this message translates to:
  /// **'No {type}s found.'**
  String noItemsFound(String type);

  /// No description provided for @addItemButton.
  ///
  /// In en, this message translates to:
  /// **'Add {type}'**
  String addItemButton(String type);

  /// No description provided for @editItemTitle.
  ///
  /// In en, this message translates to:
  /// **'Edit {type}'**
  String editItemTitle(String type);

  /// No description provided for @itemNameLabel.
  ///
  /// In en, this message translates to:
  /// **'{type} Name'**
  String itemNameLabel(String type);

  /// No description provided for @chooseIconLabel.
  ///
  /// In en, this message translates to:
  /// **'Choose Icon'**
  String get chooseIconLabel;

  /// No description provided for @monthlyLimitSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Monthly limit: {budget}'**
  String monthlyLimitSubtitle(String budget);

  /// No description provided for @failedResetIntro.
  ///
  /// In en, this message translates to:
  /// **'Failed to reset intro. Please try again.\\n{error}'**
  String failedResetIntro(String error);

  /// No description provided for @failedUpdateAutoDetection.
  ///
  /// In en, this message translates to:
  /// **'Failed to update auto-detection'**
  String get failedUpdateAutoDetection;

  /// No description provided for @actionCannotBeUndone.
  ///
  /// In en, this message translates to:
  /// **'This action cannot be undone.'**
  String get actionCannotBeUndone;

  /// No description provided for @deleteTransactionsCountTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete {count} transactions?'**
  String deleteTransactionsCountTitle(int count);

  /// No description provided for @deletedTransactionsCount.
  ///
  /// In en, this message translates to:
  /// **'Deleted {count} transactions'**
  String deletedTransactionsCount(int count);

  /// No description provided for @transactionHistoryTitle.
  ///
  /// In en, this message translates to:
  /// **'Transaction History'**
  String get transactionHistoryTitle;

  /// No description provided for @upiIdMissingTitle.
  ///
  /// In en, this message translates to:
  /// **'UPI ID Missing'**
  String get upiIdMissingTitle;

  /// No description provided for @upiIdMissingDesc.
  ///
  /// In en, this message translates to:
  /// **'Please set your UPI ID in Settings to request money via QR code.'**
  String get upiIdMissingDesc;

  /// No description provided for @openSettings.
  ///
  /// In en, this message translates to:
  /// **'Open Settings'**
  String get openSettings;

  /// No description provided for @recipientFallback.
  ///
  /// In en, this message translates to:
  /// **'Recipient'**
  String get recipientFallback;

  /// No description provided for @paymentLinkCopied.
  ///
  /// In en, this message translates to:
  /// **'Payment link copied!'**
  String get paymentLinkCopied;

  /// No description provided for @linkButton.
  ///
  /// In en, this message translates to:
  /// **'Link'**
  String get linkButton;

  /// No description provided for @shareQr.
  ///
  /// In en, this message translates to:
  /// **'Share QR'**
  String get shareQr;

  /// No description provided for @upiPaymentLinkSubject.
  ///
  /// In en, this message translates to:
  /// **'UPI Payment Link'**
  String get upiPaymentLinkSubject;

  /// No description provided for @requestingFrom.
  ///
  /// In en, this message translates to:
  /// **'Requesting from {name}'**
  String requestingFrom(String name);

  /// No description provided for @upiIdColonValue.
  ///
  /// In en, this message translates to:
  /// **'UPI ID: {id}'**
  String upiIdColonValue(String id);

  /// No description provided for @failedShareQr.
  ///
  /// In en, this message translates to:
  /// **'Failed to share QR image: {error}'**
  String failedShareQr(String error);

  /// No description provided for @payViaUpiQrFor.
  ///
  /// In en, this message translates to:
  /// **'Pay via UPI QR for {name}'**
  String payViaUpiQrFor(String name);

  /// No description provided for @pleaseSelectPerson.
  ///
  /// In en, this message translates to:
  /// **'Please select a person'**
  String get pleaseSelectPerson;

  /// No description provided for @amountInInr.
  ///
  /// In en, this message translates to:
  /// **'Amount in INR'**
  String get amountInInr;

  /// No description provided for @currency.
  ///
  /// In en, this message translates to:
  /// **'Currency'**
  String get currency;

  /// No description provided for @selectCurrency.
  ///
  /// In en, this message translates to:
  /// **'Select Currency'**
  String get selectCurrency;

  /// No description provided for @searchCurrency.
  ///
  /// In en, this message translates to:
  /// **'Search currency'**
  String get searchCurrency;

  /// No description provided for @autoDetectCurrency.
  ///
  /// In en, this message translates to:
  /// **'Auto-detect currency'**
  String get autoDetectCurrency;

  /// No description provided for @autoDetectCurrencyDesc.
  ///
  /// In en, this message translates to:
  /// **'Automatically match your device\'s region'**
  String get autoDetectCurrencyDesc;

  /// No description provided for @popularCurrencies.
  ///
  /// In en, this message translates to:
  /// **'Popular'**
  String get popularCurrencies;

  /// No description provided for @allCurrencies.
  ///
  /// In en, this message translates to:
  /// **'All Currencies'**
  String get allCurrencies;

  /// No description provided for @noCurrencyFound.
  ///
  /// In en, this message translates to:
  /// **'No currency found'**
  String get noCurrencyFound;

  /// No description provided for @requiredField.
  ///
  /// In en, this message translates to:
  /// **'Required'**
  String get requiredField;

  /// No description provided for @quickCategories.
  ///
  /// In en, this message translates to:
  /// **'Quick Categories'**
  String get quickCategories;

  /// No description provided for @saveToPerson.
  ///
  /// In en, this message translates to:
  /// **'Save to Person'**
  String get saveToPerson;

  /// No description provided for @noPeopleCreateHint.
  ///
  /// In en, this message translates to:
  /// **'No people added yet. Create people under the People section.'**
  String get noPeopleCreateHint;

  /// No description provided for @selectPersonLabel.
  ///
  /// In en, this message translates to:
  /// **'Select Person'**
  String get selectPersonLabel;

  /// No description provided for @selectCategoryTitle.
  ///
  /// In en, this message translates to:
  /// **'Select Category'**
  String get selectCategoryTitle;

  /// No description provided for @updateTransactionButton.
  ///
  /// In en, this message translates to:
  /// **'Update Transaction'**
  String get updateTransactionButton;

  /// No description provided for @saveTransactionButton.
  ///
  /// In en, this message translates to:
  /// **'Save Transaction'**
  String get saveTransactionButton;

  /// No description provided for @linkedToRecord.
  ///
  /// In en, this message translates to:
  /// **'Linked to {name}\'s record'**
  String linkedToRecord(String name);

  /// No description provided for @selectItemTitle.
  ///
  /// In en, this message translates to:
  /// **'Select {type}'**
  String selectItemTitle(String type);

  /// No description provided for @personSingular.
  ///
  /// In en, this message translates to:
  /// **'Person'**
  String get personSingular;

  /// No description provided for @error.
  ///
  /// In en, this message translates to:
  /// **'Error'**
  String get error;

  /// No description provided for @retry.
  ///
  /// In en, this message translates to:
  /// **'Retry'**
  String get retry;

  /// No description provided for @setupFailedRetry.
  ///
  /// In en, this message translates to:
  /// **'Failed to complete setup. Please try again.'**
  String get setupFailedRetry;

  /// No description provided for @backButton.
  ///
  /// In en, this message translates to:
  /// **'Back'**
  String get backButton;

  /// No description provided for @voiceInputExampleHint.
  ///
  /// In en, this message translates to:
  /// **'Say something like \'Spent 500 on dinner\''**
  String get voiceInputExampleHint;

  /// No description provided for @autoDetectionEnabledSuccess.
  ///
  /// In en, this message translates to:
  /// **'Auto-detection enabled successfully!'**
  String get autoDetectionEnabledSuccess;

  /// No description provided for @openingRequestQrFor.
  ///
  /// In en, this message translates to:
  /// **'Opening Request QR for {name}'**
  String openingRequestQrFor(String name);

  /// No description provided for @add.
  ///
  /// In en, this message translates to:
  /// **'Add'**
  String get add;

  /// No description provided for @uncategorized.
  ///
  /// In en, this message translates to:
  /// **'Uncategorized'**
  String get uncategorized;

  /// No description provided for @timeLabel.
  ///
  /// In en, this message translates to:
  /// **'Time'**
  String get timeLabel;

  /// No description provided for @statusColumnLabel.
  ///
  /// In en, this message translates to:
  /// **'Status'**
  String get statusColumnLabel;

  /// No description provided for @completedLabel.
  ///
  /// In en, this message translates to:
  /// **'Completed'**
  String get completedLabel;

  /// No description provided for @notes.
  ///
  /// In en, this message translates to:
  /// **'Notes'**
  String get notes;

  /// No description provided for @serviceLabel.
  ///
  /// In en, this message translates to:
  /// **'Service'**
  String get serviceLabel;

  /// No description provided for @refIdLabel.
  ///
  /// In en, this message translates to:
  /// **'Ref ID'**
  String get refIdLabel;

  /// No description provided for @detectedViaLabel.
  ///
  /// In en, this message translates to:
  /// **'Detected via'**
  String get detectedViaLabel;

  /// No description provided for @attachmentsLabel.
  ///
  /// In en, this message translates to:
  /// **'Attachments'**
  String get attachmentsLabel;

  /// No description provided for @originalLogLabel.
  ///
  /// In en, this message translates to:
  /// **'Original Log'**
  String get originalLogLabel;

  /// No description provided for @noNoteProvided.
  ///
  /// In en, this message translates to:
  /// **'No note provided'**
  String get noNoteProvided;

  /// No description provided for @tapToUnlock.
  ///
  /// In en, this message translates to:
  /// **'Tap to Unlock'**
  String get tapToUnlock;

  /// No description provided for @addPeopleEmptyDesc.
  ///
  /// In en, this message translates to:
  /// **'Add people to track transactions with them'**
  String get addPeopleEmptyDesc;

  /// No description provided for @noPeopleMatchSearch.
  ///
  /// In en, this message translates to:
  /// **'No people match your search'**
  String get noPeopleMatchSearch;

  /// No description provided for @okay.
  ///
  /// In en, this message translates to:
  /// **'Okay'**
  String get okay;

  /// No description provided for @confirm.
  ///
  /// In en, this message translates to:
  /// **'Confirm'**
  String get confirm;

  /// No description provided for @ok.
  ///
  /// In en, this message translates to:
  /// **'OK'**
  String get ok;

  /// No description provided for @unexpectedErrorOccurred.
  ///
  /// In en, this message translates to:
  /// **'An unexpected error occurred'**
  String get unexpectedErrorOccurred;

  /// No description provided for @autoDetectionActive.
  ///
  /// In en, this message translates to:
  /// **'Auto-Detection Active'**
  String get autoDetectionActive;

  /// No description provided for @unknownSource.
  ///
  /// In en, this message translates to:
  /// **'Unknown Source'**
  String get unknownSource;

  /// No description provided for @noMessageContentAvailable.
  ///
  /// In en, this message translates to:
  /// **'No message content available'**
  String get noMessageContentAvailable;

  /// No description provided for @addManually.
  ///
  /// In en, this message translates to:
  /// **'Add Manually'**
  String get addManually;

  /// No description provided for @detectedAsIncome.
  ///
  /// In en, this message translates to:
  /// **'Detected as Income'**
  String get detectedAsIncome;

  /// No description provided for @detectedAsExpense.
  ///
  /// In en, this message translates to:
  /// **'Detected as Expense'**
  String get detectedAsExpense;

  /// No description provided for @sourceColonValue.
  ///
  /// In en, this message translates to:
  /// **'Source: {source}'**
  String sourceColonValue(String source);

  /// No description provided for @sourceNotification.
  ///
  /// In en, this message translates to:
  /// **'Notification'**
  String get sourceNotification;

  /// No description provided for @sourceSms.
  ///
  /// In en, this message translates to:
  /// **'SMS'**
  String get sourceSms;

  /// No description provided for @sourceRecheckHistory.
  ///
  /// In en, this message translates to:
  /// **'Recheck History'**
  String get sourceRecheckHistory;

  /// No description provided for @sourceManualAddHistory.
  ///
  /// In en, this message translates to:
  /// **'Manual Add (History)'**
  String get sourceManualAddHistory;

  /// No description provided for @recentLabel.
  ///
  /// In en, this message translates to:
  /// **'Recent'**
  String get recentLabel;

  /// No description provided for @oldestLabel.
  ///
  /// In en, this message translates to:
  /// **'Oldest'**
  String get oldestLabel;

  /// No description provided for @highestLabel.
  ///
  /// In en, this message translates to:
  /// **'Highest'**
  String get highestLabel;

  /// No description provided for @lowestLabel.
  ///
  /// In en, this message translates to:
  /// **'Lowest'**
  String get lowestLabel;

  /// No description provided for @glassBlurEffectsTitle.
  ///
  /// In en, this message translates to:
  /// **'Glass Blur Effects'**
  String get glassBlurEffectsTitle;

  /// No description provided for @glassBlurEffectsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Soft blur on glass panels and dialogs — uses more processing power, so turn it off on older devices for smoother performance.'**
  String get glassBlurEffectsSubtitle;

  /// No description provided for @tourBalanceCardTitle.
  ///
  /// In en, this message translates to:
  /// **'Your Balance'**
  String get tourBalanceCardTitle;

  /// No description provided for @tourBalanceCardDesc.
  ///
  /// In en, this message translates to:
  /// **'Tap for income & expense details. Long-press to edit your starting balance.'**
  String get tourBalanceCardDesc;

  /// No description provided for @tourAddIncomeTitle.
  ///
  /// In en, this message translates to:
  /// **'Add Income'**
  String get tourAddIncomeTitle;

  /// No description provided for @tourAddIncomeDesc.
  ///
  /// In en, this message translates to:
  /// **'Log money you\'ve received.'**
  String get tourAddIncomeDesc;

  /// No description provided for @tourMicTitle.
  ///
  /// In en, this message translates to:
  /// **'Record by Voice'**
  String get tourMicTitle;

  /// No description provided for @tourMicDesc.
  ///
  /// In en, this message translates to:
  /// **'Press and hold, say the amount and what it was for, then release — it\'s saved automatically.'**
  String get tourMicDesc;

  /// No description provided for @tourAddExpenseTitle.
  ///
  /// In en, this message translates to:
  /// **'Add Expense'**
  String get tourAddExpenseTitle;

  /// No description provided for @tourAddExpenseDesc.
  ///
  /// In en, this message translates to:
  /// **'Log money you\'ve spent.'**
  String get tourAddExpenseDesc;

  /// No description provided for @tourAddPersonTitle.
  ///
  /// In en, this message translates to:
  /// **'Add a Person'**
  String get tourAddPersonTitle;

  /// No description provided for @tourAddPersonDesc.
  ///
  /// In en, this message translates to:
  /// **'Track what you owe each other over time.'**
  String get tourAddPersonDesc;

  /// No description provided for @tourPersonCardTitle.
  ///
  /// In en, this message translates to:
  /// **'Open Their Ledger'**
  String get tourPersonCardTitle;

  /// No description provided for @tourPersonCardDesc.
  ///
  /// In en, this message translates to:
  /// **'Tap a card to see the full history with this person and settle up.'**
  String get tourPersonCardDesc;

  /// No description provided for @tourPayNowTitle.
  ///
  /// In en, this message translates to:
  /// **'Settle Up'**
  String get tourPayNowTitle;

  /// No description provided for @tourPayNowDesc.
  ///
  /// In en, this message translates to:
  /// **'Pay what you owe them directly via UPI.'**
  String get tourPayNowDesc;

  /// No description provided for @tourEditPersonTitle.
  ///
  /// In en, this message translates to:
  /// **'Edit Person'**
  String get tourEditPersonTitle;

  /// No description provided for @tourEditPersonDesc.
  ///
  /// In en, this message translates to:
  /// **'Change their name or photo.'**
  String get tourEditPersonDesc;

  /// No description provided for @tourDeletePersonTitle.
  ///
  /// In en, this message translates to:
  /// **'Careful — Long-Press Deletes'**
  String get tourDeletePersonTitle;

  /// No description provided for @tourDeletePersonDesc.
  ///
  /// In en, this message translates to:
  /// **'Long-pressing this header permanently deletes this person and their history. You\'ll be asked to confirm first.'**
  String get tourDeletePersonDesc;

  /// No description provided for @tourDeleteTxTitle.
  ///
  /// In en, this message translates to:
  /// **'Long-Press to Delete'**
  String get tourDeleteTxTitle;

  /// No description provided for @tourDeleteTxDesc.
  ///
  /// In en, this message translates to:
  /// **'Tap a transaction to edit it, or long-press to delete it.'**
  String get tourDeleteTxDesc;

  /// No description provided for @replayTipsTitle.
  ///
  /// In en, this message translates to:
  /// **'Show Tips Again'**
  String get replayTipsTitle;

  /// No description provided for @replayTipsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Replay the pointer-hint tours on every screen.'**
  String get replayTipsSubtitle;

  /// No description provided for @replayTipsDone.
  ///
  /// In en, this message translates to:
  /// **'Tips will show again next time you open those screens.'**
  String get replayTipsDone;

  /// No description provided for @undo.
  ///
  /// In en, this message translates to:
  /// **'Undo'**
  String get undo;

  /// No description provided for @transactionDeleted.
  ///
  /// In en, this message translates to:
  /// **'Transaction deleted'**
  String get transactionDeleted;

  /// No description provided for @rangeCustom.
  ///
  /// In en, this message translates to:
  /// **'Custom'**
  String get rangeCustom;

  /// No description provided for @selectDateRangeTitle.
  ///
  /// In en, this message translates to:
  /// **'Select Date Range'**
  String get selectDateRangeTitle;

  /// No description provided for @filterSectionTitle.
  ///
  /// In en, this message translates to:
  /// **'Filter'**
  String get filterSectionTitle;

  /// No description provided for @allCategories.
  ///
  /// In en, this message translates to:
  /// **'All Categories'**
  String get allCategories;

  /// No description provided for @allAccounts.
  ///
  /// In en, this message translates to:
  /// **'All Accounts'**
  String get allAccounts;

  /// No description provided for @clearFilters.
  ///
  /// In en, this message translates to:
  /// **'Clear Filters'**
  String get clearFilters;

  /// No description provided for @searchSettingsHint.
  ///
  /// In en, this message translates to:
  /// **'Search settings'**
  String get searchSettingsHint;

  /// No description provided for @noSettingsFound.
  ///
  /// In en, this message translates to:
  /// **'No matching settings'**
  String get noSettingsFound;

  /// No description provided for @micBlockedTitle.
  ///
  /// In en, this message translates to:
  /// **'Microphone Blocked'**
  String get micBlockedTitle;

  /// No description provided for @micBlockedDesc.
  ///
  /// In en, this message translates to:
  /// **'You\'ve denied microphone access. Enable it in system settings to use voice input.'**
  String get micBlockedDesc;

  /// No description provided for @noResultsInRangeHint.
  ///
  /// In en, this message translates to:
  /// **'No matches in the selected range.'**
  String get noResultsInRangeHint;

  /// No description provided for @searchAllTime.
  ///
  /// In en, this message translates to:
  /// **'Search all time'**
  String get searchAllTime;

  /// No description provided for @exportRangeTitle.
  ///
  /// In en, this message translates to:
  /// **'Export Range'**
  String get exportRangeTitle;

  /// No description provided for @exportRangeAll.
  ///
  /// In en, this message translates to:
  /// **'All Time'**
  String get exportRangeAll;

  /// No description provided for @exportRangeCustom.
  ///
  /// In en, this message translates to:
  /// **'Custom Range'**
  String get exportRangeCustom;

  /// No description provided for @hapticFeedbackTitle.
  ///
  /// In en, this message translates to:
  /// **'Haptic Feedback'**
  String get hapticFeedbackTitle;

  /// No description provided for @hapticFeedbackDesc.
  ///
  /// In en, this message translates to:
  /// **'Vibrate on taps and actions'**
  String get hapticFeedbackDesc;

  /// No description provided for @transferLabel.
  ///
  /// In en, this message translates to:
  /// **'Transfer'**
  String get transferLabel;

  /// No description provided for @transferBetweenAccounts.
  ///
  /// In en, this message translates to:
  /// **'This is a transfer between my own accounts'**
  String get transferBetweenAccounts;

  /// No description provided for @toAccountLabel.
  ///
  /// In en, this message translates to:
  /// **'To Account'**
  String get toAccountLabel;

  /// No description provided for @transferDesc.
  ///
  /// In en, this message translates to:
  /// **'Moves money between your own accounts — not counted as income or expense'**
  String get transferDesc;

  /// No description provided for @accountsMustDiffer.
  ///
  /// In en, this message translates to:
  /// **'Choose two different accounts'**
  String get accountsMustDiffer;

  /// No description provided for @multiplePeopleMentioned.
  ///
  /// In en, this message translates to:
  /// **'Mentioned more than one person, so this wasn\'t auto-linked. Add the split manually.'**
  String get multiplePeopleMentioned;

  /// No description provided for @syncingTooltip.
  ///
  /// In en, this message translates to:
  /// **'Checking for new bank messages…'**
  String get syncingTooltip;

  /// No description provided for @deleteItemTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete this item?'**
  String get deleteItemTitle;

  /// No description provided for @deleteItemInUseDesc.
  ///
  /// In en, this message translates to:
  /// **'It\'s used by existing transactions — they\'ll keep their current label. This only removes it from the picker.'**
  String get deleteItemInUseDesc;

  /// No description provided for @hideAmounts.
  ///
  /// In en, this message translates to:
  /// **'Hide amounts'**
  String get hideAmounts;

  /// No description provided for @showAmounts.
  ///
  /// In en, this message translates to:
  /// **'Show amounts'**
  String get showAmounts;

  /// No description provided for @currencyChangeWarningTitle.
  ///
  /// In en, this message translates to:
  /// **'Change currency?'**
  String get currencyChangeWarningTitle;

  /// No description provided for @currencyChangeWarningDesc.
  ///
  /// In en, this message translates to:
  /// **'This only changes how amounts are displayed. Existing transaction amounts are not converted.'**
  String get currencyChangeWarningDesc;

  /// No description provided for @transactionTypeLabel.
  ///
  /// In en, this message translates to:
  /// **'Type'**
  String get transactionTypeLabel;

  /// No description provided for @reviewBeforeSaving.
  ///
  /// In en, this message translates to:
  /// **'Review before saving'**
  String get reviewBeforeSaving;

  /// No description provided for @invalidAmount.
  ///
  /// In en, this message translates to:
  /// **'Enter a valid amount greater than zero'**
  String get invalidAmount;

  /// No description provided for @staleTransactionError.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t save that change — please reopen this transaction and try again.'**
  String get staleTransactionError;

  /// No description provided for @alsoAddToMainTransactions.
  ///
  /// In en, this message translates to:
  /// **'Also add to main transactions'**
  String get alsoAddToMainTransactions;

  /// No description provided for @forPersonLabel.
  ///
  /// In en, this message translates to:
  /// **'For {name}'**
  String forPersonLabel(String name);

  /// No description provided for @emptyNameError.
  ///
  /// In en, this message translates to:
  /// **'Please enter a name'**
  String get emptyNameError;

  /// No description provided for @personNameExists.
  ///
  /// In en, this message translates to:
  /// **'A person with this name already exists'**
  String get personNameExists;

  /// No description provided for @todayLabel.
  ///
  /// In en, this message translates to:
  /// **'Today'**
  String get todayLabel;

  /// No description provided for @yesterdayLabel.
  ///
  /// In en, this message translates to:
  /// **'Yesterday'**
  String get yesterdayLabel;

  /// No description provided for @importSmsTitle.
  ///
  /// In en, this message translates to:
  /// **'Import from SMS'**
  String get importSmsTitle;

  /// No description provided for @importSmsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Find past transactions in your SMS inbox'**
  String get importSmsSubtitle;

  /// No description provided for @importRangeAllTitle.
  ///
  /// In en, this message translates to:
  /// **'All messages'**
  String get importRangeAllTitle;

  /// No description provided for @importRangeAllDesc.
  ///
  /// In en, this message translates to:
  /// **'Scan your entire SMS inbox'**
  String get importRangeAllDesc;

  /// No description provided for @importRangeDateTitle.
  ///
  /// In en, this message translates to:
  /// **'From a date'**
  String get importRangeDateTitle;

  /// No description provided for @importRangeDateDesc.
  ///
  /// In en, this message translates to:
  /// **'Scan from a date up to today'**
  String get importRangeDateDesc;

  /// No description provided for @importPickDateHelp.
  ///
  /// In en, this message translates to:
  /// **'Import messages from'**
  String get importPickDateHelp;

  /// No description provided for @importScanning.
  ///
  /// In en, this message translates to:
  /// **'Scanning your messages…'**
  String get importScanning;

  /// No description provided for @importNothingFound.
  ///
  /// In en, this message translates to:
  /// **'No new transactions found'**
  String get importNothingFound;

  /// No description provided for @importNothingFoundDesc.
  ///
  /// In en, this message translates to:
  /// **'No message in this range matched auto-detection, or it\'s already in your history.'**
  String get importNothingFoundDesc;

  /// No description provided for @importPermissionTitle.
  ///
  /// In en, this message translates to:
  /// **'SMS access needed'**
  String get importPermissionTitle;

  /// No description provided for @importPermissionDesc.
  ///
  /// In en, this message translates to:
  /// **'Allow SMS access so Aspends can find your bank and payment messages.'**
  String get importPermissionDesc;

  /// No description provided for @importFoundCount.
  ///
  /// In en, this message translates to:
  /// **'{count} found'**
  String importFoundCount(int count);

  /// No description provided for @importSelectAll.
  ///
  /// In en, this message translates to:
  /// **'Select all'**
  String get importSelectAll;

  /// No description provided for @importDeselectAll.
  ///
  /// In en, this message translates to:
  /// **'Deselect all'**
  String get importDeselectAll;

  /// No description provided for @importConfirmButton.
  ///
  /// In en, this message translates to:
  /// **'Import {count} selected'**
  String importConfirmButton(int count);

  /// No description provided for @importDone.
  ///
  /// In en, this message translates to:
  /// **'Import complete: {count} added'**
  String importDone(int count);

  /// No description provided for @tourWalletsTitle.
  ///
  /// In en, this message translates to:
  /// **'Your Accounts'**
  String get tourWalletsTitle;

  /// No description provided for @tourWalletsDesc.
  ///
  /// In en, this message translates to:
  /// **'Swipe to see each account\'s balance; the list below filters to it. Long-press a card to rename or delete. The last card adds an account.'**
  String get tourWalletsDesc;

  /// No description provided for @tourDetectionTitle.
  ///
  /// In en, this message translates to:
  /// **'Auto-Detection'**
  String get tourDetectionTitle;

  /// No description provided for @tourDetectionDesc.
  ///
  /// In en, this message translates to:
  /// **'Bank SMS and payment notifications are logged automatically. Tap to review what was found.'**
  String get tourDetectionDesc;

  /// No description provided for @tourSearchTitle.
  ///
  /// In en, this message translates to:
  /// **'Search & Filter'**
  String get tourSearchTitle;

  /// No description provided for @tourSearchDesc.
  ///
  /// In en, this message translates to:
  /// **'Search your transactions, or tap the filter button to sort and filter by category or account.'**
  String get tourSearchDesc;

  /// No description provided for @tourHomeTxTitle.
  ///
  /// In en, this message translates to:
  /// **'Transaction Details'**
  String get tourHomeTxTitle;

  /// No description provided for @tourHomeTxDesc.
  ///
  /// In en, this message translates to:
  /// **'Tap a transaction to see its details, then edit or delete it.'**
  String get tourHomeTxDesc;

  /// No description provided for @tourPeopleSearchTitle.
  ///
  /// In en, this message translates to:
  /// **'Search & Sort'**
  String get tourPeopleSearchTitle;

  /// No description provided for @tourPeopleSearchDesc.
  ///
  /// In en, this message translates to:
  /// **'Find someone by name, or tap the filter button to sort by name or by balance.'**
  String get tourPeopleSearchDesc;

  /// No description provided for @tourPersonSummaryTitle.
  ///
  /// In en, this message translates to:
  /// **'Who Owes Whom'**
  String get tourPersonSummaryTitle;

  /// No description provided for @tourPersonSummaryDesc.
  ///
  /// In en, this message translates to:
  /// **'Shows whether they owe you or you owe them, and the running total.'**
  String get tourPersonSummaryDesc;

  /// No description provided for @tourRequestMoneyTitle.
  ///
  /// In en, this message translates to:
  /// **'Request Money'**
  String get tourRequestMoneyTitle;

  /// No description provided for @tourRequestMoneyDesc.
  ///
  /// In en, this message translates to:
  /// **'Show a UPI QR code so they can pay you right away.'**
  String get tourRequestMoneyDesc;

  /// No description provided for @tourPersonSortTitle.
  ///
  /// In en, this message translates to:
  /// **'Sort the History'**
  String get tourPersonSortTitle;

  /// No description provided for @tourPersonSortDesc.
  ///
  /// In en, this message translates to:
  /// **'Order transactions by most recent, oldest, highest or lowest amount.'**
  String get tourPersonSortDesc;

  /// No description provided for @tourPersonActionsTitle.
  ///
  /// In en, this message translates to:
  /// **'Add & Settle'**
  String get tourPersonActionsTitle;

  /// No description provided for @tourPersonActionsDesc.
  ///
  /// In en, this message translates to:
  /// **'Tap + when they owe you more, or − when you owe them more. Settle Balance squares up the total.'**
  String get tourPersonActionsDesc;

  /// No description provided for @tourChartsRangeTitle.
  ///
  /// In en, this message translates to:
  /// **'Pick a Period'**
  String get tourChartsRangeTitle;

  /// No description provided for @tourChartsRangeDesc.
  ///
  /// In en, this message translates to:
  /// **'Switch between All, Day, Week, Month and Year — everything below follows.'**
  String get tourChartsRangeDesc;

  /// No description provided for @tourChartsStatsTitle.
  ///
  /// In en, this message translates to:
  /// **'Income & Expenses'**
  String get tourChartsStatsTitle;

  /// No description provided for @tourChartsStatsDesc.
  ///
  /// In en, this message translates to:
  /// **'Tap either card to see the transactions behind the total.'**
  String get tourChartsStatsDesc;

  /// No description provided for @tourChartsTabsTitle.
  ///
  /// In en, this message translates to:
  /// **'Explore the Charts'**
  String get tourChartsTabsTitle;

  /// No description provided for @tourChartsTabsDesc.
  ///
  /// In en, this message translates to:
  /// **'Touch a bar to see its figures, and tap a category further down to filter the history.'**
  String get tourChartsTabsDesc;

  /// No description provided for @tourSettingsSearchTitle.
  ///
  /// In en, this message translates to:
  /// **'Search Settings'**
  String get tourSettingsSearchTitle;

  /// No description provided for @tourSettingsSearchDesc.
  ///
  /// In en, this message translates to:
  /// **'Type to jump straight to any setting.'**
  String get tourSettingsSearchDesc;

  /// No description provided for @tourSettingsDetectionTitle.
  ///
  /// In en, this message translates to:
  /// **'Auto-Detection'**
  String get tourSettingsDetectionTitle;

  /// No description provided for @tourSettingsDetectionDesc.
  ///
  /// In en, this message translates to:
  /// **'Turn on automatic detection from bank SMS and notifications. Everything stays on your phone.'**
  String get tourSettingsDetectionDesc;

  /// No description provided for @tourSettingsBackupTitle.
  ///
  /// In en, this message translates to:
  /// **'Back Up Your Data'**
  String get tourSettingsBackupTitle;

  /// No description provided for @tourSettingsBackupDesc.
  ///
  /// In en, this message translates to:
  /// **'There\'s no account or server, so make a full backup here to keep your data safe.'**
  String get tourSettingsBackupDesc;

  /// No description provided for @tourSettingsReplayTitle.
  ///
  /// In en, this message translates to:
  /// **'Replay These Tips'**
  String get tourSettingsReplayTitle;

  /// No description provided for @tourSettingsReplayDesc.
  ///
  /// In en, this message translates to:
  /// **'Tap here any time to see every tour again.'**
  String get tourSettingsReplayDesc;

  /// No description provided for @budgets.
  ///
  /// In en, this message translates to:
  /// **'Budgets'**
  String get budgets;

  /// No description provided for @categoryBudgets.
  ///
  /// In en, this message translates to:
  /// **'Category Budgets'**
  String get categoryBudgets;

  /// No description provided for @categoryBudgetsDesc.
  ///
  /// In en, this message translates to:
  /// **'Set a spending limit for each category'**
  String get categoryBudgetsDesc;

  /// No description provided for @categoryBudgetsCount.
  ///
  /// In en, this message translates to:
  /// **'Active budgets: {count}'**
  String categoryBudgetsCount(int count);

  /// No description provided for @addBudget.
  ///
  /// In en, this message translates to:
  /// **'Add Budget'**
  String get addBudget;

  /// No description provided for @editBudget.
  ///
  /// In en, this message translates to:
  /// **'Edit Budget'**
  String get editBudget;

  /// No description provided for @periodWeekly.
  ///
  /// In en, this message translates to:
  /// **'Weekly'**
  String get periodWeekly;

  /// No description provided for @periodMonthly.
  ///
  /// In en, this message translates to:
  /// **'Monthly'**
  String get periodMonthly;

  /// No description provided for @periodYearly.
  ///
  /// In en, this message translates to:
  /// **'Yearly'**
  String get periodYearly;

  /// No description provided for @budgetSpentOf.
  ///
  /// In en, this message translates to:
  /// **'{spent} of {limit}'**
  String budgetSpentOf(String spent, String limit);

  /// No description provided for @budgetLeft.
  ///
  /// In en, this message translates to:
  /// **'{amount} left'**
  String budgetLeft(String amount);

  /// No description provided for @budgetDaysLeft.
  ///
  /// In en, this message translates to:
  /// **'Days left in this period: {count}'**
  String budgetDaysLeft(int count);

  /// No description provided for @budgetDailyAllowance.
  ///
  /// In en, this message translates to:
  /// **'You can spend {amount} per day'**
  String budgetDailyAllowance(String amount);

  /// No description provided for @budgetNoBudgetsTitle.
  ///
  /// In en, this message translates to:
  /// **'No category budgets yet'**
  String get budgetNoBudgetsTitle;

  /// No description provided for @budgetNoBudgetsDesc.
  ///
  /// In en, this message translates to:
  /// **'Add a limit for a category and see what is left as you spend.'**
  String get budgetNoBudgetsDesc;

  /// No description provided for @budgetDuplicate.
  ///
  /// In en, this message translates to:
  /// **'This category already has a budget for that period'**
  String get budgetDuplicate;

  /// No description provided for @budgetSaved.
  ///
  /// In en, this message translates to:
  /// **'Budget saved'**
  String get budgetSaved;

  /// No description provided for @deleteBudgetTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete this budget?'**
  String get deleteBudgetTitle;

  /// No description provided for @deleteBudgetDesc.
  ///
  /// In en, this message translates to:
  /// **'Your transactions are not affected.'**
  String get deleteBudgetDesc;

  /// No description provided for @selectCategoryPrompt.
  ///
  /// In en, this message translates to:
  /// **'Select a category'**
  String get selectCategoryPrompt;

  /// No description provided for @budgetBiggestExpenses.
  ///
  /// In en, this message translates to:
  /// **'Biggest expenses'**
  String get budgetBiggestExpenses;

  /// No description provided for @budgetNoSpendingYet.
  ///
  /// In en, this message translates to:
  /// **'Nothing spent in this period yet'**
  String get budgetNoSpendingYet;

  /// No description provided for @backupProtectTitle.
  ///
  /// In en, this message translates to:
  /// **'Protect this backup?'**
  String get backupProtectTitle;

  /// No description provided for @backupProtectDesc.
  ///
  /// In en, this message translates to:
  /// **'Add a password to encrypt the backup file, or leave it empty to save without one. A forgotten password cannot be recovered.'**
  String get backupProtectDesc;

  /// No description provided for @backupPasswordOptionalLabel.
  ///
  /// In en, this message translates to:
  /// **'Password (optional)'**
  String get backupPasswordOptionalLabel;

  /// No description provided for @backupPasswordRepeatLabel.
  ///
  /// In en, this message translates to:
  /// **'Repeat password'**
  String get backupPasswordRepeatLabel;

  /// No description provided for @backupPasswordMismatch.
  ///
  /// In en, this message translates to:
  /// **'Passwords do not match'**
  String get backupPasswordMismatch;

  /// No description provided for @backupPasswordTooShort.
  ///
  /// In en, this message translates to:
  /// **'Use at least 8 characters'**
  String get backupPasswordTooShort;

  /// No description provided for @backupCreateAction.
  ///
  /// In en, this message translates to:
  /// **'Create backup'**
  String get backupCreateAction;

  /// No description provided for @backupPasswordNeededTitle.
  ///
  /// In en, this message translates to:
  /// **'Backup password'**
  String get backupPasswordNeededTitle;

  /// No description provided for @backupPasswordNeededDesc.
  ///
  /// In en, this message translates to:
  /// **'This backup is password protected.'**
  String get backupPasswordNeededDesc;

  /// No description provided for @backupPasswordWrong.
  ///
  /// In en, this message translates to:
  /// **'That password did not open the backup'**
  String get backupPasswordWrong;

  /// No description provided for @passwordLabel.
  ///
  /// In en, this message translates to:
  /// **'Password'**
  String get passwordLabel;

  /// No description provided for @restoreAction.
  ///
  /// In en, this message translates to:
  /// **'Restore'**
  String get restoreAction;

  /// No description provided for @goals.
  ///
  /// In en, this message translates to:
  /// **'Goals'**
  String get goals;

  /// No description provided for @goalsDesc.
  ///
  /// In en, this message translates to:
  /// **'Save for something and tick off what you buy'**
  String get goalsDesc;

  /// No description provided for @goalsCount.
  ///
  /// In en, this message translates to:
  /// **'Goals: {count}'**
  String goalsCount(int count);

  /// No description provided for @addGoal.
  ///
  /// In en, this message translates to:
  /// **'Add Goal'**
  String get addGoal;

  /// No description provided for @editGoal.
  ///
  /// In en, this message translates to:
  /// **'Edit Goal'**
  String get editGoal;

  /// No description provided for @goalTitleLabel.
  ///
  /// In en, this message translates to:
  /// **'What is it for?'**
  String get goalTitleLabel;

  /// No description provided for @goalTargetLabel.
  ///
  /// In en, this message translates to:
  /// **'Target amount (optional)'**
  String get goalTargetLabel;

  /// No description provided for @goalTargetHelp.
  ///
  /// In en, this message translates to:
  /// **'Leave empty to use the checklist total'**
  String get goalTargetHelp;

  /// No description provided for @goalDeadlineLabel.
  ///
  /// In en, this message translates to:
  /// **'Target date'**
  String get goalDeadlineLabel;

  /// No description provided for @goalNoDeadline.
  ///
  /// In en, this message translates to:
  /// **'No target date'**
  String get goalNoDeadline;

  /// No description provided for @goalNoGoalsTitle.
  ///
  /// In en, this message translates to:
  /// **'No goals yet'**
  String get goalNoGoalsTitle;

  /// No description provided for @goalNoGoalsDesc.
  ///
  /// In en, this message translates to:
  /// **'Create a goal for a trip, a gadget or a wedding, list what you need and watch it fill up.'**
  String get goalNoGoalsDesc;

  /// No description provided for @goalSaved.
  ///
  /// In en, this message translates to:
  /// **'Goal saved'**
  String get goalSaved;

  /// No description provided for @deleteGoalTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete this goal?'**
  String get deleteGoalTitle;

  /// No description provided for @deleteGoalDesc.
  ///
  /// In en, this message translates to:
  /// **'Its checklist will be deleted too.'**
  String get deleteGoalDesc;

  /// No description provided for @goalFundedOf.
  ///
  /// In en, this message translates to:
  /// **'{funded} of {target}'**
  String goalFundedOf(String funded, String target);

  /// No description provided for @goalSavedLabel.
  ///
  /// In en, this message translates to:
  /// **'Set aside'**
  String get goalSavedLabel;

  /// No description provided for @goalBoughtLabel.
  ///
  /// In en, this message translates to:
  /// **'Bought'**
  String get goalBoughtLabel;

  /// No description provided for @goalRemainingLabel.
  ///
  /// In en, this message translates to:
  /// **'Still needed'**
  String get goalRemainingLabel;

  /// No description provided for @goalPerMonth.
  ///
  /// In en, this message translates to:
  /// **'Set aside {amount} a month to get there in time'**
  String goalPerMonth(String amount);

  /// No description provided for @goalDaysLeft.
  ///
  /// In en, this message translates to:
  /// **'Days left: {count}'**
  String goalDaysLeft(int count);

  /// No description provided for @goalOverdue.
  ///
  /// In en, this message translates to:
  /// **'Past its target date'**
  String get goalOverdue;

  /// No description provided for @goalReached.
  ///
  /// In en, this message translates to:
  /// **'Goal reached'**
  String get goalReached;

  /// No description provided for @goalUpdateSavings.
  ///
  /// In en, this message translates to:
  /// **'Update savings'**
  String get goalUpdateSavings;

  /// No description provided for @goalSavingsLabel.
  ///
  /// In en, this message translates to:
  /// **'Amount set aside'**
  String get goalSavingsLabel;

  /// No description provided for @goalChecklist.
  ///
  /// In en, this message translates to:
  /// **'Checklist'**
  String get goalChecklist;

  /// No description provided for @goalChecklistProgress.
  ///
  /// In en, this message translates to:
  /// **'{done} of {total} done'**
  String goalChecklistProgress(int done, int total);

  /// No description provided for @addItem.
  ///
  /// In en, this message translates to:
  /// **'Add item'**
  String get addItem;

  /// No description provided for @editItem.
  ///
  /// In en, this message translates to:
  /// **'Edit item'**
  String get editItem;

  /// No description provided for @goalItemTitleLabel.
  ///
  /// In en, this message translates to:
  /// **'Item'**
  String get goalItemTitleLabel;

  /// No description provided for @goalItemPriceLabel.
  ///
  /// In en, this message translates to:
  /// **'Price (optional)'**
  String get goalItemPriceLabel;

  /// No description provided for @goalItemLinkLabel.
  ///
  /// In en, this message translates to:
  /// **'Shop or link (optional)'**
  String get goalItemLinkLabel;

  /// No description provided for @goalNoItems.
  ///
  /// In en, this message translates to:
  /// **'Nothing on the checklist yet'**
  String get goalNoItems;

  /// No description provided for @goalItemRequired.
  ///
  /// In en, this message translates to:
  /// **'Enter a name'**
  String get goalItemRequired;

  /// No description provided for @sortAdded.
  ///
  /// In en, this message translates to:
  /// **'Order added'**
  String get sortAdded;

  /// No description provided for @sortPendingFirst.
  ///
  /// In en, this message translates to:
  /// **'Not bought first'**
  String get sortPendingFirst;

  /// No description provided for @sortCheapest.
  ///
  /// In en, this message translates to:
  /// **'Cheapest'**
  String get sortCheapest;

  /// No description provided for @sortMostExpensive.
  ///
  /// In en, this message translates to:
  /// **'Most expensive'**
  String get sortMostExpensive;

  /// No description provided for @goalLogExpense.
  ///
  /// In en, this message translates to:
  /// **'Add as expense'**
  String get goalLogExpense;

  /// No description provided for @goalItemBought.
  ///
  /// In en, this message translates to:
  /// **'Marked “{title}” as bought'**
  String goalItemBought(String title);

  /// No description provided for @pinGoal.
  ///
  /// In en, this message translates to:
  /// **'Pin to home'**
  String get pinGoal;

  /// No description provided for @unpinGoal.
  ///
  /// In en, this message translates to:
  /// **'Unpin from home'**
  String get unpinGoal;

  /// No description provided for @openLink.
  ///
  /// In en, this message translates to:
  /// **'Open link'**
  String get openLink;

  /// No description provided for @paste.
  ///
  /// In en, this message translates to:
  /// **'Paste'**
  String get paste;

  /// No description provided for @netFlowTitle.
  ///
  /// In en, this message translates to:
  /// **'Net flow'**
  String get netFlowTitle;

  /// No description provided for @netFlowDesc.
  ///
  /// In en, this message translates to:
  /// **'Running total of income minus spending'**
  String get netFlowDesc;

  /// No description provided for @netFlowNeedsMoreDays.
  ///
  /// In en, this message translates to:
  /// **'Add transactions on more than one day to see the trend'**
  String get netFlowNeedsMoreDays;

  /// No description provided for @savingsRate.
  ///
  /// In en, this message translates to:
  /// **'Savings rate'**
  String get savingsRate;

  /// No description provided for @spendingVsPrevious.
  ///
  /// In en, this message translates to:
  /// **'Spending vs previous period'**
  String get spendingVsPrevious;

  /// No description provided for @recurringTitle.
  ///
  /// In en, this message translates to:
  /// **'Recurring transactions'**
  String get recurringTitle;

  /// No description provided for @recurringDesc.
  ///
  /// In en, this message translates to:
  /// **'Rent, salary, subscriptions — recorded for you on schedule'**
  String get recurringDesc;

  /// No description provided for @recurringCount.
  ///
  /// In en, this message translates to:
  /// **'Active: {count}'**
  String recurringCount(int count);

  /// No description provided for @addRecurring.
  ///
  /// In en, this message translates to:
  /// **'Add recurring'**
  String get addRecurring;

  /// No description provided for @editRecurring.
  ///
  /// In en, this message translates to:
  /// **'Edit recurring'**
  String get editRecurring;

  /// No description provided for @recurringNameLabel.
  ///
  /// In en, this message translates to:
  /// **'Name (e.g. Rent)'**
  String get recurringNameLabel;

  /// No description provided for @recurringNextDateLabel.
  ///
  /// In en, this message translates to:
  /// **'Next date'**
  String get recurringNextDateLabel;

  /// No description provided for @recurringEndDateLabel.
  ///
  /// In en, this message translates to:
  /// **'Ends'**
  String get recurringEndDateLabel;

  /// No description provided for @recurringNoEnd.
  ///
  /// In en, this message translates to:
  /// **'Never'**
  String get recurringNoEnd;

  /// No description provided for @recurringAutoPostTitle.
  ///
  /// In en, this message translates to:
  /// **'Add automatically'**
  String get recurringAutoPostTitle;

  /// No description provided for @recurringAutoPostOnDesc.
  ///
  /// In en, this message translates to:
  /// **'Recorded in your transactions when the date arrives'**
  String get recurringAutoPostOnDesc;

  /// No description provided for @recurringAutoPostOffDesc.
  ///
  /// In en, this message translates to:
  /// **'You\'ll be reminded and can record or skip it'**
  String get recurringAutoPostOffDesc;

  /// No description provided for @recurringSaved.
  ///
  /// In en, this message translates to:
  /// **'Recurring transaction saved'**
  String get recurringSaved;

  /// No description provided for @deleteRecurringTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete this recurring transaction?'**
  String get deleteRecurringTitle;

  /// No description provided for @deleteRecurringDesc.
  ///
  /// In en, this message translates to:
  /// **'Transactions it already added are kept.'**
  String get deleteRecurringDesc;

  /// No description provided for @recurringEmptyTitle.
  ///
  /// In en, this message translates to:
  /// **'Nothing recurring yet'**
  String get recurringEmptyTitle;

  /// No description provided for @recurringEmptyDesc.
  ///
  /// In en, this message translates to:
  /// **'Add rent, salary or a subscription once and it keeps being recorded on schedule.'**
  String get recurringEmptyDesc;

  /// No description provided for @recurringDueNow.
  ///
  /// In en, this message translates to:
  /// **'Due now'**
  String get recurringDueNow;

  /// No description provided for @recurringAllRules.
  ///
  /// In en, this message translates to:
  /// **'All recurring'**
  String get recurringAllRules;

  /// No description provided for @recurringWaitingCount.
  ///
  /// In en, this message translates to:
  /// **'Occurrences waiting: {count}'**
  String recurringWaitingCount(int count);

  /// No description provided for @recurringRecordNow.
  ///
  /// In en, this message translates to:
  /// **'Record'**
  String get recurringRecordNow;

  /// No description provided for @recurringRecorded.
  ///
  /// In en, this message translates to:
  /// **'Transaction recorded'**
  String get recurringRecorded;

  /// No description provided for @recurringNextOn.
  ///
  /// In en, this message translates to:
  /// **'Next: {date}'**
  String recurringNextOn(String date);

  /// No description provided for @recurringPaused.
  ///
  /// In en, this message translates to:
  /// **'Paused'**
  String get recurringPaused;

  /// No description provided for @recurringDueTitle.
  ///
  /// In en, this message translates to:
  /// **'Due today: {name}'**
  String recurringDueTitle(String name);

  /// No description provided for @recurringPostedCount.
  ///
  /// In en, this message translates to:
  /// **'Recurring transactions recorded: {count}'**
  String recurringPostedCount(int count);

  /// No description provided for @periodDaily.
  ///
  /// In en, this message translates to:
  /// **'Daily'**
  String get periodDaily;

  /// No description provided for @selectAccountPrompt.
  ///
  /// In en, this message translates to:
  /// **'Select an account'**
  String get selectAccountPrompt;

  /// No description provided for @remindersSection.
  ///
  /// In en, this message translates to:
  /// **'Reminders & Recurring'**
  String get remindersSection;

  /// No description provided for @dailyReminderSettingTitle.
  ///
  /// In en, this message translates to:
  /// **'Daily reminder'**
  String get dailyReminderSettingTitle;

  /// No description provided for @dailyReminderSettingDesc.
  ///
  /// In en, this message translates to:
  /// **'Every day at {time}'**
  String dailyReminderSettingDesc(String time);

  /// No description provided for @dailyReminderOffDesc.
  ///
  /// In en, this message translates to:
  /// **'Get a nudge to log your spending'**
  String get dailyReminderOffDesc;

  /// No description provided for @dailyReminderTitle.
  ///
  /// In en, this message translates to:
  /// **'Log today\'s spending'**
  String get dailyReminderTitle;

  /// No description provided for @dailyReminderBody.
  ///
  /// In en, this message translates to:
  /// **'Take a moment to add today\'s transactions.'**
  String get dailyReminderBody;

  /// No description provided for @remindersChannelName.
  ///
  /// In en, this message translates to:
  /// **'Reminders'**
  String get remindersChannelName;

  /// No description provided for @notificationsDenied.
  ///
  /// In en, this message translates to:
  /// **'Notifications are turned off for Aspends. Allow them in system settings to get reminders.'**
  String get notificationsDenied;

  /// No description provided for @subcategoryOfLabel.
  ///
  /// In en, this message translates to:
  /// **'Sub-category of'**
  String get subcategoryOfLabel;

  /// No description provided for @subcategoryNone.
  ///
  /// In en, this message translates to:
  /// **'None (top level)'**
  String get subcategoryNone;

  /// No description provided for @budgetIncludes.
  ///
  /// In en, this message translates to:
  /// **'Includes: {names}'**
  String budgetIncludes(String names);

  /// No description provided for @walletCurrencyTitle.
  ///
  /// In en, this message translates to:
  /// **'Currency for {wallet}'**
  String walletCurrencyTitle(String wallet);

  /// No description provided for @walletCurrencyDesc.
  ///
  /// In en, this message translates to:
  /// **'Amounts in this wallet are entered and shown in this currency.'**
  String get walletCurrencyDesc;

  /// No description provided for @exchangeRateLabel.
  ///
  /// In en, this message translates to:
  /// **'1 {code} in {base}'**
  String exchangeRateLabel(String code, String base);

  /// No description provided for @exchangeRateHelp.
  ///
  /// In en, this message translates to:
  /// **'Used to include this wallet in totals, budgets and charts. Nothing is fetched online — update it whenever you like.'**
  String get exchangeRateHelp;

  /// No description provided for @exchangeRateInvalid.
  ///
  /// In en, this message translates to:
  /// **'Enter a rate greater than zero'**
  String get exchangeRateInvalid;

  /// No description provided for @walletCurrencySaved.
  ///
  /// In en, this message translates to:
  /// **'Wallet currency updated'**
  String get walletCurrencySaved;

  /// No description provided for @appColorDefault.
  ///
  /// In en, this message translates to:
  /// **'Default'**
  String get appColorDefault;

  /// No description provided for @adaptiveColorDesc.
  ///
  /// In en, this message translates to:
  /// **'Uses your system colours. On Android 12 and later they follow your wallpaper.'**
  String get adaptiveColorDesc;

  /// No description provided for @netLabel.
  ///
  /// In en, this message translates to:
  /// **'Net'**
  String get netLabel;

  /// No description provided for @incomeVsSpendingTitle.
  ///
  /// In en, this message translates to:
  /// **'Income vs spending'**
  String get incomeVsSpendingTitle;

  /// No description provided for @spendingByCategoryTitle.
  ///
  /// In en, this message translates to:
  /// **'Spending by category'**
  String get spendingByCategoryTitle;

  /// No description provided for @spendingByCategoryDesc.
  ///
  /// In en, this message translates to:
  /// **'Tap a category to filter the history below'**
  String get spendingByCategoryDesc;

  /// No description provided for @weekdayTitle.
  ///
  /// In en, this message translates to:
  /// **'When you spend'**
  String get weekdayTitle;

  /// No description provided for @weekdayDesc.
  ///
  /// In en, this message translates to:
  /// **'Total spending by day of the week'**
  String get weekdayDesc;

  /// No description provided for @showAll.
  ///
  /// In en, this message translates to:
  /// **'Show all {count}'**
  String showAll(int count);

  /// No description provided for @showLess.
  ///
  /// In en, this message translates to:
  /// **'Show less'**
  String get showLess;

  /// No description provided for @vsPreviousPeriod.
  ///
  /// In en, this message translates to:
  /// **'vs previous'**
  String get vsPreviousPeriod;

  /// No description provided for @previousPeriod.
  ///
  /// In en, this message translates to:
  /// **'Previous period'**
  String get previousPeriod;

  /// No description provided for @nextPeriod.
  ///
  /// In en, this message translates to:
  /// **'Next period'**
  String get nextPeriod;

  /// No description provided for @jumpToCurrent.
  ///
  /// In en, this message translates to:
  /// **'Go to current period'**
  String get jumpToCurrent;

  /// No description provided for @aboutRate.
  ///
  /// In en, this message translates to:
  /// **'Rate'**
  String get aboutRate;

  /// No description provided for @aboutShare.
  ///
  /// In en, this message translates to:
  /// **'Share'**
  String get aboutShare;

  /// No description provided for @aboutSource.
  ///
  /// In en, this message translates to:
  /// **'Source'**
  String get aboutSource;

  /// No description provided for @aboutSupport.
  ///
  /// In en, this message translates to:
  /// **'Support'**
  String get aboutSupport;

  /// No description provided for @aboutShareText.
  ///
  /// In en, this message translates to:
  /// **'I track my spending with Aspends — private, offline and free: {url}'**
  String aboutShareText(String url);

  /// No description provided for @aboutVersion.
  ///
  /// In en, this message translates to:
  /// **'Version'**
  String get aboutVersion;

  /// No description provided for @aboutVersionCopied.
  ///
  /// In en, this message translates to:
  /// **'Version copied'**
  String get aboutVersionCopied;

  /// No description provided for @navTabSemantic.
  ///
  /// In en, this message translates to:
  /// **'{label} tab'**
  String navTabSemantic(String label);

  /// No description provided for @pressBackAgainToExit.
  ///
  /// In en, this message translates to:
  /// **'Press back again to exit'**
  String get pressBackAgainToExit;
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
        'ar',
        'de',
        'en',
        'es',
        'fa',
        'fr',
        'hi',
        'ja',
        'pt',
        'ru',
        'zh'
      ].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'ar':
      return AppLocalizationsAr();
    case 'de':
      return AppLocalizationsDe();
    case 'en':
      return AppLocalizationsEn();
    case 'es':
      return AppLocalizationsEs();
    case 'fa':
      return AppLocalizationsFa();
    case 'fr':
      return AppLocalizationsFr();
    case 'hi':
      return AppLocalizationsHi();
    case 'ja':
      return AppLocalizationsJa();
    case 'pt':
      return AppLocalizationsPt();
    case 'ru':
      return AppLocalizationsRu();
    case 'zh':
      return AppLocalizationsZh();
  }

  throw FlutterError(
      'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
      'an issue with the localizations generation tool. Please file an issue '
      'on GitHub with a reproducible sample app and the gen-l10n configuration '
      'that was used.');
}
