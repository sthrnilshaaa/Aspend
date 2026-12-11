// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Persian (`fa`).
class AppLocalizationsFa extends AppLocalizations {
  AppLocalizationsFa([String locale = 'fa']) : super(locale);

  @override
  String get appName => 'Aspends';

  @override
  String get appTagline => 'مدیریت هوشمند هزینه‌ها، به‌سادگی.';

  @override
  String get totalBalance => 'موجودی کل';

  @override
  String get income => 'درآمد';

  @override
  String get expense => 'هزینه';

  @override
  String get monthlyBudget => 'بودجه ماهانه';

  @override
  String get transactions => 'تراکنش‌ها';

  @override
  String get recentTransactions => 'تراکنش‌های اخیر';

  @override
  String get seeAll => 'مشاهده همه';

  @override
  String get settings => 'تنظیمات';

  @override
  String get language => 'زبان';

  @override
  String get theme => 'پوسته';

  @override
  String get darkMode => 'حالت تیره';

  @override
  String get lightMode => 'حالت روشن';

  @override
  String get systemDefault => 'پیش‌فرض سیستم';

  @override
  String get adaptiveColor => 'رنگ تطبیقی';

  @override
  String get customColor => 'رنگ سفارشی';

  @override
  String get backup => 'پشتیبان‌گیری و بازیابی';

  @override
  String get export => 'خروجی گرفتن از داده‌ها';

  @override
  String get import => 'وارد کردن داده‌ها';

  @override
  String get privacyPolicy => 'سیاست حفظ حریم خصوصی';

  @override
  String get telegramSupport => 'پشتیبانی تلگرام';

  @override
  String get addTransaction => 'افزودن تراکنش';

  @override
  String get editTransaction => 'ویرایش تراکنش';

  @override
  String get deleteTransaction => 'حذف تراکنش';

  @override
  String get amount => 'مبلغ';

  @override
  String get category => 'دسته‌بندی';

  @override
  String get account => 'حساب';

  @override
  String get date => 'تاریخ';

  @override
  String get note => 'یادداشت (اختیاری)';

  @override
  String get save => 'ذخیره';

  @override
  String get cancel => 'لغو';

  @override
  String get delete => 'حذف';

  @override
  String get search => 'جستجوی تراکنش‌ها...';

  @override
  String get noTransactions => 'هیچ تراکنشی یافت نشد';

  @override
  String get voiceInput => 'ورودی صوتی';

  @override
  String get speechUnavailable => 'تشخیص گفتار در دسترس نیست';

  @override
  String get microPermissionDenied => 'دسترسی به میکروفون رد شد';

  @override
  String get microPermissionTitle => 'نیاز به دسترسی میکروفون';

  @override
  String get microPermissionDesc =>
      'Aspends برای ثبت جزئیات تراکنش با دستورات صوتی به دسترسی میکروفون نیاز دارد. ورودی‌های صوتی شما کاملاً آفلاین روی دستگاه پردازش می‌شوند و هرگز ارسال یا به اشتراک گذاشته نمی‌شوند.';

  @override
  String get microPermissionGrant => 'فعال‌سازی صدا';

  @override
  String get appearance => 'ظاهر';

  @override
  String get security => 'امنیت';

  @override
  String get autoDetection => 'تشخیص خودکار تراکنش';

  @override
  String get backupExport => 'پشتیبان‌گیری و خروجی';

  @override
  String get dataManagement => 'مدیریت داده‌ها';

  @override
  String get budgetingBalance => 'بودجه‌بندی و موجودی';

  @override
  String get customDropdowns => 'موارد منوی کشویی سفارشی';

  @override
  String get appInformation => 'اطلاعات برنامه';

  @override
  String get developedBy => 'توسعه‌یافته با ❤️ توسط Sthrnilshaa';

  @override
  String get chooseTheme => 'پوسته دلخواه خود را انتخاب کنید';

  @override
  String get appLock => 'قفل برنامه';

  @override
  String get appLockDesc => 'نیاز به احراز هویت دستگاه برای باز کردن برنامه';

  @override
  String get upiId => 'شناسه UPI';

  @override
  String get upiIdDesc => 'شناسه UPI خود را برای درخواست وجه تنظیم کنید';

  @override
  String get upiName => 'نام نمایشی';

  @override
  String get upiNameDesc => 'اختیاری: نام نمایش‌داده‌شده در درخواست UPI';

  @override
  String get personUpiIdHelp =>
      'UPI شبکه پرداخت آنی هند است (قالب: name@bank). این فیلد فقط زمانی نمایش داده می‌شود که ارز برنامه روی روپیه هند (₹) تنظیم شده باشد.';

  @override
  String get analytics => 'تحلیل‌ها';

  @override
  String get people => 'افراد';

  @override
  String get charts => 'نمودارها';

  @override
  String get sortBy => 'مرتب‌سازی بر اساس';

  @override
  String get holdToRecord => 'برای ضبط تراکنش نگه دارید';

  @override
  String get couldNotFindAmount =>
      'مبلغ یافت نشد. امتحان کنید: \'Spent 500 on Food\'';

  @override
  String savedAmount(String amount, String category) {
    return '$amount برای $category ذخیره شد';
  }

  @override
  String logsDeleted(int count) {
    return '$count گزارش حذف شد';
  }

  @override
  String patternsIgnored(int count) {
    return '$count الگو برای همیشه نادیده گرفته شد';
  }

  @override
  String transactionsCount(int count) {
    return '$count تراکنش';
  }

  @override
  String get recheckComplete => 'بررسی مجدد کامل شد';

  @override
  String get aboutApp => 'درباره Aspends';

  @override
  String get developerDesigner => 'توسعه‌دهنده و طراح';

  @override
  String get leadDesigner => 'طراح ارشد';

  @override
  String get developer => 'توسعه‌دهنده';

  @override
  String get supportLegal => 'پشتیبانی و موارد حقوقی';

  @override
  String get privacyPolicyDesc => 'سند سیاست حفظ حریم خصوصی ما را بخوانید';

  @override
  String get helpSupport => 'راهنما و پشتیبانی';

  @override
  String get telegramSupportDesc => 'برای پشتیبانی به تلگرام ما بپیوندید';

  @override
  String get projectInfo => 'اطلاعات پروژه';

  @override
  String get openSource => 'متن‌باز';

  @override
  String get openSourceDesc => 'با افتخار متن‌باز در گیت‌هاب';

  @override
  String get licenses => 'مجوزهای متن‌باز';

  @override
  String get licensesDesc =>
      'مشاهده مجوزهای شخص ثالث استفاده‌شده در این برنامه';

  @override
  String get rateApp => 'امتیاز به Aspends';

  @override
  String get rateAppDesc => 'با امتیاز ۵ ستاره از ما حمایت کنید';

  @override
  String get couldNotLaunchUrl => 'باز کردن نشانی ممکن نشد';

  @override
  String errorWithDetails(String error) {
    return 'خطا: $error';
  }

  @override
  String get madeWithLove => 'ساخته‌شده با ❤️ برای مدیریت مالی بهتر';

  @override
  String get howAspendWorks => 'ASPEND چگونه کار می‌کند';

  @override
  String get howItWorksTitle1 => '۱. دریافت هوشمند';

  @override
  String get howItWorksDesc1 =>
      'یک سرویس پس‌زمینه امن و بهینه برای باتری، پیامک‌های ورودی و اعلان‌های بانکی را بررسی می‌کند.';

  @override
  String get howItWorksTitle2 => '۲. پردازش محلی بدون ابر';

  @override
  String get howItWorksDesc2 =>
      'الگوریتم‌های هوشمند آفلاین، مبالغ، دسته‌بندی‌ها و فروشگاه‌ها را فوراً استخراج می‌کنند — ۱۰۰٪ روی دستگاه شما.';

  @override
  String get howItWorksTitle3 => '۳. بازیابی خودکار آفلاین';

  @override
  String get howItWorksDesc3 =>
      'هر بار که Aspend را باز می‌کنید، به‌طور خودکار تاریخچه را برای تراکنش‌های جاافتاده بررسی می‌کند.';

  @override
  String get howItWorksTitle4 => '۴. قفل نهایی حریم خصوصی';

  @override
  String get howItWorksDesc4 =>
      'بدون سرور و بدون درخواست اینترنتی. داده‌های مالی شما به‌صورت محلی در حافظه رمزنگاری‌شده Hive محافظت می‌شوند.';

  @override
  String get autoDetectionSetup => 'راه‌اندازی تشخیص خودکار';

