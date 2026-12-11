// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appName => 'Aspends';

  @override
  String get appTagline => 'Smart spending, simplified.';

  @override
  String get totalBalance => 'Total Balance';

  @override
  String get income => 'Income';

  @override
  String get expense => 'Expense';

  @override
  String get monthlyBudget => 'Monthly Budget';

  @override
  String get transactions => 'Transactions';

  @override
  String get recentTransactions => 'Recent Transactions';

  @override
  String get seeAll => 'See All';

  @override
  String get settings => 'Settings';

  @override
  String get language => 'Language';

  @override
  String get theme => 'Theme';

  @override
  String get darkMode => 'Dark Mode';

  @override
  String get lightMode => 'Light Mode';

  @override
  String get systemDefault => 'System Default';

  @override
  String get adaptiveColor => 'Adaptive Color';

  @override
  String get customColor => 'Custom Color';

  @override
  String get backup => 'Backup & Restore';

  @override
  String get export => 'Export Data';

  @override
  String get import => 'Import Data';

  @override
  String get privacyPolicy => 'Privacy Policy';

  @override
  String get telegramSupport => 'Telegram Support';

  @override
  String get addTransaction => 'Add Transaction';

  @override
  String get editTransaction => 'Edit Transaction';

  @override
  String get deleteTransaction => 'Delete Transaction';

  @override
  String get amount => 'Amount';

  @override
  String get category => 'Category';

  @override
  String get account => 'Account';

  @override
  String get date => 'Date';

  @override
  String get note => 'Note (Optional)';

  @override
  String get save => 'Save';

  @override
  String get cancel => 'Cancel';

  @override
  String get delete => 'Delete';

  @override
  String get search => 'Search transactions...';

  @override
  String get noTransactions => 'No transactions found';

  @override
  String get voiceInput => 'Voice Input';

  @override
  String get speechUnavailable => 'Speech recognition unavailable';

  @override
  String get microPermissionDenied => 'Microphone permission denied';

  @override
  String get microPermissionTitle => 'Microphone Access Required';

  @override
  String get microPermissionDesc =>
      'Aspends requires microphone access to let you input transaction details via voice commands. Your voice inputs are parsed completely offline on your device and are never uploaded or shared.';

  @override
  String get microPermissionGrant => 'Enable Voice';

  @override
  String get appearance => 'Appearance';

  @override
  String get security => 'Security';

  @override
  String get autoDetection => 'Auto Transaction Detection';

  @override
  String get backupExport => 'Backup & Export';

  @override
  String get dataManagement => 'Data Management';

  @override
  String get budgetingBalance => 'Budgeting & Balance';

  @override
  String get customDropdowns => 'Custom Dropdown Items';

  @override
  String get appInformation => 'App Information';

  @override
  String get developedBy => 'Developed with ❤️ by Sthrnilshaa';

  @override
  String get chooseTheme => 'Choose your preferred theme';

  @override
  String get appLock => 'App Lock';

  @override
  String get appLockDesc => 'Require device authentication to open app';

  @override
  String get upiId => 'UPI ID';

  @override
  String get upiIdDesc => 'Set your UPI ID for money requests';

  @override
  String get upiName => 'Display Name';

  @override
  String get upiNameDesc => 'Optional: Name shown in UPI request';

  @override
  String get personUpiIdHelp =>
      'UPI is India\'s instant payment network (format: name@bank). This field only appears while your app currency is set to Indian Rupee (₹).';

  @override
  String get analytics => 'Analytics';

  @override
  String get people => 'Peoples';

  @override
  String get charts => 'Charts';

  @override
  String get sortBy => 'Sort By';

  @override
  String get holdToRecord => 'Hold to record transaction';

  @override
  String get couldNotFindAmount =>
      'Couldn\'t find amount. Try: \'Spent 500 on Food\'';

  @override
  String savedAmount(String amount, String category) {
    return 'Saved $amount for $category';
  }

  @override
  String logsDeleted(int count) {
    return 'Deleted $count logs';
  }

  @override
  String patternsIgnored(int count) {
    return 'Permanently ignored $count patterns';
  }

  @override
  String transactionsCount(int count) {
    return '$count transactions';
  }

  @override
  String get recheckComplete => 'Recheck complete';

  @override
  String get aboutApp => 'About Aspends';

  @override
  String get developerDesigner => 'Developer & Designer';

  @override
  String get leadDesigner => 'Lead Designer';

  @override
  String get developer => 'Developer';

  @override
  String get supportLegal => 'Support & Legal';

  @override
  String get privacyPolicyDesc => 'Read our privacy policy document';

  @override
  String get helpSupport => 'Help & Support';

  @override
  String get telegramSupportDesc => 'Join our Telegram for support';

  @override
  String get projectInfo => 'Project Info';

  @override
  String get openSource => 'Open Source';

  @override
  String get openSourceDesc => 'Proudly open source on GitHub';

  @override
  String get licenses => 'Open Source Licenses';

  @override
  String get licensesDesc => 'View third-party licenses used in this app';

  @override
  String get rateApp => 'Rate Aspends';

  @override
  String get rateAppDesc => 'Support us with a 5-star rating';

  @override
  String get couldNotLaunchUrl => 'Could not launch URL';

  @override
  String errorWithDetails(String error) {
    return 'Error: $error';
  }

  @override
  String get madeWithLove => 'Made with ❤️ for better finance';

  @override
  String get howAspendWorks => 'HOW ASPEND WORKS';

  @override
  String get howItWorksTitle1 => '1. Intelligent Interception';

  @override
  String get howItWorksDesc1 =>
      'A secure, battery-optimized background service listens for incoming SMS and banking notifications.';

  @override
  String get howItWorksTitle2 => '2. Zero-Cloud Local Parsing';

  @override
  String get howItWorksDesc2 =>
      'Smart offline algorithms extract amounts, categories, and merchants instantly—100% on your device.';

  @override
  String get howItWorksTitle3 => '3. Offline Auto-Recovery';

  @override
  String get howItWorksDesc3 =>
      'Every time you open or resume Aspend, it auto-scans history for missed transactions during your absence.';

  @override
  String get howItWorksTitle4 => '4. Ultimate Privacy Lock';

  @override
  String get howItWorksDesc4 =>
      'No servers, no web requests. Your financial data is protected locally inside encrypted Hive storage.';

  @override
  String get autoDetectionSetup => 'Auto-Detection Setup';

  @override
  String get autoDetectionSetupDesc =>
      'To detect transactions automatically, Aspends needs SMS permission. Notification access is optional and also picks up alerts from payment apps. Everything is read on your device, fully offline — your messages are never uploaded or shared.';

  @override
  String get notificationAccess => '2. Notification Access (Optional)';

  @override
  String get notificationAccessDesc =>
      'Allows reading transaction notification alerts from bank and payment apps to record them automatically.';

  @override
  String get smsPermission => '1. SMS Permission';

  @override
  String get smsPermissionDesc =>
      'Allows reading incoming transaction SMS alerts from your banks to record them automatically.';

  @override
  String get finishSetup => 'Finish Setup';

  @override
  String get grant => 'Grant';

  @override
  String get appNameShort => 'Aspends';

  @override
  String get splashTagline => 'Smart Money Management';

  @override
  String get budget => 'Budget';

  @override
  String overBudgetBy(String amount) {
    return '⚠️ Over by $amount';
  }

  @override
  String get balanceDetailsTitle => 'Balance Details';

  @override
  String get editBalanceTitle => 'Edit Balance';

  @override
  String get tapHoldToEditBalance => 'Tap and hold to edit balance';

  @override
  String get longPressBalanceCardHint =>
      'Long press the balance card on the home screen';

  @override
  String get newBalanceLabel => 'New Balance';

  @override
  String get viewAll => 'View all';

  @override
  String get searchHint => 'Search categories or notes...';

  @override
  String get emptyWalletTitle => 'Your wallet is quiet';

  @override
  String get emptyWalletDesc =>
      'Start by adding a transaction manually or enable auto-detection to track your spending effortlessly.';

  @override
  String get addPerson => 'Add Person';

  @override
  String get addNewPerson => 'Add New Person';

  @override
  String get editPerson => 'Edit Person';

  @override
  String get addPhoto => 'Add Photo';

  @override
  String get personName => 'Person Name';

  @override
  String get youGet => 'You Own';

  @override
  String get youGive => 'You Borrow';

  @override
  String get youWillGet => 'You will Own';

  @override
  String get youWillGive => 'You will Borrow';

  @override
  String get noPeopleYet => 'No people added yet';

  @override
  String get searchPeople => 'Search people...';

  @override
  String get enterNameHint =>
      'Enter the name of the person you want to track transactions with';

  @override
  String get updateDetailsHint => 'Update the details for this person';

  @override
  String get expenses => 'Expenses';

  @override
  String get history => 'History';

  @override
  String get overview => 'Overview';

  @override
  String get trends => 'Trends';

  @override
  String get categories => 'Categories';

  @override
  String get noDataFound => 'No data records found';

  @override
  String get appColor => 'App Color';

  @override
  String get selectColor => 'Select a custom app color';

  @override
  String get welcomeTitle => 'Welcome to Aspends Tracker';

  @override
  String get welcomeSubtitle => 'Your personal finance companion';

  @override
  String get welcomeDesc =>
      'Track your income, expenses, and manage your money with ease. Stay on top of your financial goals.';

  @override
  String get smartTrackingTitle => 'Smart Transaction Tracking';

  @override
  String get smartTrackingSubtitle => 'Organize your finances';

  @override
  String get smartTrackingDesc =>
      'Categorize transactions, add notes, and get detailed insights into your spending patterns.';

  @override
  String get peopleTrackingTitle => 'Person-to-Person Tracking';

  @override
  String get peopleTrackingSubtitle => 'Manage shared expenses';

  @override
  String get peopleTrackingDesc =>
      'Track money you owe or are owed by others. Perfect for roommates, friends, and family.';

  @override
  String get analyticsTitle => 'Beautiful Analytics';

  @override
  String get analyticsSubtitle => 'Visualize your data';

  @override
  String get analyticsDesc =>
      'Charts and graphs help you understand your spending habits and financial trends.';

  @override
  String get offlineTitle => 'Fully Offline';

  @override
  String get offlineSubtitle => 'Your data stays private';

  @override
  String get offlineDesc =>
      'All your financial data is stored locally on your device. No internet required, complete privacy.';

  @override
  String get autoDetectTitle => 'Auto Transaction Detection';

  @override
  String get autoDetectSubtitle => 'Smart & Automated';

  @override
  String get autoDetectDesc =>
      'Automatically detect transactions from banking notifications. No more manual entry - your transactions are captured instantly!';

  @override
  String get readyTitle => 'Ready to Start?';

  @override
  String get readySubtitle => 'Let\'s begin your journey';

  @override
  String get readyDesc =>
      'You\'re all set! Start tracking your finances and take control of your money today.';

  @override
  String get introFeaturesLabel => 'What you can do';

  @override
  String get introCurrencyTitle => 'Choose Your Currency';

  @override
  String get introCurrencySubtitle => 'Every amount, in your currency';

  @override
  String get introCurrencyDesc =>
      'Pick the currency you spend in day to day. We\'ll format every amount to match — you can change this anytime in Settings.';

  @override
  String get introCurrencyDetectedLabel => 'Detected from your device';

  @override
  String get introTrustOffline => '100% On-Device';

  @override
  String get introTrustPrivate => 'Nothing Ever Uploaded';

  @override
  String get introTrustControl => 'Turn Off Anytime';

  @override
  String get introAutoDetectOffLabel => 'Auto-Detection Off';

  @override
  String get settingUpApp => 'Setting up your app...';

  @override
  String get skip => 'Skip';

  @override
  String get next => 'Next';

  @override
  String get getStarted => 'Get Started';

  @override
  String get requestMoney => 'Request Money';

  @override
  String get requestMoneyTooltip => 'Request Money via UPI';

  @override
  String get generateQr => 'Generate Payment QR';

  @override
  String get sortByNameAZ => 'Name (A-Z)';

  @override
  String get sortByNameZA => 'Name (Z-A)';

  @override
  String get sortByBalanceHighest => 'Balance (Highest)';

  @override
  String get sortByBalanceLowest => 'Balance (Lowest)';

  @override
  String get upiIdNotSet =>
      'UPI ID not set for this person. Please add it from edit.';

  @override
  String get couldNotFindUpiApp => 'Could not find a UPI payment app';

  @override
  String get noTransactionsYet => 'No transactions yet';

  @override
  String get addFirstTransaction =>
      'Add your first transaction with the person';

  @override
  String get settleBalance => 'Settle Balance';

  @override
  String settleBalanceDesc(String amount) {
    return 'This will add a transaction of $amount to bring the balance to zero. Continue?';
  }

  @override
  String get settle => 'Settle';

  @override
  String get deletePerson => 'Delete Person';

  @override
  String deletePersonDesc(String name) {
    return 'Are you sure you want to delete $name? This action cannot be undone.';
  }

  @override
  String get deleteTransactionDesc =>
      'Are you sure you want to delete this transaction?';

  @override
  String get update => 'Update';

  @override
  String get sortTransactionsBy => 'Sort Transactions By';

  @override
  String get sortByDateRecent => 'Date (Recent)';

  @override
  String get sortByDateOldest => 'Date (Oldest)';

  @override
  String get sortByAmountHighest => 'Amount (Highest)';

  @override
  String get sortByAmountLowest => 'Amount (Lowest)';

  @override
  String get rangeAll => 'All';

  @override
  String get rangeDay => 'Day';

  @override
  String get rangeWeek => 'Week';

  @override
  String get rangeMonth => 'Month';

  @override
  String get rangeYear => 'Year';

  @override
  String get topCategory => 'Top Category';

  @override
  String get noSpending => 'No spending';

  @override
  String get avgDailySpend => 'Avg. Daily Spend';

  @override
  String get perDay => 'Per day';

  @override
  String get monitoredApps => 'Monitored Apps';

  @override
  String get searchAppsHint => 'Search payment or banking apps...';

  @override
  String get noEligibleApps => 'No eligible apps found';

  @override
  String get noAppsMatchSearch => 'No apps match your search';

  @override
  String get unknownApp => 'Unknown App';

  @override
  String errorLoadingApps(String error) {
    return 'Error loading apps: $error';
  }

  @override
  String selectedCount(int count) {
    return '$count Selected';
  }

  @override
  String get ignorePatternsTooltip => 'Ignore Patterns';

  @override
  String get deleteSelectedTooltip => 'Delete Selected';

  @override
  String get clearHistoryTitle => 'Clear History?';

  @override
  String get clearHistoryDesc => 'This will delete all saved detection logs.';

  @override
  String get clear => 'Clear';

  @override
  String get transactionDetected => 'Transaction Detected';

  @override
  String get notificationLogged => 'Notification Logged';

  @override
  String get patternNotMatched => 'Pattern not matched';

  @override
  String get notificationDataTitle => 'NOTIFICATION DATA';

  @override
  String get copiedToClipboard => 'Message copied to clipboard';

  @override
  String get copy => 'COPY';

  @override
  String get smsMessage => 'SMS Message';

  @override
  String get received => 'Received';

  @override
  String get paid => 'Paid';

  @override
  String get listeningHint => 'Listening...';

  @override
  String get keepSpeaking => 'Keep speaking...';

  @override
  String get done => 'Done';

  @override
  String get fullBackupTitle => 'Full Backup';

  @override
  String get fullBackupDesc => 'Save all data and receipt photos to one file';

  @override
  String get restoreBackupTitle => 'Restore Backup';

  @override
  String get restoreBackupDesc => 'Restore your data from a backup file';

  @override
  String get backupCompleted => 'Backup completed!';

  @override
  String backupFailed(String error) {
    return 'Backup failed: $error';
  }

  @override
  String get restoreCompleted => 'Data restored successfully!';

  @override
  String get restoreFailedCancelled => 'Restore failed or cancelled';

  @override
  String restoreFailed(String error) {
    return 'Restore failed: $error';
  }

  @override
  String get pdfExported => 'PDF exported successfully!';

  @override
  String pdfExportFailed(String error) {
    return 'PDF export failed: $error';
  }

  @override
  String get peopleExported => 'People data exported!';

  @override
  String peopleExportFailed(String error) {
    return 'People data export failed: $error';
  }

  @override
  String get allDataDeleted => 'All data deleted successfully!';

  @override
  String get introReset => 'Intro reset successfully!';

  @override
  String get selectRestoreMode => 'Select Restore Mode';

  @override
  String get restoreModeDesc =>
      'Choose how to handle existing transaction records during data restore.';

  @override
  String get mergeSkipDuplicates => 'Merge & Skip Duplicates';

  @override
  String get mergeSkipDesc =>
      'Avoid duplicate entries while keeping all unique new items.';

  @override
  String get overwriteConflicts => 'Overwrite & Update Conflicts';

  @override
  String get overwriteConflictsDesc =>
      'Replace existing transaction records with backup versions in case of conflicts.';

  @override
  String get exportCsvTitle => 'Export Transactions (CSV)';

  @override
  String get exportCsvDesc => 'Export your transactions to CSV';

  @override
  String get exportCsvSuccess => 'Export completed successfully!';

  @override
  String exportCsvFailed(String error) {
    return 'Export failed: $error';
  }

  @override
  String get exportPeopleTitle => 'Export People Data';

  @override
  String get exportPeopleDesc => 'Backup people transactions';

  @override
  String get exportPdfTitle => 'Export as PDF';

  @override
  String get exportPdfDesc => 'Generate PDF reports';

  @override
  String get biometricNotSupported =>
      'Biometric authentication is not supported on this device';

  @override
  String get noBiometricMethods =>
      'No biometric authentication methods available';

  @override
  String get authenticateReason => 'Authenticate to enable app lock';

  @override
  String get authFailedAppLockNotEnabled =>
      'Authentication failed. App lock not enabled.';

  @override
  String get appLockEnabledSuccess => 'App lock enabled successfully';

  @override
  String get appLockDisabledSuccess => 'App lock disabled successfully';

  @override
  String get failedToEnableAppLock => 'Failed to enable app lock';

  @override
  String get failedToDisableAppLock => 'Failed to disable app lock';

  @override
  String get pickAppColor => 'Pick App Color';

  @override
  String get reset => 'Reset';

  @override
  String get selectAction => 'Select';

  @override
  String get appColorResetDefault => 'App color reset to default!';

  @override
  String get deviceNotSupportBiometricsOrAuth =>
      'Device does not support biometrics or device authentication.';

  @override
  String get appLockEnabledDot => 'App lock enabled.';

  @override
  String get appLockDisabledDot => 'App lock disabled.';

  @override
  String get cautionToUse => 'Caution to use';

  @override
  String get autoDetectCautionDesc =>
      'This feature is not 100% perfect but might work. All SMS and notification data are processed 100% locally on your device for absolute privacy.';

  @override
  String get autoDetectSettingSubtitle =>
      'Automatically detect transactions from notifications';

  @override
  String get permissionsRequiredNoAccess =>
      'Permissions required: No notification or SMS access granted. Auto-detection cannot be enabled.';

  @override
  String get noteNotificationAccessMissing =>
      'Note: Notification access is missing. Only SMS detection will work.';

  @override
  String get noteSmsPermissionMissing =>
      'Note: SMS permission is missing. Only Notification detection will work.';

  @override
  String get autoDetectionEnabledExclaim => 'Auto-detection enabled!';

  @override
  String get autoDetectionDisabledExclaim => 'Auto-detection disabled!';

  @override
  String get processRecentDataTitle => 'Process Recent Data';

  @override
  String get processRecentDataSubtitle =>
      'Scan recent notifications for transactions';

  @override
  String get recentDataProcessed => 'Recent data processed successfully!';

  @override
  String get errorProcessingData => 'Error processing data';

  @override
  String get testDetectionLogicTitle => 'Test Detection Logic';

  @override
  String get testDetectionLogicSubtitle =>
      'Simulate a notification to verify parsing';

  @override
  String get showDetectionHistoryTitle => 'Show Detection History';

  @override
  String get showDetectionHistorySubtitle =>
      'View detailed logs of detected transactions';

  @override
  String get autoDeleteUndetectedTitle => 'Auto-delete undetected history';

  @override
  String get autoDeleteUndetectedSubtitle =>
      'Delete undetected items after 12 hours';

  @override
  String get detectionKeywordsTitle => 'Detection Keywords';

  @override
  String get detectionKeywordsSubtitle => 'Words that trigger auto-detection';

  @override
  String get detectionKeywordsSheetDesc =>
      'These words or short phrases are matched against incoming bank messages to detect income (green) and expense (red) transactions automatically. Tap any keyword to edit or remove it.';

  @override
  String get keywordsInYourLanguage => 'In Your Language';

  @override
  String get keywordsEnglishSection => 'English';

  @override
  String get keywordsOtherSection => 'Other';

  @override
  String get noKeywordsYet => 'No keywords yet';

  @override
  String get addKeywordTitle => 'Add Keyword';

  @override
  String get keywordHint =>
      'e.g. credited, or a short phrase like \'money received\'';

  @override
  String get editKeywordTitle => 'Edit Keyword';

  @override
  String get removeKeyword => 'Remove Keyword';

  @override
  String get testParserDiagnosticTitle => 'Test Parser Diagnostic';

  @override
  String get testParserDiagnosticDesc =>
      'Enter a sample notification message to see how our parser handles it.';

  @override
  String get pasteNotificationHint => 'Paste notification text here...';

  @override
  String get statusBalanceSync => 'Balance Sync';

  @override
  String get statusNoActionDetected => 'No Action Detected';

  @override
  String get transactionType => 'Type';

  @override
  String get resultLabelMerchant => 'Merchant';

  @override
  String get resultLabelBank => 'Bank';

  @override
  String get balanceLabel => 'Balance';

  @override
  String get resultLabelConfidence => 'Confidence';

  @override
  String get unknown => 'Unknown';

  @override
  String get general => 'General';

  @override
  String get notAvailable => 'N/A';

  @override
  String get close => 'Close';

  @override
  String get parseText => 'Parse Text';

  @override
  String get deleteAllDataTitle => 'Delete All Data';

  @override
  String get deleteAllDataWarningSubtitle => '⚠️ This action cannot be undone';

  @override
  String get resetIntroTitle => 'Reset Intro';

  @override
  String get resetIntroSubtitle => 'Show intro screens again';

  @override
  String get incomeCategories => 'Income Categories';

  @override
  String get incomeCategoriesDesc => 'Manage categories for income';

  @override
  String get expenseCategories => 'Expense Categories';

  @override
  String get expenseCategoriesDesc => 'Manage categories for expenses';

  @override
  String get accountsTitle => 'Accounts';

  @override
  String get accountsDesc => 'Manage your accounts';

  @override
  String get enterNamePlaceholder => 'Enter name...';

  @override
  String get aboutAppSubtitle => 'Developer, Privacy, Support & More';

  @override
  String get setMonthlySpendingLimit => 'Set a monthly spending limit';

  @override
  String get joinPreviousMonthBalanceTitle => 'Join Previous Month Balance';

  @override
  String get joinPreviousMonthBalanceDesc =>
      'Include previous month balance in current total';

  @override
  String get setMonthlyBudgetTitle => 'Set Monthly Budget';

  @override
  String get budgetAmountLabel => 'Budget Amount';

  @override
  String get budgetUpdated => 'Budget updated!';

  @override
  String get confirmDeleteTitle => 'Confirm Delete';

  @override
  String get confirmDeleteAllDesc =>
      'Are you sure you want to delete all transactions and reset your balance? This action cannot be undone.';

  @override
  String get deleteAllButton => 'Delete All';

  @override
  String get failedDeleteAllData =>
      'Failed to delete all data. Please try again.';

  @override
  String get resetIntroConfirmDesc =>
      'This will show the intro screens again the next time you open the app. Your data will remain unchanged.';

  @override
  String editFieldTitle(String field) {
    return 'Edit $field';
  }

  @override
  String enterFieldHint(String field) {
    return 'Enter $field';
  }

  @override
  String statusLabel(String status) {
    return 'Status: $status';
  }

  @override
  String manageItemsTitle(String type) {
    return 'Manage ${type}s';
  }

  @override
  String noItemsFound(String type) {
    return 'No ${type}s found.';
  }

  @override
  String addItemButton(String type) {
    return 'Add $type';
  }

  @override
  String editItemTitle(String type) {
    return 'Edit $type';
  }

  @override
  String itemNameLabel(String type) {
    return '$type Name';
  }

  @override
  String get chooseIconLabel => 'Choose Icon';

  @override
  String monthlyLimitSubtitle(String budget) {
    return 'Monthly limit: $budget';
  }

  @override
  String failedResetIntro(String error) {
    return 'Failed to reset intro. Please try again.\\n$error';
  }

  @override
  String get failedUpdateAutoDetection => 'Failed to update auto-detection';

  @override
  String get actionCannotBeUndone => 'This action cannot be undone.';

  @override
  String deleteTransactionsCountTitle(int count) {
    return 'Delete $count transactions?';
  }

  @override
  String deletedTransactionsCount(int count) {
    return 'Deleted $count transactions';
  }

  @override
  String get transactionHistoryTitle => 'Transaction History';

  @override
  String get upiIdMissingTitle => 'UPI ID Missing';

  @override
  String get upiIdMissingDesc =>
      'Please set your UPI ID in Settings to request money via QR code.';

  @override
  String get openSettings => 'Open Settings';

  @override
  String get recipientFallback => 'Recipient';

  @override
  String get paymentLinkCopied => 'Payment link copied!';

  @override
  String get linkButton => 'Link';

  @override
  String get shareQr => 'Share QR';

  @override
  String get upiPaymentLinkSubject => 'UPI Payment Link';

  @override
  String requestingFrom(String name) {
    return 'Requesting from $name';
  }

  @override
  String upiIdColonValue(String id) {
    return 'UPI ID: $id';
  }

  @override
  String failedShareQr(String error) {
    return 'Failed to share QR image: $error';
  }

  @override
  String payViaUpiQrFor(String name) {
    return 'Pay via UPI QR for $name';
  }

  @override
  String get pleaseSelectPerson => 'Please select a person';

  @override
  String get amountInInr => 'Amount in INR';

  @override
  String get currency => 'Currency';

  @override
  String get selectCurrency => 'Select Currency';

  @override
  String get searchCurrency => 'Search currency';

  @override
  String get autoDetectCurrency => 'Auto-detect currency';

  @override
  String get autoDetectCurrencyDesc =>
      'Automatically match your device\'s region';

  @override
  String get popularCurrencies => 'Popular';

  @override
  String get allCurrencies => 'All Currencies';

  @override
  String get noCurrencyFound => 'No currency found';

  @override
  String get requiredField => 'Required';

  @override
  String get quickCategories => 'Quick Categories';

  @override
  String get saveToPerson => 'Save to Person';

  @override
  String get noPeopleCreateHint =>
      'No people added yet. Create people under the People section.';

  @override
  String get selectPersonLabel => 'Select Person';

  @override
  String get selectCategoryTitle => 'Select Category';

  @override
  String get updateTransactionButton => 'Update Transaction';

  @override
  String get saveTransactionButton => 'Save Transaction';

  @override
  String linkedToRecord(String name) {
    return 'Linked to $name\'s record';
  }

  @override
  String selectItemTitle(String type) {
    return 'Select $type';
  }

  @override
  String get personSingular => 'Person';

  @override
  String get error => 'Error';

  @override
  String get retry => 'Retry';

  @override
  String get setupFailedRetry => 'Failed to complete setup. Please try again.';

  @override
  String get backButton => 'Back';

  @override
  String get voiceInputExampleHint =>
      'Say something like \'Spent 500 on dinner\'';

  @override
  String get autoDetectionEnabledSuccess =>
      'Auto-detection enabled successfully!';

  @override
  String openingRequestQrFor(String name) {
    return 'Opening Request QR for $name';
  }

  @override
  String get add => 'Add';

  @override
  String get uncategorized => 'Uncategorized';

  @override
  String get timeLabel => 'Time';

  @override
  String get statusColumnLabel => 'Status';

  @override
  String get completedLabel => 'Completed';

  @override
  String get notes => 'Notes';

  @override
  String get serviceLabel => 'Service';

  @override
  String get refIdLabel => 'Ref ID';

  @override
  String get detectedViaLabel => 'Detected via';

  @override
  String get attachmentsLabel => 'Attachments';

  @override
  String get originalLogLabel => 'Original Log';

  @override
  String get noNoteProvided => 'No note provided';

  @override
  String get tapToUnlock => 'Tap to Unlock';

  @override
  String get addPeopleEmptyDesc => 'Add people to track transactions with them';

  @override
  String get noPeopleMatchSearch => 'No people match your search';

  @override
  String get okay => 'Okay';

  @override
  String get confirm => 'Confirm';

  @override
  String get ok => 'OK';

  @override
  String get unexpectedErrorOccurred => 'An unexpected error occurred';

  @override
  String get autoDetectionActive => 'Auto-Detection Active';

  @override
  String get unknownSource => 'Unknown Source';

  @override
  String get noMessageContentAvailable => 'No message content available';

  @override
  String get addManually => 'Add Manually';

  @override
  String get detectedAsIncome => 'Detected as Income';

  @override
  String get detectedAsExpense => 'Detected as Expense';

  @override
  String sourceColonValue(String source) {
    return 'Source: $source';
  }

  @override
  String get sourceNotification => 'Notification';

  @override
  String get sourceSms => 'SMS';

  @override
  String get sourceRecheckHistory => 'Recheck History';

  @override
  String get sourceManualAddHistory => 'Manual Add (History)';

  @override
  String get recentLabel => 'Recent';

  @override
  String get oldestLabel => 'Oldest';

  @override
  String get highestLabel => 'Highest';

  @override
  String get lowestLabel => 'Lowest';

  @override
  String get glassBlurEffectsTitle => 'Glass Blur Effects';

  @override
  String get glassBlurEffectsSubtitle =>
      'Soft blur on glass panels and dialogs — uses more processing power, so turn it off on older devices for smoother performance.';

  @override
  String get tourBalanceCardTitle => 'Your Balance';

  @override
  String get tourBalanceCardDesc =>
      'Tap for income & expense details. Long-press to edit your starting balance.';

  @override
  String get tourAddIncomeTitle => 'Add Income';

  @override
  String get tourAddIncomeDesc => 'Log money you\'ve received.';

  @override
  String get tourMicTitle => 'Record by Voice';

  @override
  String get tourMicDesc =>
      'Press and hold, say the amount and what it was for, then release — it\'s saved automatically.';

  @override
  String get tourAddExpenseTitle => 'Add Expense';

  @override
  String get tourAddExpenseDesc => 'Log money you\'ve spent.';

  @override
  String get tourAddPersonTitle => 'Add a Person';

  @override
  String get tourAddPersonDesc => 'Track what you owe each other over time.';

  @override
  String get tourPersonCardTitle => 'Open Their Ledger';

  @override
  String get tourPersonCardDesc =>
      'Tap a card to see the full history with this person and settle up.';

  @override
  String get tourPayNowTitle => 'Settle Up';

  @override
  String get tourPayNowDesc => 'Pay what you owe them directly via UPI.';

  @override
  String get tourEditPersonTitle => 'Edit Person';

  @override
  String get tourEditPersonDesc => 'Change their name or photo.';

  @override
  String get tourDeletePersonTitle => 'Careful — Long-Press Deletes';

  @override
  String get tourDeletePersonDesc =>
      'Long-pressing this header permanently deletes this person and their history. You\'ll be asked to confirm first.';

  @override
  String get tourDeleteTxTitle => 'Long-Press to Delete';

  @override
  String get tourDeleteTxDesc =>
      'Tap a transaction to edit it, or long-press to delete it.';

  @override
  String get replayTipsTitle => 'Show Tips Again';

  @override
  String get replayTipsSubtitle =>
      'Replay the pointer-hint tours on every screen.';

  @override
  String get replayTipsDone =>
      'Tips will show again next time you open those screens.';

  @override
  String get undo => 'Undo';

  @override
  String get transactionDeleted => 'Transaction deleted';

  @override
  String get rangeCustom => 'Custom';

  @override
  String get selectDateRangeTitle => 'Select Date Range';

  @override
  String get filterSectionTitle => 'Filter';

  @override
  String get allCategories => 'All Categories';

  @override
  String get allAccounts => 'All Accounts';

  @override
  String get clearFilters => 'Clear Filters';

  @override
  String get searchSettingsHint => 'Search settings';

  @override
  String get noSettingsFound => 'No matching settings';

  @override
  String get micBlockedTitle => 'Microphone Blocked';

  @override
  String get micBlockedDesc =>
      'You\'ve denied microphone access. Enable it in system settings to use voice input.';

  @override
  String get noResultsInRangeHint => 'No matches in the selected range.';

  @override
  String get searchAllTime => 'Search all time';

  @override
  String get exportRangeTitle => 'Export Range';

  @override
  String get exportRangeAll => 'All Time';

  @override
  String get exportRangeCustom => 'Custom Range';

  @override
  String get hapticFeedbackTitle => 'Haptic Feedback';

  @override
  String get hapticFeedbackDesc => 'Vibrate on taps and actions';

  @override
  String get transferLabel => 'Transfer';

  @override
  String get transferBetweenAccounts =>
      'This is a transfer between my own accounts';

  @override
  String get toAccountLabel => 'To Account';

  @override
  String get transferDesc =>
      'Moves money between your own accounts — not counted as income or expense';

  @override
  String get accountsMustDiffer => 'Choose two different accounts';

  @override
  String get multiplePeopleMentioned =>
      'Mentioned more than one person, so this wasn\'t auto-linked. Add the split manually.';

  @override
  String get syncingTooltip => 'Checking for new bank messages…';

  @override
  String get deleteItemTitle => 'Delete this item?';

  @override
  String get deleteItemInUseDesc =>
      'It\'s used by existing transactions — they\'ll keep their current label. This only removes it from the picker.';

  @override
  String get hideAmounts => 'Hide amounts';

  @override
  String get showAmounts => 'Show amounts';

  @override
  String get currencyChangeWarningTitle => 'Change currency?';

  @override
  String get currencyChangeWarningDesc =>
      'This only changes how amounts are displayed. Existing transaction amounts are not converted.';

  @override
  String get transactionTypeLabel => 'Type';

  @override
  String get reviewBeforeSaving => 'Review before saving';

  @override
  String get invalidAmount => 'Enter a valid amount greater than zero';

  @override
  String get staleTransactionError =>
      'Couldn\'t save that change — please reopen this transaction and try again.';

  @override
  String get alsoAddToMainTransactions => 'Also add to main transactions';

  @override
  String forPersonLabel(String name) {
    return 'For $name';
  }

  @override
  String get emptyNameError => 'Please enter a name';

  @override
  String get personNameExists => 'A person with this name already exists';

  @override
  String get todayLabel => 'Today';

  @override
  String get yesterdayLabel => 'Yesterday';

  @override
  String get importSmsTitle => 'Import from SMS';

  @override
  String get importSmsSubtitle => 'Find past transactions in your SMS inbox';

  @override
  String get importRangeAllTitle => 'All messages';

  @override
  String get importRangeAllDesc => 'Scan your entire SMS inbox';

  @override
  String get importRangeDateTitle => 'From a date';

  @override
  String get importRangeDateDesc => 'Scan from a date up to today';

  @override
  String get importPickDateHelp => 'Import messages from';

  @override
  String get importScanning => 'Scanning your messages…';

  @override
  String get importNothingFound => 'No new transactions found';

  @override
  String get importNothingFoundDesc =>
      'No message in this range matched auto-detection, or it\'s already in your history.';

  @override
  String get importPermissionTitle => 'SMS access needed';

  @override
  String get importPermissionDesc =>
      'Allow SMS access so Aspends can find your bank and payment messages.';

  @override
  String importFoundCount(int count) {
    return '$count found';
  }

  @override
  String get importSelectAll => 'Select all';

  @override
  String get importDeselectAll => 'Deselect all';

  @override
  String importConfirmButton(int count) {
    return 'Import $count selected';
  }

  @override
  String importDone(int count) {
    return 'Import complete: $count added';
  }

  @override
  String get tourWalletsTitle => 'Your Accounts';

  @override
  String get tourWalletsDesc =>
      'Swipe to see each account\'s balance; the list below filters to it. Long-press a card to rename or delete. The last card adds an account.';

  @override
  String get tourDetectionTitle => 'Auto-Detection';

  @override
  String get tourDetectionDesc =>
      'Bank SMS and payment notifications are logged automatically. Tap to review what was found.';

  @override
  String get tourSearchTitle => 'Search & Filter';

  @override
  String get tourSearchDesc =>
      'Search your transactions, or tap the filter button to sort and filter by category or account.';

  @override
  String get tourHomeTxTitle => 'Transaction Details';

  @override
  String get tourHomeTxDesc =>
      'Tap a transaction to see its details, then edit or delete it.';

  @override
  String get tourPeopleSearchTitle => 'Search & Sort';

  @override
  String get tourPeopleSearchDesc =>
      'Find someone by name, or tap the filter button to sort by name or by balance.';

  @override
  String get tourPersonSummaryTitle => 'Who Owes Whom';

  @override
  String get tourPersonSummaryDesc =>
      'Shows whether they owe you or you owe them, and the running total.';

  @override
  String get tourRequestMoneyTitle => 'Request Money';

  @override
  String get tourRequestMoneyDesc =>
      'Show a UPI QR code so they can pay you right away.';

  @override
  String get tourPersonSortTitle => 'Sort the History';

  @override
  String get tourPersonSortDesc =>
      'Order transactions by most recent, oldest, highest or lowest amount.';

  @override
  String get tourPersonActionsTitle => 'Add & Settle';

  @override
  String get tourPersonActionsDesc =>
      'Tap + when they owe you more, or − when you owe them more. Settle Balance squares up the total.';

  @override
  String get tourChartsRangeTitle => 'Pick a Period';

  @override
  String get tourChartsRangeDesc =>
      'Switch between All, Day, Week, Month and Year — everything below follows.';

  @override
  String get tourChartsStatsTitle => 'Income & Expenses';

  @override
  String get tourChartsStatsDesc =>
      'Tap either card to see the transactions behind the total.';

  @override
  String get tourChartsTabsTitle => 'Explore the Charts';

  @override
  String get tourChartsTabsDesc =>
      'Touch a bar to see its figures, and tap a category further down to filter the history.';

  @override
  String get tourSettingsSearchTitle => 'Search Settings';

  @override
  String get tourSettingsSearchDesc => 'Type to jump straight to any setting.';

  @override
  String get tourSettingsDetectionTitle => 'Auto-Detection';

  @override
  String get tourSettingsDetectionDesc =>
      'Turn on automatic detection from bank SMS and notifications. Everything stays on your phone.';

  @override
  String get tourSettingsBackupTitle => 'Back Up Your Data';

  @override
  String get tourSettingsBackupDesc =>
      'There\'s no account or server, so make a full backup here to keep your data safe.';

  @override
  String get tourSettingsReplayTitle => 'Replay These Tips';

  @override
  String get tourSettingsReplayDesc =>
      'Tap here any time to see every tour again.';

  @override
  String get budgets => 'Budgets';

  @override
  String get categoryBudgets => 'Category Budgets';

  @override
  String get categoryBudgetsDesc => 'Set a spending limit for each category';

  @override
  String categoryBudgetsCount(int count) {
    return 'Active budgets: $count';
  }

  @override
  String get addBudget => 'Add Budget';

  @override
  String get editBudget => 'Edit Budget';

  @override
  String get periodWeekly => 'Weekly';

  @override
  String get periodMonthly => 'Monthly';

  @override
  String get periodYearly => 'Yearly';

  @override
  String budgetSpentOf(String spent, String limit) {
    return '$spent of $limit';
  }

  @override
  String budgetLeft(String amount) {
    return '$amount left';
  }

  @override
  String budgetDaysLeft(int count) {
    return 'Days left in this period: $count';
  }

  @override
  String budgetDailyAllowance(String amount) {
    return 'You can spend $amount per day';
  }

  @override
  String get budgetNoBudgetsTitle => 'No category budgets yet';

  @override
  String get budgetNoBudgetsDesc =>
      'Add a limit for a category and see what is left as you spend.';

  @override
  String get budgetDuplicate =>
      'This category already has a budget for that period';

  @override
  String get budgetSaved => 'Budget saved';

  @override
  String get deleteBudgetTitle => 'Delete this budget?';

  @override
  String get deleteBudgetDesc => 'Your transactions are not affected.';

  @override
  String get selectCategoryPrompt => 'Select a category';

  @override
  String get budgetBiggestExpenses => 'Biggest expenses';

  @override
  String get budgetNoSpendingYet => 'Nothing spent in this period yet';

  @override
  String get backupProtectTitle => 'Protect this backup?';

  @override
  String get backupProtectDesc =>
      'Add a password to encrypt the backup file, or leave it empty to save without one. A forgotten password cannot be recovered.';

  @override
  String get backupPasswordOptionalLabel => 'Password (optional)';

  @override
  String get backupPasswordRepeatLabel => 'Repeat password';

  @override
  String get backupPasswordMismatch => 'Passwords do not match';

  @override
  String get backupPasswordTooShort => 'Use at least 8 characters';

  @override
  String get backupCreateAction => 'Create backup';

  @override
  String get backupPasswordNeededTitle => 'Backup password';

  @override
  String get backupPasswordNeededDesc => 'This backup is password protected.';

  @override
  String get backupPasswordWrong => 'That password did not open the backup';

  @override
  String get passwordLabel => 'Password';

  @override
  String get restoreAction => 'Restore';

  @override
  String get goals => 'Goals';

  @override
  String get goalsDesc => 'Save for something and tick off what you buy';

  @override
  String goalsCount(int count) {
    return 'Goals: $count';
  }

  @override
  String get addGoal => 'Add Goal';

  @override
  String get editGoal => 'Edit Goal';

  @override
  String get goalTitleLabel => 'What is it for?';

  @override
  String get goalTargetLabel => 'Target amount (optional)';

  @override
  String get goalTargetHelp => 'Leave empty to use the checklist total';

  @override
  String get goalDeadlineLabel => 'Target date';

  @override
  String get goalNoDeadline => 'No target date';

  @override
  String get goalNoGoalsTitle => 'No goals yet';

  @override
  String get goalNoGoalsDesc =>
      'Create a goal for a trip, a gadget or a wedding, list what you need and watch it fill up.';

  @override
  String get goalSaved => 'Goal saved';

  @override
  String get deleteGoalTitle => 'Delete this goal?';

  @override
  String get deleteGoalDesc => 'Its checklist will be deleted too.';

  @override
  String goalFundedOf(String funded, String target) {
    return '$funded of $target';
  }

  @override
  String get goalSavedLabel => 'Set aside';

  @override
  String get goalBoughtLabel => 'Bought';

  @override
  String get goalRemainingLabel => 'Still needed';

  @override
  String goalPerMonth(String amount) {
    return 'Set aside $amount a month to get there in time';
  }

  @override
  String goalDaysLeft(int count) {
    return 'Days left: $count';
  }

  @override
  String get goalOverdue => 'Past its target date';

  @override
  String get goalReached => 'Goal reached';

  @override
  String get goalUpdateSavings => 'Update savings';

  @override
  String get goalSavingsLabel => 'Amount set aside';

  @override
  String get goalChecklist => 'Checklist';

  @override
  String goalChecklistProgress(int done, int total) {
    return '$done of $total done';
  }

  @override
  String get addItem => 'Add item';

  @override
  String get editItem => 'Edit item';

  @override
  String get goalItemTitleLabel => 'Item';

  @override
  String get goalItemPriceLabel => 'Price (optional)';

  @override
  String get goalItemLinkLabel => 'Shop or link (optional)';

  @override
  String get goalNoItems => 'Nothing on the checklist yet';

  @override
  String get goalItemRequired => 'Enter a name';

  @override
  String get sortAdded => 'Order added';

  @override
  String get sortPendingFirst => 'Not bought first';

  @override
  String get sortCheapest => 'Cheapest';

  @override
  String get sortMostExpensive => 'Most expensive';

  @override
  String get goalLogExpense => 'Add as expense';

  @override
  String goalItemBought(String title) {
    return 'Marked “$title” as bought';
  }

  @override
  String get pinGoal => 'Pin to home';

  @override
  String get unpinGoal => 'Unpin from home';

  @override
  String get openLink => 'Open link';

  @override
  String get paste => 'Paste';

  @override
  String get netFlowTitle => 'Net flow';

  @override
  String get netFlowDesc => 'Running total of income minus spending';

  @override
  String get netFlowNeedsMoreDays =>
      'Add transactions on more than one day to see the trend';

  @override
  String get savingsRate => 'Savings rate';

  @override
  String get spendingVsPrevious => 'Spending vs previous period';

  @override
  String get recurringTitle => 'Recurring transactions';

  @override
  String get recurringDesc =>
      'Rent, salary, subscriptions — recorded for you on schedule';

  @override
  String recurringCount(int count) {
    return 'Active: $count';
  }

  @override
  String get addRecurring => 'Add recurring';

  @override
  String get editRecurring => 'Edit recurring';

  @override
  String get recurringNameLabel => 'Name (e.g. Rent)';

  @override
  String get recurringNextDateLabel => 'Next date';

  @override
  String get recurringEndDateLabel => 'Ends';

  @override
  String get recurringNoEnd => 'Never';

  @override
  String get recurringAutoPostTitle => 'Add automatically';

  @override
  String get recurringAutoPostOnDesc =>
      'Recorded in your transactions when the date arrives';

  @override
  String get recurringAutoPostOffDesc =>
      'You\'ll be reminded and can record or skip it';

  @override
  String get recurringSaved => 'Recurring transaction saved';

  @override
  String get deleteRecurringTitle => 'Delete this recurring transaction?';

  @override
  String get deleteRecurringDesc => 'Transactions it already added are kept.';

  @override
  String get recurringEmptyTitle => 'Nothing recurring yet';

  @override
  String get recurringEmptyDesc =>
      'Add rent, salary or a subscription once and it keeps being recorded on schedule.';

  @override
  String get recurringDueNow => 'Due now';

  @override
  String get recurringAllRules => 'All recurring';

  @override
  String recurringWaitingCount(int count) {
    return 'Occurrences waiting: $count';
  }

  @override
  String get recurringRecordNow => 'Record';

  @override
  String get recurringRecorded => 'Transaction recorded';

  @override
  String recurringNextOn(String date) {
    return 'Next: $date';
  }

  @override
  String get recurringPaused => 'Paused';

  @override
  String recurringDueTitle(String name) {
    return 'Due today: $name';
  }

  @override
  String recurringPostedCount(int count) {
    return 'Recurring transactions recorded: $count';
  }

  @override
  String get periodDaily => 'Daily';

  @override
  String get selectAccountPrompt => 'Select an account';

  @override
  String get remindersSection => 'Reminders & Recurring';

  @override
  String get dailyReminderSettingTitle => 'Daily reminder';

  @override
  String dailyReminderSettingDesc(String time) {
    return 'Every day at $time';
  }

  @override
  String get dailyReminderOffDesc => 'Get a nudge to log your spending';

  @override
  String get dailyReminderTitle => 'Log today\'s spending';

  @override
  String get dailyReminderBody => 'Take a moment to add today\'s transactions.';

  @override
  String get remindersChannelName => 'Reminders';

  @override
  String get notificationsDenied =>
      'Notifications are turned off for Aspends. Allow them in system settings to get reminders.';

  @override
  String get subcategoryOfLabel => 'Sub-category of';

  @override
  String get subcategoryNone => 'None (top level)';

  @override
  String budgetIncludes(String names) {
    return 'Includes: $names';
  }

  @override
  String walletCurrencyTitle(String wallet) {
    return 'Currency for $wallet';
  }

  @override
  String get walletCurrencyDesc =>
      'Amounts in this wallet are entered and shown in this currency.';

  @override
  String exchangeRateLabel(String code, String base) {
    return '1 $code in $base';
  }

  @override
  String get exchangeRateHelp =>
      'Used to include this wallet in totals, budgets and charts. Nothing is fetched online — update it whenever you like.';

  @override
  String get exchangeRateInvalid => 'Enter a rate greater than zero';

  @override
  String get walletCurrencySaved => 'Wallet currency updated';

  @override
  String get appColorDefault => 'Default';

  @override
  String get adaptiveColorDesc =>
      'Uses your system colours. On Android 12 and later they follow your wallpaper.';

  @override
  String get netLabel => 'Net';

  @override
  String get incomeVsSpendingTitle => 'Income vs spending';

  @override
  String get spendingByCategoryTitle => 'Spending by category';

  @override
  String get spendingByCategoryDesc =>
      'Tap a category to filter the history below';

  @override
  String get weekdayTitle => 'When you spend';

  @override
  String get weekdayDesc => 'Total spending by day of the week';

  @override
  String showAll(int count) {
    return 'Show all $count';
  }

  @override
  String get showLess => 'Show less';

  @override
  String get vsPreviousPeriod => 'vs previous';

  @override
  String get previousPeriod => 'Previous period';

  @override
  String get nextPeriod => 'Next period';

  @override
  String get jumpToCurrent => 'Go to current period';

  @override
  String get aboutRate => 'Rate';

  @override
  String get aboutShare => 'Share';

  @override
  String get aboutSource => 'Source';

  @override
  String get aboutSupport => 'Support';

  @override
  String aboutShareText(String url) {
    return 'I track my spending with Aspends — private, offline and free: $url';
  }

  @override
  String get aboutVersion => 'Version';

  @override
  String get aboutVersionCopied => 'Version copied';

  @override
  String navTabSemantic(String label) {
    return '$label tab';
  }

  @override
  String get pressBackAgainToExit => 'Press back again to exit';
}