  @override
  String get autoDetectionSetupDesc =>
      'برای تشخیص خودکار تراکنش‌ها، Aspends به مجوز پیامک نیاز دارد. دسترسی به اعلان‌ها اختیاری است و هشدارهای برنامه‌های پرداخت را هم دریافت می‌کند. همه‌چیز به‌صورت کاملاً آفلاین روی دستگاه شما خوانده می‌شود — پیام‌های شما هرگز ارسال یا به اشتراک گذاشته نمی‌شوند.';

  @override
  String get notificationAccess => '۲. دسترسی به اعلان‌ها (اختیاری)';

  @override
  String get notificationAccessDesc =>
      'امکان خواندن اعلان‌های تراکنش از برنامه‌های بانکی و پرداخت برای ثبت خودکار را فراهم می‌کند.';

  @override
  String get smsPermission => '۱. مجوز پیامک';

  @override
  String get smsPermissionDesc =>
      'امکان خواندن پیامک‌های تراکنش بانکی ورودی برای ثبت خودکار را فراهم می‌کند.';

  @override
  String get finishSetup => 'پایان راه‌اندازی';

  @override
  String get grant => 'اعطا';

  @override
  String get appNameShort => 'Aspends';

  @override
  String get splashTagline => 'مدیریت هوشمند پول';

  @override
  String get budget => 'بودجه';

  @override
  String overBudgetBy(String amount) {
    return '⚠️ بیش از بودجه به اندازه $amount';
  }

  @override
  String get balanceDetailsTitle => 'جزئیات موجودی';

  @override
  String get editBalanceTitle => 'ویرایش موجودی';

  @override
  String get tapHoldToEditBalance => 'برای ویرایش موجودی لمس کرده و نگه دارید';

  @override
  String get longPressBalanceCardHint =>
      'کارت موجودی را در صفحه اصلی لمس طولانی کنید';

  @override
  String get newBalanceLabel => 'موجودی جدید';

  @override
  String get viewAll => 'مشاهده همه';

  @override
  String get searchHint => 'جستجوی دسته‌بندی‌ها یا یادداشت‌ها...';

  @override
  String get emptyWalletTitle => 'کیف پول شما خالی است';

  @override
  String get emptyWalletDesc =>
      'با افزودن دستی یک تراکنش شروع کنید یا تشخیص خودکار را برای پیگیری بی‌دردسر هزینه‌ها فعال کنید.';

  @override
  String get addPerson => 'افزودن شخص';

  @override
  String get addNewPerson => 'افزودن شخص جدید';

  @override
  String get editPerson => 'ویرایش شخص';

  @override
  String get addPhoto => 'افزودن تصویر';

  @override
  String get personName => 'نام شخص';

  @override
  String get youGet => 'طلب شما';

  @override
  String get youGive => 'بدهی شما';

  @override
  String get youWillGet => 'طلبکار خواهید شد';

  @override
  String get youWillGive => 'بدهکار خواهید شد';

  @override
  String get noPeopleYet => 'هنوز شخصی اضافه نشده است';

  @override
  String get searchPeople => 'جستجوی افراد...';

  @override
  String get enterNameHint =>
      'نام شخصی که می‌خواهید تراکنش‌هایش را پیگیری کنید وارد نمایید';

  @override
  String get updateDetailsHint => 'جزئیات این شخص را به‌روزرسانی کنید';

  @override
  String get expenses => 'هزینه‌ها';

  @override
  String get history => 'تاریخچه';

  @override
  String get overview => 'نمای کلی';

  @override
  String get trends => 'روندها';

  @override
  String get categories => 'دسته‌بندی‌ها';

  @override
  String get noDataFound => 'هیچ داده‌ای یافت نشد';

  @override
  String get appColor => 'رنگ برنامه';

  @override
  String get selectColor => 'یک رنگ سفارشی برای برنامه انتخاب کنید';

  @override
  String get welcomeTitle => 'به Aspends Tracker خوش آمدید';

  @override
  String get welcomeSubtitle => 'همراه مالی شخصی شما';

  @override
  String get welcomeDesc =>
      'درآمد و هزینه‌های خود را پیگیری کنید و پول خود را به‌راحتی مدیریت کنید. همیشه به اهداف مالی خود مسلط باشید.';

  @override
  String get smartTrackingTitle => 'پیگیری هوشمند تراکنش‌ها';

  @override
  String get smartTrackingSubtitle => 'مالی خود را ساماندهی کنید';

  @override
  String get smartTrackingDesc =>
      'تراکنش‌ها را دسته‌بندی کنید، یادداشت اضافه کنید و دید دقیقی نسبت به الگوی خرج کردن خود به دست آورید.';

  @override
  String get peopleTrackingTitle => 'حساب‌وکتاب با افراد';

  @override
  String get peopleTrackingSubtitle => 'مدیریت هزینه‌های مشترک';

  @override
  String get peopleTrackingDesc =>
      'پولی که به دیگران بدهکار هستید یا از آن‌ها طلب دارید را پیگیری کنید. عالی برای هم‌خانه‌ها، دوستان و خانواده.';

  @override
  String get analyticsTitle => 'تحلیل‌های زیبا';

  @override
  String get analyticsSubtitle => 'داده‌های خود را تجسم کنید';

  @override
  String get analyticsDesc =>
      'نمودارها به شما کمک می‌کنند عادت‌های خرج کردن و روندهای مالی خود را درک کنید.';

  @override
  String get offlineTitle => 'کاملاً آفلاین';

  @override
  String get offlineSubtitle => 'داده‌های شما خصوصی می‌ماند';

  @override
  String get offlineDesc =>
      'تمام داده‌های مالی شما به‌صورت محلی روی دستگاه ذخیره می‌شوند. بدون نیاز به اینترنت، با حریم خصوصی کامل.';

  @override
  String get autoDetectTitle => 'تشخیص خودکار تراکنش';

  @override
  String get autoDetectSubtitle => 'هوشمند و خودکار';

  @override
  String get autoDetectDesc =>
      'تراکنش‌ها را به‌طور خودکار از اعلان‌های بانکی تشخیص دهید. دیگر نیازی به ثبت دستی نیست!';

  @override
  String get readyTitle => 'آماده شروع هستید؟';

  @override
  String get readySubtitle => 'بیایید سفر شما را آغاز کنیم';

  @override
  String get readyDesc =>
      'همه‌چیز آماده است! همین امروز پیگیری امور مالی و کنترل پول خود را شروع کنید.';

  @override
  String get introFeaturesLabel => 'کارهایی که می‌توانید انجام دهید';

  @override
  String get introCurrencyTitle => 'ارز خود را انتخاب کنید';

  @override
  String get introCurrencySubtitle => 'هر مبلغ، با ارز شما';

  @override
  String get introCurrencyDesc =>
      'ارزی را که در زندگی روزمره خرج می‌کنید انتخاب کنید. ما همه مبالغ را متناسب با آن نمایش می‌دهیم — هر زمان که بخواهید می‌توانید در تنظیمات تغییرش دهید.';

  @override
  String get introCurrencyDetectedLabel => 'تشخیص‌داده‌شده از دستگاه شما';

  @override
  String get introTrustOffline => '۱۰۰٪ روی دستگاه';

  @override
  String get introTrustPrivate => 'بدون هیچ‌گونه آپلود';

  @override
  String get introTrustControl => 'خاموش کردن در هر زمان';

  @override
  String get introAutoDetectOffLabel => 'تشخیص خودکار خاموش';

  @override
  String get settingUpApp => 'در حال راه‌اندازی برنامه...';

  @override
  String get skip => 'رد شدن';

  @override
  String get next => 'بعدی';

  @override
  String get getStarted => 'شروع کنید';

  @override
  String get requestMoney => 'درخواست وجه';

  @override
  String get requestMoneyTooltip => 'درخواست وجه از طریق UPI';

  @override
  String get generateQr => 'ساخت QR پرداخت';

  @override
  String get sortByNameAZ => 'نام (الف-ی)';

  @override
  String get sortByNameZA => 'نام (ی-الف)';

  @override
  String get sortByBalanceHighest => 'موجودی (بیشترین)';

  @override
  String get sortByBalanceLowest => 'موجودی (کمترین)';

  @override
  String get upiIdNotSet =>
      'شناسه UPI برای این شخص تنظیم نشده است. لطفاً از بخش ویرایش اضافه کنید.';

  @override
  String get couldNotFindUpiApp => 'برنامه پرداخت UPI یافت نشد';

  @override
  String get noTransactionsYet => 'هنوز تراکنشی وجود ندارد';

  @override
  String get addFirstTransaction => 'اولین تراکنش خود را با این شخص اضافه کنید';

  @override
  String get settleBalance => 'تسویه حساب';

  @override
  String settleBalanceDesc(String amount) {
    return 'این کار یک تراکنش به مبلغ $amount اضافه می‌کند تا موجودی صفر شود. ادامه می‌دهید؟';
  }

  @override
  String get settle => 'تسویه';

  @override
  String get deletePerson => 'حذف شخص';

  @override
  String deletePersonDesc(String name) {
    return 'آیا از حذف $name مطمئن هستید؟ این عمل قابل بازگشت نیست.';
  }

  @override
  String get deleteTransactionDesc => 'آیا از حذف این تراکنش مطمئن هستید؟';

  @override
  String get update => 'به‌روزرسانی';

  @override
  String get sortTransactionsBy => 'مرتب‌سازی تراکنش‌ها بر اساس';

  @override
  String get sortByDateRecent => 'تاریخ (جدیدترین)';

  @override
  String get sortByDateOldest => 'تاریخ (قدیمی‌ترین)';

  @override
  String get sortByAmountHighest => 'مبلغ (بیشترین)';

  @override
  String get sortByAmountLowest => 'مبلغ (کمترین)';

  @override
  String get rangeAll => 'همه';

  @override
  String get rangeDay => 'روز';

  @override
  String get rangeWeek => 'هفته';

  @override
  String get rangeMonth => 'ماه';

  @override
  String get rangeYear => 'سال';

  @override
  String get topCategory => 'بیشترین دسته‌بندی';

  @override
  String get noSpending => 'بدون هزینه';

  @override
  String get avgDailySpend => 'میانگین هزینه روزانه';

  @override
  String get perDay => 'در روز';

  @override
  String get monitoredApps => 'برنامه‌های تحت نظر';

  @override
  String get searchAppsHint => 'جستجوی برنامه‌های پرداخت یا بانکی...';

  @override
  String get noEligibleApps => 'برنامه واجد شرایطی یافت نشد';

  @override
  String get noAppsMatchSearch => 'هیچ برنامه‌ای با جستجوی شما مطابقت ندارد';

  @override
  String get unknownApp => 'برنامه ناشناس';

  @override
  String errorLoadingApps(String error) {
    return 'خطا در بارگذاری برنامه‌ها: $error';
  }

  @override
  String selectedCount(int count) {
    return '$count انتخاب‌شده';
  }

  @override
  String get ignorePatternsTooltip => 'نادیده گرفتن الگوها';

  @override
  String get deleteSelectedTooltip => 'حذف موارد انتخاب‌شده';

  @override
  String get clearHistoryTitle => 'پاک کردن تاریخچه؟';

  @override
  String get clearHistoryDesc =>
      'این کار تمام گزارش‌های تشخیص ذخیره‌شده را حذف می‌کند.';

  @override
  String get clear => 'پاک کردن';

  @override
  String get transactionDetected => 'تراکنش تشخیص داده شد';

  @override
  String get notificationLogged => 'اعلان ثبت شد';

  @override
  String get patternNotMatched => 'الگو مطابقت نداشت';

  @override
  String get notificationDataTitle => 'داده‌های اعلان';

  @override
  String get copiedToClipboard => 'پیام در کلیپ‌بورد کپی شد';

  @override
  String get copy => 'کپی';

  @override
  String get smsMessage => 'پیامک';

  @override
  String get received => 'دریافت‌شده';

  @override
  String get paid => 'پرداخت‌شده';

  @override
  String get listeningHint => 'در حال گوش دادن...';

  @override
  String get keepSpeaking => 'به صحبت ادامه دهید...';

  @override
  String get done => 'انجام شد';

  @override
  String get fullBackupTitle => 'پشتیبان کامل';

  @override
  String get fullBackupDesc => 'ذخیره همه داده‌ها و تصاویر رسید در یک فایل';

  @override
  String get restoreBackupTitle => 'بازیابی پشتیبان';

  @override
  String get restoreBackupDesc => 'بازیابی داده‌ها از یک فایل پشتیبان';

  @override
  String get backupCompleted => 'پشتیبان‌گیری با موفقیت انجام شد!';

  @override
  String backupFailed(String error) {
    return 'پشتیبان‌گیری ناموفق بود: $error';
  }

  @override
  String get restoreCompleted => 'داده‌ها با موفقیت بازیابی شدند!';

  @override
  String get restoreFailedCancelled => 'بازیابی ناموفق بود یا لغو شد';

  @override
  String restoreFailed(String error) {
    return 'بازیابی ناموفق بود: $error';
  }

  @override
  String get pdfExported => 'خروجی PDF با موفقیت ایجاد شد!';

  @override
  String pdfExportFailed(String error) {
    return 'خروجی PDF ناموفق بود: $error';
  }

  @override
  String get peopleExported => 'داده‌های افراد خروجی گرفته شد!';

  @override
  String peopleExportFailed(String error) {
    return 'خروجی داده‌های افراد ناموفق بود: $error';
  }

  @override
  String get allDataDeleted => 'تمام داده‌ها با موفقیت حذف شدند!';

  @override
  String get introReset => 'معرفی با موفقیت بازنشانی شد!';

  @override
  String get selectRestoreMode => 'انتخاب حالت بازیابی';

  @override
  String get restoreModeDesc =>
      'نحوه برخورد با سوابق تراکنش موجود هنگام بازیابی داده‌ها را انتخاب کنید.';

  @override
  String get mergeSkipDuplicates => 'ادغام و رد کردن تکراری‌ها';

  @override
  String get mergeSkipDesc =>
      'جلوگیری از موارد تکراری در حالی که همه موارد جدید یکتا حفظ می‌شوند.';

  @override
  String get overwriteConflicts => 'بازنویسی و به‌روزرسانی تعارض‌ها';

  @override
  String get overwriteConflictsDesc =>
      'جایگزینی سوابق تراکنش موجود با نسخه پشتیبان در صورت وجود تعارض.';

  @override
  String get exportCsvTitle => 'خروجی تراکنش‌ها (CSV)';

  @override
  String get exportCsvDesc => 'خروجی گرفتن از تراکنش‌ها به فرمت CSV';

  @override
  String get exportCsvSuccess => 'خروجی با موفقیت انجام شد!';

  @override
  String exportCsvFailed(String error) {
    return 'خروجی ناموفق بود: $error';
  }

  @override
  String get exportPeopleTitle => 'خروجی داده‌های افراد';

  @override
  String get exportPeopleDesc => 'پشتیبان‌گیری از تراکنش‌های افراد';

  @override
  String get exportPdfTitle => 'خروجی به‌صورت PDF';

  @override
  String get exportPdfDesc => 'ایجاد گزارش‌های PDF';

  @override
  String get biometricNotSupported =>
      'احراز هویت بیومتریک در این دستگاه پشتیبانی نمی‌شود';

  @override
  String get noBiometricMethods => 'هیچ روش احراز هویت بیومتریکی در دسترس نیست';

  @override
  String get authenticateReason => 'برای فعال‌سازی قفل برنامه احراز هویت کنید';

  @override
  String get authFailedAppLockNotEnabled =>
      'احراز هویت ناموفق بود. قفل برنامه فعال نشد.';

  @override
  String get appLockEnabledSuccess => 'قفل برنامه با موفقیت فعال شد';

  @override
  String get appLockDisabledSuccess => 'قفل برنامه با موفقیت غیرفعال شد';

  @override
  String get failedToEnableAppLock => 'فعال‌سازی قفل برنامه ناموفق بود';

  @override
  String get failedToDisableAppLock => 'غیرفعال‌سازی قفل برنامه ناموفق بود';

  @override
  String get pickAppColor => 'انتخاب رنگ برنامه';

  @override
  String get reset => 'بازنشانی';

  @override
  String get selectAction => 'انتخاب';

  @override
  String get appColorResetDefault => 'رنگ برنامه به پیش‌فرض بازنشانی شد!';

  @override
  String get deviceNotSupportBiometricsOrAuth =>
      'دستگاه از بیومتریک یا احراز هویت دستگاه پشتیبانی نمی‌کند.';

  @override
  String get appLockEnabledDot => 'قفل برنامه فعال شد.';

  @override
  String get appLockDisabledDot => 'قفل برنامه غیرفعال شد.';

  @override
  String get cautionToUse => 'احتیاط در استفاده';

  @override
  String get autoDetectCautionDesc =>
      'این ویژگی ۱۰۰٪ بی‌نقص نیست اما ممکن است کار کند. تمام پیامک‌ها و اعلان‌ها برای حفظ کامل حریم خصوصی ۱۰۰٪ به‌صورت محلی روی دستگاه پردازش می‌شوند.';

  @override
  String get autoDetectSettingSubtitle => 'تشخیص خودکار تراکنش‌ها از اعلان‌ها';

  @override
  String get permissionsRequiredNoAccess =>
      'مجوزها لازم است: هیچ دسترسی به اعلان یا پیامک داده نشده است. تشخیص خودکار فعال نمی‌شود.';

  @override
  String get noteNotificationAccessMissing =>
      'توجه: دسترسی به اعلان‌ها وجود ندارد. فقط تشخیص پیامک کار خواهد کرد.';

  @override
  String get noteSmsPermissionMissing =>
      'توجه: مجوز پیامک وجود ندارد. فقط تشخیص اعلان‌ها کار خواهد کرد.';

  @override
  String get autoDetectionEnabledExclaim => 'تشخیص خودکار فعال شد!';

  @override
  String get autoDetectionDisabledExclaim => 'تشخیص خودکار غیرفعال شد!';

  @override
  String get processRecentDataTitle => 'پردازش داده‌های اخیر';

  @override
  String get processRecentDataSubtitle =>
      'اسکن اعلان‌های اخیر برای یافتن تراکنش‌ها';

  @override
  String get recentDataProcessed => 'داده‌های اخیر با موفقیت پردازش شدند!';

  @override
  String get errorProcessingData => 'خطا در پردازش داده‌ها';

  @override
  String get testDetectionLogicTitle => 'آزمایش منطق تشخیص';

  @override
  String get testDetectionLogicSubtitle =>
      'شبیه‌سازی یک اعلان برای بررسی تجزیه';

  @override
  String get showDetectionHistoryTitle => 'نمایش تاریخچه تشخیص';

  @override
  String get showDetectionHistorySubtitle =>
      'مشاهده گزارش‌های دقیق تراکنش‌های تشخیص‌داده‌شده';

  @override
  String get autoDeleteUndetectedTitle => 'حذف خودکار تاریخچه تشخیص‌داده‌نشده';

  @override
  String get autoDeleteUndetectedSubtitle =>
      'حذف موارد تشخیص‌داده‌نشده پس از ۱۲ ساعت';

  @override
  String get detectionKeywordsTitle => 'کلیدواژه‌های تشخیص';

  @override
  String get detectionKeywordsSubtitle =>
      'کلماتی که تشخیص خودکار را فعال می‌کنند';

  @override
  String get detectionKeywordsSheetDesc =>
      'این کلمات یا عبارت‌های کوتاه با پیام‌های بانکی ورودی مطابقت داده می‌شوند تا تراکنش‌های درآمد (سبز) و هزینه (قرمز) به‌طور خودکار تشخیص داده شوند. برای ویرایش یا حذف هر کلیدواژه روی آن ضربه بزنید.';

  @override
  String get keywordsInYourLanguage => 'به زبان شما';

  @override
  String get keywordsEnglishSection => 'انگلیسی';

  @override
  String get keywordsOtherSection => 'سایر';

  @override
  String get noKeywordsYet => 'هنوز کلیدواژه‌ای وجود ندارد';

  @override
  String get addKeywordTitle => 'افزودن کلیدواژه';

  @override
  String get keywordHint =>
      'مثلاً واریز، یا یک عبارت کوتاه مانند \'مبلغ دریافت شد\'';

  @override
  String get editKeywordTitle => 'ویرایش کلیدواژه';

  @override
  String get removeKeyword => 'حذف کلیدواژه';

  @override
  String get testParserDiagnosticTitle => 'آزمایش عیب‌یابی تجزیه‌گر';

  @override
  String get testParserDiagnosticDesc =>
      'یک پیام اعلان نمونه وارد کنید تا ببینید تجزیه‌گر ما چگونه آن را پردازش می‌کند.';

  @override
  String get pasteNotificationHint => 'متن اعلان را اینجا جای‌گذاری کنید...';

  @override
  String get statusBalanceSync => 'همگام‌سازی موجودی';

  @override
  String get statusNoActionDetected => 'عملیاتی تشخیص داده نشد';

  @override
  String get transactionType => 'نوع';

  @override
  String get resultLabelMerchant => 'فروشنده';

  @override
  String get resultLabelBank => 'بانک';

  @override
  String get balanceLabel => 'موجودی';

  @override
  String get resultLabelConfidence => 'اطمینان';

  @override
  String get unknown => 'ناشناس';

  @override
  String get general => 'عمومی';

  @override
  String get notAvailable => 'ناموجود';

  @override
  String get close => 'بستن';

  @override
  String get parseText => 'تجزیه متن';

  @override
  String get deleteAllDataTitle => 'حذف همه داده‌ها';

  @override
  String get deleteAllDataWarningSubtitle => '⚠️ این عمل قابل بازگشت نیست';

  @override
  String get resetIntroTitle => 'بازنشانی معرفی';

  @override
  String get resetIntroSubtitle => 'نمایش دوباره صفحات معرفی';

  @override
  String get incomeCategories => 'دسته‌بندی‌های درآمد';

  @override
  String get incomeCategoriesDesc => 'مدیریت دسته‌بندی‌ها برای درآمد';

  @override
  String get expenseCategories => 'دسته‌بندی‌های هزینه';

  @override
  String get expenseCategoriesDesc => 'مدیریت دسته‌بندی‌ها برای هزینه‌ها';

  @override
  String get accountsTitle => 'حساب‌ها';

  @override
  String get accountsDesc => 'مدیریت حساب‌های شما';

  @override
  String get enterNamePlaceholder => 'نام را وارد کنید...';

  @override
  String get aboutAppSubtitle =>
      'توسعه‌دهنده، حریم خصوصی، پشتیبانی و موارد بیشتر';

  @override
  String get setMonthlySpendingLimit => 'تنظیم سقف هزینه ماهانه';

  @override
  String get joinPreviousMonthBalanceTitle => 'افزودن موجودی ماه قبل';

  @override
  String get joinPreviousMonthBalanceDesc =>
      'گنجاندن موجودی ماه قبل در مجموع فعلی';

  @override
  String get setMonthlyBudgetTitle => 'تنظیم بودجه ماهانه';

  @override
  String get budgetAmountLabel => 'مبلغ بودجه';

  @override
  String get budgetUpdated => 'بودجه به‌روزرسانی شد!';

  @override
  String get confirmDeleteTitle => 'تأیید حذف';

  @override
  String get confirmDeleteAllDesc =>
      'آیا مطمئن هستید که می‌خواهید همه تراکنش‌ها را حذف کرده و موجودی خود را بازنشانی کنید؟ این عمل قابل بازگشت نیست.';

  @override
  String get deleteAllButton => 'حذف همه';

  @override
  String get failedDeleteAllData =>
      'حذف همه داده‌ها ناموفق بود. لطفاً دوباره تلاش کنید.';

  @override
  String get resetIntroConfirmDesc =>
      'این کار باعث می‌شود دفعه بعد که برنامه را باز می‌کنید، صفحات معرفی دوباره نمایش داده شوند. داده‌های شما بدون تغییر باقی می‌ماند.';

  @override
  String editFieldTitle(String field) {
    return 'ویرایش $field';
  }

  @override
  String enterFieldHint(String field) {
    return '$field را وارد کنید';
  }

  @override
  String statusLabel(String status) {
    return 'وضعیت: $status';
  }

  @override
  String manageItemsTitle(String type) {
    return 'مدیریت $typeها';
  }

  @override
  String noItemsFound(String type) {
    return 'هیچ $type یافت نشد.';
  }

  @override
  String addItemButton(String type) {
    return 'افزودن $type';
  }

  @override
  String editItemTitle(String type) {
    return 'ویرایش $type';
  }

  @override
  String itemNameLabel(String type) {
    return 'نام $type';
  }

  @override
  String get chooseIconLabel => 'انتخاب آیکون';

  @override
  String monthlyLimitSubtitle(String budget) {
    return 'سقف ماهانه: $budget';
  }

  @override
  String failedResetIntro(String error) {
    return 'بازنشانی معرفی ناموفق بود. لطفاً دوباره تلاش کنید.\\n$error';
  }

  @override
  String get failedUpdateAutoDetection => 'به‌روزرسانی تشخیص خودکار ناموفق بود';

  @override
  String get actionCannotBeUndone => 'این عمل قابل بازگشت نیست.';

  @override
  String deleteTransactionsCountTitle(int count) {
    return 'حذف $count تراکنش؟';
  }

  @override
  String deletedTransactionsCount(int count) {
    return '$count تراکنش حذف شد';
  }

  @override
  String get transactionHistoryTitle => 'تاریخچه تراکنش‌ها';

  @override
  String get upiIdMissingTitle => 'شناسه UPI موجود نیست';

  @override
  String get upiIdMissingDesc =>
      'لطفاً برای درخواست وجه از طریق کد QR، شناسه UPI خود را در تنظیمات وارد کنید.';

  @override
  String get openSettings => 'باز کردن تنظیمات';

  @override
  String get recipientFallback => 'گیرنده';

  @override
  String get paymentLinkCopied => 'لینک پرداخت کپی شد!';

  @override
  String get linkButton => 'لینک';

  @override
  String get shareQr => 'اشتراک‌گذاری QR';

  @override
  String get upiPaymentLinkSubject => 'لینک پرداخت UPI';

  @override
  String requestingFrom(String name) {
    return 'درخواست از $name';
  }

  @override
  String upiIdColonValue(String id) {
    return 'شناسه UPI: $id';
  }

  @override
  String failedShareQr(String error) {
    return 'اشتراک‌گذاری تصویر QR ناموفق بود: $error';
  }

  @override
  String payViaUpiQrFor(String name) {
    return 'پرداخت از طریق QR کد UPI برای $name';
  }

  @override
  String get pleaseSelectPerson => 'لطفاً یک شخص را انتخاب کنید';

  @override
  String get amountInInr => 'مبلغ به INR';

  @override
  String get currency => 'ارز';

  @override
  String get selectCurrency => 'انتخاب ارز';

  @override
  String get searchCurrency => 'جستجوی ارز';

  @override
  String get autoDetectCurrency => 'تشخیص خودکار ارز';

  @override
  String get autoDetectCurrencyDesc => 'تطبیق خودکار با منطقه دستگاه شما';

  @override
  String get popularCurrencies => 'محبوب';

  @override
  String get allCurrencies => 'همه ارزها';

  @override
  String get noCurrencyFound => 'هیچ ارزی یافت نشد';

  @override
  String get requiredField => 'الزامی';

  @override
  String get quickCategories => 'دسته‌بندی‌های سریع';

  @override
  String get saveToPerson => 'ذخیره برای شخص';

  @override
  String get noPeopleCreateHint =>
      'هنوز شخصی اضافه نشده است. از بخش افراد، شخص ایجاد کنید.';

  @override
  String get selectPersonLabel => 'انتخاب شخص';

  @override
  String get selectCategoryTitle => 'انتخاب دسته‌بندی';

  @override
  String get updateTransactionButton => 'به‌روزرسانی تراکنش';

  @override
  String get saveTransactionButton => 'ذخیره تراکنش';

  @override
  String linkedToRecord(String name) {
    return 'متصل به سابقه $name';
  }

  @override
  String selectItemTitle(String type) {
    return 'انتخاب $type';
  }

  @override
  String get personSingular => 'شخص';

  @override
  String get error => 'خطا';

  @override
  String get retry => 'تلاش مجدد';

  @override
  String get setupFailedRetry =>
      'تکمیل راه‌اندازی ناموفق بود. لطفاً دوباره تلاش کنید.';

  @override
  String get backButton => 'بازگشت';

  @override
  String get voiceInputExampleHint =>
      'چیزی مثل \'۵۰۰ برای شام خرج کردم\' بگویید';

  @override
  String get autoDetectionEnabledSuccess => 'تشخیص خودکار با موفقیت فعال شد!';

  @override
  String openingRequestQrFor(String name) {
    return 'در حال باز کردن QR درخواست برای $name';
  }

  @override
  String get add => 'افزودن';

  @override
  String get uncategorized => 'دسته‌بندی‌نشده';

  @override
  String get timeLabel => 'زمان';

  @override
  String get statusColumnLabel => 'وضعیت';

  @override
  String get completedLabel => 'تکمیل‌شده';

  @override
  String get notes => 'یادداشت‌ها';

  @override
  String get serviceLabel => 'سرویس';

  @override
  String get refIdLabel => 'شناسه مرجع';

  @override
  String get detectedViaLabel => 'تشخیص از طریق';

  @override
  String get attachmentsLabel => 'پیوست‌ها';

  @override
  String get originalLogLabel => 'گزارش اصلی';

  @override
  String get noNoteProvided => 'یادداشتی ثبت نشده است';

  @override
  String get tapToUnlock => 'برای باز کردن قفل ضربه بزنید';

  @override
  String get addPeopleEmptyDesc =>
      'افراد را اضافه کنید تا تراکنش‌های خود با آن‌ها را پیگیری کنید';

  @override
  String get noPeopleMatchSearch => 'هیچ شخصی با جستجوی شما مطابقت ندارد';

  @override
  String get okay => 'باشه';

  @override
  String get confirm => 'تأیید';

  @override
  String get ok => 'تأیید';

  @override
  String get unexpectedErrorOccurred => 'یک خطای غیرمنتظره رخ داد';

  @override
  String get autoDetectionActive => 'تشخیص خودکار فعال است';

  @override
  String get unknownSource => 'منبع ناشناس';

  @override
  String get noMessageContentAvailable => 'محتوای پیامی در دسترس نیست';

  @override
  String get addManually => 'افزودن دستی';

  @override
  String get detectedAsIncome => 'تشخیص به‌عنوان درآمد';

  @override
  String get detectedAsExpense => 'تشخیص به‌عنوان هزینه';

  @override
  String sourceColonValue(String source) {
    return 'منبع: $source';
  }

  @override
  String get sourceNotification => 'اعلان';

  @override
  String get sourceSms => 'پیامک';

  @override
  String get sourceRecheckHistory => 'بررسی مجدد تاریخچه';

  @override
  String get sourceManualAddHistory => 'افزودن دستی (تاریخچه)';

  @override
  String get recentLabel => 'جدیدترین';

  @override
  String get oldestLabel => 'قدیمی‌ترین';

  @override
  String get highestLabel => 'بیشترین';

  @override
  String get lowestLabel => 'کمترین';

  @override
  String get glassBlurEffectsTitle => 'جلوه‌های محو شیشه‌ای';

  @override
  String get glassBlurEffectsSubtitle =>
      'محوشدگی نرم روی پنل‌ها و پنجره‌های شیشه‌ای — توان پردازشی بیشتری مصرف می‌کند؛ در دستگاه‌های قدیمی‌تر برای روان‌تر شدن خاموش کنید.';

  @override
  String get tourBalanceCardTitle => 'موجودی شما';

  @override
  String get tourBalanceCardDesc =>
      'برای جزئیات درآمد و هزینه ضربه بزنید. برای ویرایش موجودی اولیه نگه دارید.';

  @override
  String get tourAddIncomeTitle => 'افزودن درآمد';

  @override
  String get tourAddIncomeDesc => 'پولی را که دریافت کرده‌اید ثبت کنید.';

  @override
  String get tourMicTitle => 'ثبت با صدا';

  @override
  String get tourMicDesc =>
      'نگه دارید، مبلغ و موضوع را بگویید و رها کنید — به‌طور خودکار ذخیره می‌شود.';

  @override
  String get tourAddExpenseTitle => 'افزودن هزینه';

  @override
  String get tourAddExpenseDesc => 'پولی را که خرج کرده‌اید ثبت کنید.';

  @override
  String get tourAddPersonTitle => 'افزودن شخص';

  @override
  String get tourAddPersonDesc =>
      'بدهی و طلب خود با دیگران را در طول زمان پیگیری کنید.';

  @override
  String get tourPersonCardTitle => 'باز کردن دفتر حساب';

  @override
  String get tourPersonCardDesc =>
      'روی کارت ضربه بزنید تا تاریخچه کامل با این شخص را ببینید و تسویه کنید.';

  @override
  String get tourPayNowTitle => 'تسویه حساب';

  @override
  String get tourPayNowDesc => 'بدهی خود را مستقیماً از طریق UPI پرداخت کنید.';

  @override
  String get tourEditPersonTitle => 'ویرایش شخص';

  @override
  String get tourEditPersonDesc => 'نام یا تصویر او را تغییر دهید.';

  @override
  String get tourDeletePersonTitle => 'دقت کنید — نگه داشتن حذف می‌کند';

  @override
  String get tourDeletePersonDesc =>
      'نگه داشتن این سرصفحه، این شخص و تاریخچه‌اش را برای همیشه حذف می‌کند. ابتدا از شما تأیید گرفته می‌شود.';

  @override
  String get tourDeleteTxTitle => 'برای حذف نگه دارید';

  @override
  String get tourDeleteTxDesc =>
      'برای ویرایش تراکنش ضربه بزنید، یا برای حذف آن را نگه دارید.';

  @override
  String get replayTipsTitle => 'نمایش دوباره راهنماها';

  @override
  String get replayTipsSubtitle => 'پخش مجدد راهنماهای اشاره‌گر در هر صفحه.';

  @override
  String get replayTipsDone =>
      'دفعه بعد که آن صفحات را باز کنید، راهنماها دوباره نمایش داده می‌شوند.';

  @override
  String get undo => 'واگرد';

  @override
  String get transactionDeleted => 'تراکنش حذف شد';

  @override
  String get rangeCustom => 'سفارشی';

  @override
  String get selectDateRangeTitle => 'انتخاب بازه زمانی';

  @override
  String get filterSectionTitle => 'فیلتر';

  @override
  String get allCategories => 'همه دسته‌بندی‌ها';

  @override
  String get allAccounts => 'همه حساب‌ها';

  @override
  String get clearFilters => 'پاک کردن فیلترها';

  @override
  String get searchSettingsHint => 'جستجوی تنظیمات';

  @override
  String get noSettingsFound => 'تنظیم مشابهی یافت نشد';

  @override
  String get micBlockedTitle => 'میکروفون مسدود است';

  @override
  String get micBlockedDesc =>
      'دسترسی به میکروفون را رد کرده‌اید. برای استفاده از ورودی صوتی، آن را در تنظیمات سیستم فعال کنید.';

  @override
  String get noResultsInRangeHint => 'موردی در بازه انتخاب‌شده یافت نشد.';

  @override
  String get searchAllTime => 'جستجو در همه زمان‌ها';

  @override
  String get exportRangeTitle => 'بازه خروجی';

  @override
  String get exportRangeAll => 'همه زمان‌ها';

  @override
  String get exportRangeCustom => 'بازه سفارشی';

  @override
  String get hapticFeedbackTitle => 'بازخورد لمسی';

  @override
  String get hapticFeedbackDesc => 'لرزش هنگام لمس و انجام کارها';

  @override
  String get transferLabel => 'انتقال';

  @override
  String get transferBetweenAccounts => 'این یک انتقال بین حساب‌های خودم است';

  @override
  String get toAccountLabel => 'به حساب';

  @override
  String get transferDesc =>
      'پول را بین حساب‌های خودتان جابه‌جا می‌کند — به‌عنوان درآمد یا هزینه شمارش نمی‌شود';

  @override
  String get accountsMustDiffer => 'دو حساب متفاوت انتخاب کنید';

  @override
  String get multiplePeopleMentioned =>
      'بیش از یک شخص ذکر شده است، بنابراین به‌طور خودکار متصل نشد. تقسیم را دستی اضافه کنید.';

  @override
  String get syncingTooltip => 'در حال بررسی پیام‌های بانکی جدید…';

  @override
  String get deleteItemTitle => 'حذف این مورد؟';

  @override
  String get deleteItemInUseDesc =>
      'در تراکنش‌های موجود استفاده شده است — برچسب فعلی خود را حفظ می‌کنند. این کار فقط آن را از فهرست انتخاب حذف می‌کند.';

  @override
  String get hideAmounts => 'پنهان کردن مبالغ';

  @override
  String get showAmounts => 'نمایش مبالغ';

  @override
  String get currencyChangeWarningTitle => 'تغییر ارز؟';

  @override
  String get currencyChangeWarningDesc =>
      'این کار فقط نحوه نمایش مبالغ را تغییر می‌دهد. مبالغ تراکنش‌های موجود تبدیل نمی‌شوند.';

  @override
  String get transactionTypeLabel => 'نوع';

  @override
  String get reviewBeforeSaving => 'بررسی پیش از ذخیره';

  @override
  String get invalidAmount => 'مبلغ معتبری بزرگ‌تر از صفر وارد کنید';

  @override
  String get staleTransactionError =>
      'ذخیره تغییر ممکن نشد — لطفاً این تراکنش را دوباره باز کنید و تلاش نمایید.';

  @override
  String get alsoAddToMainTransactions => 'افزودن به تراکنش‌های اصلی نیز';

  @override
  String forPersonLabel(String name) {
    return 'برای $name';
  }

  @override
  String get emptyNameError => 'لطفاً یک نام وارد کنید';

  @override
  String get personNameExists => 'شخصی با این نام از قبل وجود دارد';

  @override
  String get todayLabel => 'امروز';

  @override
  String get yesterdayLabel => 'دیروز';

  @override
  String get importSmsTitle => 'وارد کردن از پیامک';

  @override
  String get importSmsSubtitle => 'یافتن تراکنش‌های گذشته در صندوق پیامک';

  @override
  String get importRangeAllTitle => 'همه پیام‌ها';

  @override
  String get importRangeAllDesc => 'اسکن کل صندوق پیامک شما';

  @override
  String get importRangeDateTitle => 'از یک تاریخ';

  @override
  String get importRangeDateDesc => 'اسکن از یک تاریخ تا امروز';

  @override
  String get importPickDateHelp => 'وارد کردن پیام‌ها از';

  @override
  String get importScanning => 'در حال اسکن پیام‌های شما…';

  @override
  String get importNothingFound => 'تراکنش جدیدی یافت نشد';

  @override
  String get importNothingFoundDesc =>
      'هیچ پیامی در این بازه با تشخیص خودکار مطابقت نداشت یا از قبل در تاریخچه شماست.';

  @override
  String get importPermissionTitle => 'نیاز به دسترسی پیامک';

  @override
  String get importPermissionDesc =>
      'اجازه دسترسی پیامک را بدهید تا Aspends بتواند پیام‌های بانکی و پرداخت شما را پیدا کند.';

  @override
  String importFoundCount(int count) {
    return '$count مورد یافت شد';
  }

  @override
  String get importSelectAll => 'انتخاب همه';

  @override
  String get importDeselectAll => 'لغو انتخاب همه';

  @override
  String importConfirmButton(int count) {
    return 'وارد کردن $count مورد انتخاب‌شده';
  }

  @override
  String importDone(int count) {
    return 'وارد کردن کامل شد: $count مورد اضافه شد';
  }

  @override
  String get tourWalletsTitle => 'حساب‌های شما';

  @override
  String get tourWalletsDesc =>
      'برای دیدن موجودی هر حساب بکشید؛ فهرست زیر بر اساس آن فیلتر می‌شود. برای تغییر نام یا حذف کارت را نگه دارید. آخرین کارت یک حساب اضافه می‌کند.';

  @override
  String get tourDetectionTitle => 'تشخیص خودکار';

  @override
  String get tourDetectionDesc =>
      'پیامک‌های بانکی و اعلان‌های پرداخت به‌طور خودکار ثبت می‌شوند. برای بررسی موارد یافت‌شده ضربه بزنید.';

  @override
  String get tourSearchTitle => 'جستجو و فیلتر';

  @override
  String get tourSearchDesc =>
      'تراکنش‌های خود را جستجو کنید یا دکمه فیلتر را برای مرتب‌سازی و فیلتر بر اساس دسته‌بندی یا حساب بزنید.';

  @override
  String get tourHomeTxTitle => 'جزئیات تراکنش';

  @override
  String get tourHomeTxDesc =>
      'برای دیدن جزئیات یک تراکنش روی آن ضربه بزنید، سپس ویرایش یا حذف کنید.';

  @override
  String get tourPeopleSearchTitle => 'جستجو و مرتب‌سازی';

  @override
  String get tourPeopleSearchDesc =>
      'کسی را با نام پیدا کنید یا دکمه فیلتر را برای مرتب‌سازی بر اساس نام یا موجودی بزنید.';

  @override
  String get tourPersonSummaryTitle => 'چه کسی به چه کسی بدهکار است';

  @override
  String get tourPersonSummaryDesc =>
      'نشان می‌دهد او به شما بدهکار است یا شما به او، به همراه جمع کل.';

  @override
  String get tourRequestMoneyTitle => 'درخواست وجه';

  @override
  String get tourRequestMoneyDesc =>
      'یک کد QR از UPI نشان دهید تا بتوانند فوراً به شما پرداخت کنند.';

  @override
  String get tourPersonSortTitle => 'مرتب‌سازی تاریخچه';

  @override
  String get tourPersonSortDesc =>
      'تراکنش‌ها را بر اساس جدیدترین، قدیمی‌ترین، بیشترین یا کمترین مبلغ مرتب کنید.';

  @override
  String get tourPersonActionsTitle => 'افزودن و تسویه';

  @override
  String get tourPersonActionsDesc =>
      'وقتی بیشتر به شما بدهکار است + و وقتی شما بیشتر بدهکارید − را بزنید. تسویه حساب جمع کل را صفر می‌کند.';

  @override
  String get tourChartsRangeTitle => 'انتخاب بازه';

  @override
  String get tourChartsRangeDesc =>
      'بین همه، روز، هفته، ماه و سال جابه‌جا شوید — همه‌چیز در پایین دنبال می‌شود.';

  @override
  String get tourChartsStatsTitle => 'درآمد و هزینه‌ها';

  @override
  String get tourChartsStatsDesc =>
      'روی هر کارت ضربه بزنید تا تراکنش‌های پشت این مجموع را ببینید.';

  @override
  String get tourChartsTabsTitle => 'کاوش در نمودارها';

  @override
  String get tourChartsTabsDesc =>
      'برای دیدن ارقام روی یک ستون ضربه بزنید و روی یک دسته‌بندی در پایین ضربه بزنید تا تاریخچه فیلتر شود.';

  @override
  String get tourSettingsSearchTitle => 'جستجوی تنظیمات';

  @override
  String get tourSettingsSearchDesc =>
      'تایپ کنید تا مستقیماً به هر تنظیمی بروید.';

  @override
  String get tourSettingsDetectionTitle => 'تشخیص خودکار';

  @override
  String get tourSettingsDetectionDesc =>
      'تشخیص خودکار از پیامک‌ها و اعلان‌های بانکی را روشن کنید. همه‌چیز روی گوشی شما می‌ماند.';

  @override
  String get tourSettingsBackupTitle => 'از داده‌های خود پشتیبان بگیرید';

  @override
  String get tourSettingsBackupDesc =>
      'هیچ حساب کاربری یا سروری وجود ندارد، بنابراین برای حفظ داده‌ها از اینجا یک پشتیبان کامل بگیرید.';

  @override
  String get tourSettingsReplayTitle => 'پخش دوباره این راهنماها';

  @override
  String get tourSettingsReplayDesc =>
      'هر زمان خواستید برای دیدن دوباره همه راهنماها اینجا ضربه بزنید.';

  @override
  String get budgets => 'بودجه‌ها';

  @override
  String get categoryBudgets => 'بودجه دسته‌بندی‌ها';

  @override
  String get categoryBudgetsDesc => 'برای هر دسته‌بندی سقف هزینه تعیین کنید';

  @override
  String categoryBudgetsCount(int count) {
    return 'بودجه‌های فعال: $count';
  }

  @override
  String get addBudget => 'افزودن بودجه';

  @override
  String get editBudget => 'ویرایش بودجه';

  @override
  String get periodWeekly => 'هفتگی';

  @override
  String get periodMonthly => 'ماهانه';

  @override
  String get periodYearly => 'سالانه';

  @override
  String budgetSpentOf(String spent, String limit) {
    return '$spent از $limit';
  }

  @override
  String budgetLeft(String amount) {
    return '$amount باقیمانده';
  }

  @override
  String budgetDaysLeft(int count) {
    return 'روزهای باقیمانده در این دوره: $count';
  }

  @override
  String budgetDailyAllowance(String amount) {
    return 'می‌توانید روزانه $amount خرج کنید';
  }

  @override
  String get budgetNoBudgetsTitle => 'هنوز بودجه‌ای برای دسته‌بندی‌ها نیست';

  @override
  String get budgetNoBudgetsDesc =>
      'برای یک دسته‌بندی سقف بگذارید و هم‌زمان با خرج کردن ببینید چقدر باقی مانده است.';

  @override
  String get budgetDuplicate => 'این دسته‌بندی از قبل برای آن دوره بودجه دارد';

  @override
  String get budgetSaved => 'بودجه ذخیره شد';

  @override
  String get deleteBudgetTitle => 'حذف این بودجه؟';

  @override
  String get deleteBudgetDesc => 'تراکنش‌های شما تحت تأثیر قرار نمی‌گیرند.';

  @override
  String get selectCategoryPrompt => 'یک دسته‌بندی انتخاب کنید';

  @override
  String get budgetBiggestExpenses => 'بزرگ‌ترین هزینه‌ها';

  @override
  String get budgetNoSpendingYet => 'هنوز در این دوره هزینه‌ای ثبت نشده است';

  @override
  String get backupProtectTitle => 'محافظت از این پشتیبان؟';

  @override
  String get backupProtectDesc =>
      'برای رمزگذاری فایل پشتیبان یک رمز عبور اضافه کنید یا برای ذخیره بدون رمز آن را خالی بگذارید. رمز فراموش‌شده قابل بازیابی نیست.';

  @override
  String get backupPasswordOptionalLabel => 'رمز عبور (اختیاری)';

  @override
  String get backupPasswordRepeatLabel => 'تکرار رمز عبور';

  @override
  String get backupPasswordMismatch => 'رمزهای عبور مطابقت ندارند';

  @override
  String get backupPasswordTooShort => 'حداقل ۸ نویسه استفاده کنید';

  @override
  String get backupCreateAction => 'ایجاد پشتیبان';

  @override
  String get backupPasswordNeededTitle => 'رمز عبور پشتیبان';

  @override
  String get backupPasswordNeededDesc =>
      'این پشتیبان با رمز عبور محافظت شده است.';

  @override
  String get backupPasswordWrong => 'این رمز عبور فایل پشتیبان را باز نکرد';

  @override
  String get passwordLabel => 'رمز عبور';

  @override
  String get restoreAction => 'بازیابی';

  @override
  String get goals => 'اهداف';

  @override
  String get goalsDesc => 'برای چیزی پس‌انداز کنید و خریدهایتان را تیک بزنید';

  @override
  String goalsCount(int count) {
    return 'اهداف: $count';
  }

  @override
  String get addGoal => 'افزودن هدف';

  @override
  String get editGoal => 'ویرایش هدف';

  @override
  String get goalTitleLabel => 'برای چیست؟';

  @override
  String get goalTargetLabel => 'مبلغ هدف (اختیاری)';

  @override
  String get goalTargetHelp => 'برای استفاده از جمع چک‌لیست خالی بگذارید';

  @override
  String get goalDeadlineLabel => 'تاریخ هدف';

  @override
  String get goalNoDeadline => 'بدون تاریخ هدف';

  @override
  String get goalNoGoalsTitle => 'هنوز هدفی وجود ندارد';

  @override
  String get goalNoGoalsDesc =>
      'برای سفر، گجت یا مراسم یک هدف بسازید، نیازهایتان را فهرست کنید و پر شدن آن را ببینید.';

  @override
  String get goalSaved => 'هدف ذخیره شد';

  @override
  String get deleteGoalTitle => 'حذف این هدف؟';

  @override
  String get deleteGoalDesc => 'چک‌لیست آن نیز حذف خواهد شد.';

  @override
  String goalFundedOf(String funded, String target) {
    return '$funded از $target';
  }

  @override
  String get goalSavedLabel => 'کنار گذاشته‌شده';

  @override
  String get goalBoughtLabel => 'خریداری‌شده';

  @override
  String get goalRemainingLabel => 'هنوز مورد نیاز';

  @override
  String goalPerMonth(String amount) {
    return 'ماهانه $amount کنار بگذارید تا به‌موقع برسید';
  }

  @override
  String goalDaysLeft(int count) {
    return 'روزهای باقیمانده: $count';
  }

  @override
  String get goalOverdue => 'گذشته از تاریخ هدف';

  @override
  String get goalReached => 'به هدف رسیدید';

  @override
  String get goalUpdateSavings => 'به‌روزرسانی پس‌انداز';

  @override
  String get goalSavingsLabel => 'مبلغ کنار گذاشته‌شده';

  @override
  String get goalChecklist => 'چک‌لیست';

  @override
  String goalChecklistProgress(int done, int total) {
    return '$done از $total انجام‌شده';
  }

  @override
  String get addItem => 'افزودن مورد';

  @override
  String get editItem => 'ویرایش مورد';

  @override
  String get goalItemTitleLabel => 'مورد';

  @override
  String get goalItemPriceLabel => 'قیمت (اختیاری)';

  @override
  String get goalItemLinkLabel => 'فروشگاه یا لینک (اختیاری)';

  @override
  String get goalNoItems => 'هنوز موردی در چک‌لیست نیست';

  @override
  String get goalItemRequired => 'یک نام وارد کنید';

  @override
  String get sortAdded => 'ترتیب افزودن';

  @override
  String get sortPendingFirst => 'ابتدا خریداری‌نشده‌ها';

  @override
  String get sortCheapest => 'ارزان‌ترین';

  @override
  String get sortMostExpensive => 'گران‌ترین';

  @override
  String get goalLogExpense => 'افزودن به‌عنوان هزینه';

  @override
  String goalItemBought(String title) {
    return '«$title» به‌عنوان خریداری‌شده علامت خورد';
  }

  @override
  String get pinGoal => 'سنجاق به صفحه اصلی';

  @override
  String get unpinGoal => 'برداشتن سنجاق از صفحه اصلی';

  @override
  String get openLink => 'باز کردن لینک';

  @override
  String get paste => 'جای‌گذاری';

  @override
  String get netFlowTitle => 'جریان خالص';

  @override
  String get netFlowDesc => 'مجموع تجمعی درآمد منهای هزینه';

  @override
  String get netFlowNeedsMoreDays =>
      'برای دیدن روند، در بیش از یک روز تراکنش اضافه کنید';

  @override
  String get savingsRate => 'نرخ پس‌انداز';

  @override
  String get spendingVsPrevious => 'هزینه در مقایسه با دوره قبل';

  @override
  String get recurringTitle => 'تراکنش‌های تکرارشونده';

  @override
  String get recurringDesc =>
      'اجاره، حقوق، اشتراک‌ها — طبق برنامه برای شما ثبت می‌شوند';

  @override
  String recurringCount(int count) {
    return 'فعال: $count';
  }

  @override
  String get addRecurring => 'افزودن تکرارشونده';

  @override
  String get editRecurring => 'ویرایش تکرارشونده';

  @override
  String get recurringNameLabel => 'نام (مثلاً اجاره)';

  @override
  String get recurringNextDateLabel => 'تاریخ بعدی';

  @override
  String get recurringEndDateLabel => 'پایان';

  @override
  String get recurringNoEnd => 'هرگز';

  @override
  String get recurringAutoPostTitle => 'افزودن خودکار';

  @override
  String get recurringAutoPostOnDesc =>
      'با رسیدن تاریخ در تراکنش‌های شما ثبت می‌شود';

  @override
  String get recurringAutoPostOffDesc =>
      'به شما یادآوری می‌شود و می‌توانید آن را ثبت یا رد کنید';

  @override
  String get recurringSaved => 'تراکنش تکرارشونده ذخیره شد';

  @override
  String get deleteRecurringTitle => 'حذف این تراکنش تکرارشونده؟';

  @override
  String get deleteRecurringDesc =>
      'تراکنش‌هایی که قبلاً اضافه شده‌اند حفظ می‌شوند.';

  @override
  String get recurringEmptyTitle => 'هنوز مورد تکرارشونده‌ای نیست';

  @override
  String get recurringEmptyDesc =>
      'اجاره، حقوق یا اشتراک را یک بار اضافه کنید تا طبق برنامه ثبت شود.';

  @override
  String get recurringDueNow => 'سررسید اکنون';

  @override
  String get recurringAllRules => 'همه موارد تکرارشونده';

  @override
  String recurringWaitingCount(int count) {
    return 'موارد در انتظار: $count';
  }

  @override
  String get recurringRecordNow => 'ثبت';

  @override
  String get recurringRecorded => 'تراکنش ثبت شد';

  @override
  String recurringNextOn(String date) {
    return 'بعدی: $date';
  }

  @override
  String get recurringPaused => 'متوقف‌شده';

  @override
  String recurringDueTitle(String name) {
    return 'سررسید امروز: $name';
  }

  @override
  String recurringPostedCount(int count) {
    return 'تراکنش‌های تکرارشونده ثبت‌شده: $count';
  }

  @override
  String get periodDaily => 'روزانه';

  @override
  String get selectAccountPrompt => 'یک حساب انتخاب کنید';

  @override
  String get remindersSection => 'یادآورها و تکرارشونده‌ها';

  @override
  String get dailyReminderSettingTitle => 'یادآور روزانه';

  @override
  String dailyReminderSettingDesc(String time) {
    return 'هر روز ساعت $time';
  }

  @override
  String get dailyReminderOffDesc =>
      'یادآوری برای ثبت هزینه‌های روزانه دریافت کنید';

  @override
  String get dailyReminderTitle => 'هزینه‌های امروز را ثبت کنید';

  @override
  String get dailyReminderBody =>
      'لحظه‌ای وقت بگذارید و تراکنش‌های امروز را اضافه کنید.';

  @override
  String get remindersChannelName => 'یادآورها';

  @override
  String get notificationsDenied =>
      'اعلان‌ها برای Aspends خاموش هستند. برای دریافت یادآورها آن‌ها را در تنظیمات سیستم مجاز کنید.';

  @override
  String get subcategoryOfLabel => 'زیرمجموعه';

  @override
  String get subcategoryNone => 'هیچ‌کدام (سطح بالا)';

  @override
  String budgetIncludes(String names) {
    return 'شامل: $names';
  }

  @override
  String walletCurrencyTitle(String wallet) {
    return 'ارز برای $wallet';
  }

  @override
  String get walletCurrencyDesc =>
      'مبالغ در این کیف پول با این ارز وارد و نمایش داده می‌شوند.';

  @override
  String exchangeRateLabel(String code, String base) {
    return '۱ $code به $base';
  }

  @override
  String get exchangeRateHelp =>
      'برای محاسبه این کیف پول در جمع کل، بودجه‌ها و نمودارها استفاده می‌شود. هیچ داده‌ای از اینترنت گرفته نمی‌شود — هر زمان خواستید به‌روزرسانی کنید.';

  @override
  String get exchangeRateInvalid => 'نرخی بزرگ‌تر از صفر وارد کنید';

  @override
  String get walletCurrencySaved => 'ارز کیف پول به‌روزرسانی شد';

  @override
  String get appColorDefault => 'پیش‌فرض';

  @override
  String get adaptiveColorDesc =>
      'از رنگ‌های سیستم شما استفاده می‌کند. در اندروید ۱۲ و بالاتر از تصویر زمینه پیروی می‌کند.';

  @override
  String get netLabel => 'خالص';

  @override
  String get incomeVsSpendingTitle => 'درآمد در برابر هزینه';

  @override
  String get spendingByCategoryTitle => 'هزینه بر اساس دسته‌بندی';

  @override
  String get spendingByCategoryDesc =>
      'روی یک دسته‌بندی ضربه بزنید تا تاریخچه پایین فیلتر شود';

  @override
  String get weekdayTitle => 'چه زمانی خرج می‌کنید';

  @override
  String get weekdayDesc => 'مجموع هزینه‌ها بر اساس روز هفته';

  @override
  String showAll(int count) {
    return 'نمایش همه $count';
  }

  @override
  String get showLess => 'نمایش کمتر';

  @override
  String get vsPreviousPeriod => 'در مقایسه با دوره قبل';

  @override
  String get previousPeriod => 'دوره قبل';

  @override
  String get nextPeriod => 'دوره بعد';

  @override
  String get jumpToCurrent => 'رفتن به دوره فعلی';

  @override
  String get aboutRate => 'امتیاز';

  @override
  String get aboutShare => 'اشتراک‌گذاری';

  @override
  String get aboutSource => 'منبع';

  @override
  String get aboutSupport => 'پشتیبانی';

  @override
  String aboutShareText(String url) {
    return 'من هزینه‌هایم را با Aspends پیگیری می‌کنم — خصوصی، آفلاین و رایگان: $url';
  }

  @override
  String get aboutVersion => 'نسخه';

  @override
  String get aboutVersionCopied => 'نسخه کپی شد';

  @override
  String navTabSemantic(String label) {
    return 'زبانه $label';
  }

  @override
  String get pressBackAgainToExit => 'برای خروج دوباره دکمه بازگشت را بزنید';
}
