// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Arabic (`ar`).
class AppLocalizationsAr extends AppLocalizations {
  AppLocalizationsAr([String locale = 'ar']) : super(locale);

  @override
  String get appName => 'Aspends';

  @override
  String get appTagline => 'الإنفاق الذكي، مبسط.';

  @override
  String get totalBalance => 'الرصيد الإجمالي';

  @override
  String get income => 'دخل';

  @override
  String get expense => 'حساب';

  @override
  String get monthlyBudget => 'الميزانية الشهرية';

  @override
  String get transactions => 'المعاملات';

  @override
  String get recentTransactions => 'المعاملات الأخيرة';

  @override
  String get seeAll => 'رؤية الكل';

  @override
  String get settings => 'إعدادات';

  @override
  String get language => 'لغة';

  @override
  String get theme => 'سمة';

  @override
  String get darkMode => 'الوضع المظلم';

  @override
  String get lightMode => 'وضع الضوء';

  @override
  String get systemDefault => 'النظام الافتراضي';

  @override
  String get adaptiveColor => 'اللون التكيفي';

  @override
  String get customColor => 'لون مخصص';

  @override
  String get backup => 'النسخ الاحتياطي والاستعادة';

  @override
  String get export => 'تصدير البيانات';

  @override
  String get import => 'استيراد البيانات';

  @override
  String get privacyPolicy => 'سياسة الخصوصية';

  @override
  String get telegramSupport => 'دعم برقية';

  @override
  String get addTransaction => 'إضافة المعاملة';

  @override
  String get editTransaction => 'تحرير المعاملة';

  @override
  String get deleteTransaction => 'حذف المعاملة';

  @override
  String get amount => 'كمية';

  @override
  String get category => 'فئة';

  @override
  String get account => 'حساب';

  @override
  String get date => 'تاريخ';

  @override
  String get note => 'ملاحظة (اختياري)';

  @override
  String get save => 'يحفظ';

  @override
  String get cancel => 'يلغي';

  @override
  String get delete => 'يمسح';

  @override
  String get search => 'بحث المعاملات...';

  @override
  String get noTransactions => 'لم يتم العثور على أي معاملات';

  @override
  String get voiceInput => 'الإدخال الصوتي';

  @override
  String get speechUnavailable => 'التعرف على الكلام غير متوفر';

  @override
  String get microPermissionDenied => 'تم رفض إذن الميكروفون';

  @override
  String get microPermissionTitle => 'يتطلب الوصول إلى الميكروفون';

  @override
  String get microPermissionDesc =>
      'يحتاج Aspends إلى الوصول إلى الميكروفون للسماح لك بإدخال تفاصيل المعاملات عبر الأوامر الصوتية. تتم معالجة مدخلاتك الصوتية بالكامل دون اتصال بالإنترنت على جهازك ولا يتم رفعها أو مشاركتها أبدًا.';

  @override
  String get microPermissionGrant => 'تفعيل الصوت';

  @override
  String get appearance => 'مظهر';

  @override
  String get security => 'حماية';

  @override
  String get autoDetection => 'الكشف التلقائي عن المعاملات';

  @override
  String get backupExport => 'النسخ الاحتياطي والتصدير';

  @override
  String get dataManagement => 'إدارة البيانات';

  @override
  String get budgetingBalance => 'الميزانية والتوازن';

  @override
  String get customDropdowns => 'العناصر المنسدلة المخصصة';

  @override
  String get appInformation => 'معلومات التطبيق';

  @override
  String get developedBy => 'تم تطويره بواسطة ❤️ بواسطة Sthrnilshaa';

  @override
  String get chooseTheme => 'اختر الموضوع المفضل لديك';

  @override
  String get appLock => 'قفل التطبيق';

  @override
  String get appLockDesc => 'يتطلب مصادقة الجهاز لفتح التطبيق';

  @override
  String get upiId => 'معرف واجهة الدفعات الموحدة (UPI).';

  @override
  String get upiIdDesc => 'قم بتعيين معرف UPI الخاص بك لطلبات الأموال';

  @override
  String get upiName => 'اسم العرض';

  @override
  String get upiNameDesc => 'اختياري: الاسم الموضح في طلب UPI';

  @override
  String get personUpiIdHelp =>
      'UPI هي شبكة الدفع الفوري في الهند (الصيغة: name@bank). يظهر هذا الحقل فقط عندما تكون عملة التطبيق الروبية الهندية (₹).';

  @override
  String get analytics => 'التحليلات';

  @override
  String get people => 'الناس';

  @override
  String get charts => 'الرسوم البيانية';

  @override
  String get sortBy => 'فرز حسب';

  @override
  String get holdToRecord => 'اضغط لتسجيل المعاملة';

  @override
  String get couldNotFindAmount =>
      'تعذر العثور على المبلغ. جرّب: \"أنفق 500 دولار على الطعام\"';

  @override
  String savedAmount(String amount, String category) {
    return 'تم حفظ $amount لـ $category';
  }

  @override
  String logsDeleted(int count) {
    return 'تم حذف $count من السجلات';
  }

  @override
  String patternsIgnored(int count) {
    return 'تم تجاهل أنماط $count بشكل دائم';
  }

  @override
  String transactionsCount(int count) {
    return '$count معاملة';
  }

  @override
  String get recheckComplete => 'اكتملت عملية إعادة الفحص';

  @override
  String get aboutApp => 'حول اسبندس';

  @override
  String get developerDesigner => 'المطور والمصمم';

  @override
  String get leadDesigner => 'المصمم الرئيسي';

  @override
  String get developer => 'المطور';

  @override
  String get supportLegal => 'الدعم والشؤون القانونية';

  @override
  String get privacyPolicyDesc => 'اقرأ وثيقة سياسة الخصوصية الخاصة بنا';

  @override
  String get helpSupport => 'المساعدة والدعم';

  @override
  String get telegramSupportDesc => 'انضم إلى Telegram للحصول على الدعم';

  @override
  String get projectInfo => 'معلومات المشروع';

  @override
  String get openSource => 'مفتوح المصدر';

  @override
  String get openSourceDesc => 'مصدر مفتوح بفخر على جيثب';

  @override
  String get licenses => 'تراخيص المصادر المفتوحة';

  @override
  String get licensesDesc =>
      'عرض تراخيص الجهات الخارجية المستخدمة في هذا التطبيق';

  @override
  String get rateApp => 'معدل تصاعدي';

  @override
  String get rateAppDesc => 'ادعمنا بتقييم 5 نجوم';

  @override
  String get couldNotLaunchUrl => 'تعذر فتح الرابط';

  @override
  String errorWithDetails(String error) {
    return 'خطأ: $error';
  }

  @override
  String get madeWithLove => 'صُنع بـ ❤️ من أجل مالية أفضل';

  @override
  String get howAspendWorks => 'كيف يعمل أسبيند';

  @override
  String get howItWorksTitle1 => '1. الاعتراض الذكي';

  @override
  String get howItWorksDesc1 =>
      'تستمع خدمة الخلفية الآمنة والمُحسّنة للبطارية إلى الرسائل النصية القصيرة والإشعارات المصرفية الواردة.';

  @override
  String get howItWorksTitle2 => '2. التحليل المحلي للسحابة الصفرية';

  @override
  String get howItWorksDesc2 =>
      'تقوم الخوارزميات الذكية غير المتصلة بالإنترنت باستخراج المبالغ والفئات والتجار على الفور - بنسبة 100% على جهازك.';

  @override
  String get howItWorksTitle3 => '3. الاسترداد التلقائي دون اتصال بالإنترنت';

  @override
  String get howItWorksDesc3 =>
      'في كل مرة تقوم فيها بفتح Aspend أو استئنافه، يقوم تلقائيًا بمسح سجل المعاملات المفقودة أثناء غيابك.';

  @override
  String get howItWorksTitle4 => '4. قفل الخصوصية المطلق';

  @override
  String get howItWorksDesc4 =>
      'لا توجد خوادم ولا طلبات الويب. تتم حماية بياناتك المالية محليًا داخل وحدة تخزين الخلية المشفرة.';

  @override
  String get autoDetectionSetup => 'إعداد الكشف التلقائي';

  @override
  String get autoDetectionSetupDesc =>
      'لاكتشاف المعاملات تلقائيًا يحتاج Aspends إلى إذن الرسائل القصيرة. الوصول إلى الإشعارات اختياري ويلتقط أيضًا تنبيهات تطبيقات الدفع. تُقرأ كل البيانات على جهازك دون اتصال تمامًا — لا تُرفع رسائلك ولا تُشارك أبدًا.';

  @override
  String get notificationAccess => '2. الوصول إلى الإخطار (اختياري)';

  @override
  String get notificationAccessDesc =>
      'يسمح لنا بقراءة تنبيهات المعاملات من تطبيقات البنك والدفع.';

  @override
  String get smsPermission => '1. إذن الرسائل القصيرة';

  @override
  String get smsPermissionDesc =>
      'تمكن من قراءة الرسائل القصيرة الخاصة بالمعاملات من البنك الذي تتعامل معه.';

  @override
  String get finishSetup => 'إنهاء الإعداد';

  @override
  String get grant => 'منحة';

  @override
  String get appNameShort => 'Aspends';

  @override
  String get splashTagline => 'إدارة الأموال الذكية';

  @override
  String get budget => 'ميزانية';

  @override
  String overBudgetBy(String amount) {
    return '⚠️ تجاوزت الميزانية بمقدار $amount';
  }

  @override
  String get balanceDetailsTitle => 'تفاصيل الرصيد';

  @override
  String get editBalanceTitle => 'تحرير الرصيد';

  @override
  String get tapHoldToEditBalance => 'انقر مع الاستمرار لتعديل الرصيد';

  @override
  String get longPressBalanceCardHint =>
      'اضغط مطولاً على بطاقة الرصيد في الشاشة الرئيسية';

  @override
  String get newBalanceLabel => 'توازن جديد';

  @override
  String get viewAll => 'عرض الكل';

  @override
  String get searchHint => 'البحث في الفئات أو الملاحظات...';

  @override
  String get emptyWalletTitle => 'محفظتك هادئة';

  @override
  String get emptyWalletDesc =>
      'ابدأ بإضافة معاملة يدويًا أو قم بتمكين الاكتشاف التلقائي لتتبع إنفاقك دون عناء.';

  @override
  String get addPerson => 'إضافة شخص';

  @override
  String get addNewPerson => 'إضافة شخص جديد';

  @override
  String get editPerson => 'تحرير الشخص';

  @override
  String get addPhoto => 'إضافة صورة';

  @override
  String get personName => 'اسم الشخص';

  @override
  String get youGet => 'أنت تملك';

  @override
  String get youGive => 'أنت تقترض';

  @override
  String get youWillGet => 'سوف تمتلك';

  @override
  String get youWillGive => 'سوف تقترض';

  @override
  String get noPeopleYet => 'لم تتم إضافة أي أشخاص حتى الآن';

  @override
  String get searchPeople => 'بحث عن الناس...';

  @override
  String get enterNameHint => 'أدخل اسم الشخص الذي تريد متابعة المعاملات معه';

  @override
  String get updateDetailsHint => 'تحديث التفاصيل لهذا الشخص';

  @override
  String get expenses => 'نفقات';

  @override
  String get history => 'تاريخ';

  @override
  String get overview => 'ملخص';

  @override
  String get trends => 'الاتجاهات';

  @override
  String get categories => 'فئات';

  @override
  String get noDataFound => 'لم يتم العثور على سجلات البيانات';

  @override
  String get appColor => 'لون التطبيق';

  @override
  String get selectColor => 'حدد لون التطبيق المخصص';

  @override
  String get welcomeTitle => 'مرحبًا بك في Aspends Tracker';

  @override
  String get welcomeSubtitle => 'رفيقك المالي الشخصي';

  @override
  String get welcomeDesc =>
      'تتبع دخلك ونفقاتك وإدارة أموالك بكل سهولة. البقاء على رأس أهدافك المالية.';

  @override
  String get smartTrackingTitle => 'تتبع المعاملات الذكية';

  @override
  String get smartTrackingSubtitle => 'تنظيم اموالك';

  @override
  String get smartTrackingDesc =>
      'قم بتصنيف المعاملات وإضافة الملاحظات والحصول على رؤى تفصيلية حول أنماط الإنفاق الخاصة بك.';

  @override
  String get peopleTrackingTitle => 'تتبع من شخص لآخر';

  @override
  String get peopleTrackingSubtitle => 'إدارة النفقات المشتركة';

  @override
  String get peopleTrackingDesc =>
      'تتبع الأموال المستحقة عليك أو المستحقة على الآخرين. مثالية لزملاء السكن والأصدقاء والعائلة.';

  @override
  String get analyticsTitle => 'تحليلات جميلة';

  @override
  String get analyticsSubtitle => 'تصور البيانات الخاصة بك';

  @override
  String get analyticsDesc =>
      'تساعدك المخططات والرسوم البيانية على فهم عادات الإنفاق والاتجاهات المالية لديك.';

  @override
  String get offlineTitle => 'غير متصل بالكامل';

  @override
  String get offlineSubtitle => 'تظل بياناتك خاصة';

  @override
  String get offlineDesc =>
      'يتم تخزين جميع بياناتك المالية محليًا على جهازك. لا حاجة للإنترنت، خصوصية كاملة.';

  @override
  String get autoDetectTitle => 'الكشف التلقائي عن المعاملات';

  @override
  String get autoDetectSubtitle => 'ذكية وآلية';

  @override
  String get autoDetectDesc =>
      'كشف المعاملات تلقائيا من الإخطارات المصرفية. لا مزيد من الإدخال اليدوي - سيتم تسجيل معاملاتك على الفور!';

  @override
  String get readyTitle => 'هل أنت مستعد للبدء؟';

  @override
  String get readySubtitle => 'لنبدأ رحلتك';

  @override
  String get readyDesc =>
      'أنت جاهز تمامًا! ابدأ بتتبع أموالك وتحكم في أموالك اليوم.';

  @override
  String get introFeaturesLabel => 'ما يمكنك فعله';

  @override
  String get introCurrencyTitle => 'اختر عملتك';

  @override
  String get introCurrencySubtitle => 'كل مبلغ بعملتك';

  @override
  String get introCurrencyDesc =>
      'اختر العملة التي تستخدمها يوميًا. سنعرض كل مبلغ بها — ويمكنك تغييرها في أي وقت من الإعدادات.';

  @override
  String get introCurrencyDetectedLabel => 'تم اكتشافها من جهازك';

  @override
  String get introTrustOffline => '100% على الجهاز';

  @override
  String get introTrustPrivate => 'لا يُرفع أي شيء أبدًا';

  @override
  String get introTrustControl => 'يمكن إيقافه في أي وقت';

  @override
  String get introAutoDetectOffLabel => 'الكشف التلقائي متوقف';

  @override
  String get settingUpApp => 'جارٍ إعداد تطبيقك...';

  @override
  String get skip => 'يتخطى';

  @override
  String get next => 'التالي';

  @override
  String get getStarted => 'ابدأ';

  @override
  String get requestMoney => 'طلب المال';

  @override
  String get requestMoneyTooltip => 'طلب أموال عبر UPI';

  @override
  String get generateQr => 'إنشاء QR للدفع';

  @override
  String get sortByNameAZ => 'الاسم (أ-ي)';

  @override
  String get sortByNameZA => 'الاسم (ي-أ)';

  @override
  String get sortByBalanceHighest => 'الرصيد (الأعلى)';

  @override
  String get sortByBalanceLowest => 'الرصيد (الأدنى)';

  @override
  String get upiIdNotSet =>
      'لم يتم تعيين معرف UPI لهذا الشخص. الرجاء إضافتها من التحرير.';

  @override
  String get couldNotFindUpiApp => 'تعذر العثور على تطبيق دفع UPI';

  @override
  String get noTransactionsYet => 'لا توجد معاملات حتى الآن';

  @override
  String get addFirstTransaction => 'أضف معاملتك الأولى مع الشخص';

  @override
  String get settleBalance => 'تسوية الرصيد';

  @override
  String settleBalanceDesc(String amount) {
    return 'سيؤدي هذا إلى إضافة معاملة بقيمة $amount ليصل الرصيد إلى الصفر. يكمل؟';
  }

  @override
  String get settle => 'يستقر';

  @override
  String get deletePerson => 'حذف الشخص';

  @override
  String deletePersonDesc(String name) {
    return 'هل أنت متأكد من رغبتك في حذف $name؟ لا يمكن التراجع عن هذا الإجراء.';
  }

  @override
  String get deleteTransactionDesc => 'هل أنت متأكد أنك تريد حذف هذه المعاملة؟';

  @override
  String get update => 'تحديث';

  @override
  String get sortTransactionsBy => 'فرز المعاملات حسب';

  @override
  String get sortByDateRecent => 'التاريخ (الأخير)';

  @override
  String get sortByDateOldest => 'التاريخ (الأقدم)';

  @override
  String get sortByAmountHighest => 'المبلغ (الأعلى)';

  @override
  String get sortByAmountLowest => 'المبلغ (الأدنى)';

  @override
  String get rangeAll => 'الجميع';

  @override
  String get rangeDay => 'يوم';

  @override
  String get rangeWeek => 'أسبوع';

  @override
  String get rangeMonth => 'شهر';

  @override
  String get rangeYear => 'سنة';

  @override
  String get topCategory => 'الفئة الأعلى';

  @override
  String get noSpending => 'لا الإنفاق';

  @override
  String get avgDailySpend => 'متوسط الإنفاق اليومي';

  @override
  String get perDay => 'في اليوم الواحد';

  @override
  String get monitoredApps => 'التطبيقات المراقبة';

  @override
  String get searchAppsHint => 'البحث في تطبيقات الدفع أو الخدمات المصرفية...';

  @override
  String get noEligibleApps => 'لم يتم العثور على تطبيقات مؤهلة';

  @override
  String get noAppsMatchSearch => 'لا توجد تطبيقات تطابق بحثك';

  @override
  String get unknownApp => 'تطبيق غير معروف';

  @override
  String errorLoadingApps(String error) {
    return 'حدث خطأ أثناء تحميل التطبيقات: $error';
  }

  @override
  String selectedCount(int count) {
    return '$count تم التحديد';
  }

  @override
  String get ignorePatternsTooltip => 'تجاهل الأنماط';

  @override
  String get deleteSelectedTooltip => 'حذف المحدد';

  @override
  String get clearHistoryTitle => 'مسح التاريخ؟';

  @override
  String get clearHistoryDesc => 'سيؤدي هذا إلى حذف كافة سجلات الكشف المحفوظة.';

  @override
  String get clear => 'واضح';

  @override
  String get transactionDetected => 'تم الكشف عن المعاملة';

  @override
  String get notificationLogged => 'تم تسجيل الإخطار';

  @override
  String get patternNotMatched => 'النمط غير متطابق';

  @override
  String get notificationDataTitle => 'بيانات الإخطار';

  @override
  String get copiedToClipboard => 'تم نسخ الرسالة إلى الحافظة';

  @override
  String get copy => 'ينسخ';

  @override
  String get smsMessage => 'رسالة نصية قصيرة';

  @override
  String get received => 'تلقى';

  @override
  String get paid => 'مدفوع';

  @override
  String get listeningHint => 'جاري الاستماع...';

  @override
  String get keepSpeaking => 'استمر في الحديث...';

  @override
  String get done => 'منتهي';

  @override
  String get fullBackupTitle => 'نسخة احتياطية كاملة';

  @override
  String get fullBackupDesc => 'احفظ كل البيانات وصور الإيصالات في ملف واحد';

  @override
  String get restoreBackupTitle => 'استعادة نسخة احتياطية';

  @override
  String get restoreBackupDesc => 'استعد بياناتك من ملف نسخة احتياطية';

  @override
  String get backupCompleted => 'اكتمل النسخ الاحتياطي!';

  @override
  String backupFailed(String error) {
    return 'فشل النسخ الاحتياطي: $error';
  }

  @override
  String get restoreCompleted => 'تمت استعادة البيانات بنجاح!';

  @override
  String get restoreFailedCancelled => 'فشلت عملية الاستعادة أو تم إلغاؤها';

  @override
  String restoreFailed(String error) {
    return 'فشلت الاستعادة: $error';
  }

  @override
  String get pdfExported => 'تم تصدير ملف PDF بنجاح!';

  @override
  String pdfExportFailed(String error) {
    return 'فشل تصدير ملف PDF: $error';
  }

  @override
  String get peopleExported => 'تم تصدير بيانات الأشخاص!';

  @override
  String peopleExportFailed(String error) {
    return 'فشل تصدير بيانات الأشخاص: $error';
  }

  @override
  String get allDataDeleted => 'تم حذف كافة البيانات بنجاح!';

  @override
  String get introReset => 'تمت إعادة ضبط المقدمة بنجاح!';

  @override
  String get selectRestoreMode => 'حدد وضع الاستعادة';

  @override
  String get restoreModeDesc =>
      'اختر كيفية التعامل مع سجلات المعاملات الموجودة أثناء استعادة البيانات.';

  @override
  String get mergeSkipDuplicates => 'دمج وتخطي التكرارات';

  @override
  String get mergeSkipDesc =>
      'تجنب الإدخالات المكررة مع الاحتفاظ بجميع العناصر الجديدة الفريدة.';

  @override
  String get overwriteConflicts => 'الكتابة فوق وتحديث الصراعات';

  @override
  String get overwriteConflictsDesc =>
      'استبدل سجلات المعاملات الحالية بإصدارات احتياطية في حالة حدوث تعارضات.';

  @override
  String get exportCsvTitle => 'معاملات التصدير (CSV)';

  @override
  String get exportCsvDesc => 'تصدير المعاملات الخاصة بك إلى CSV';

  @override
  String get exportCsvSuccess => 'اكتمل التصدير بنجاح!';

  @override
  String exportCsvFailed(String error) {
    return 'فشل التصدير: $error';
  }

  @override
  String get exportPeopleTitle => 'تصدير بيانات الأشخاص';

  @override
  String get exportPeopleDesc => 'النسخ الاحتياطي للمعاملات الناس';

  @override
  String get exportPdfTitle => 'تصدير بصيغة PDF';

  @override
  String get exportPdfDesc => 'إنشاء تقارير PDF';

  @override
  String get biometricNotSupported =>
      'المصادقة البيومترية غير مدعومة على هذا الجهاز';

  @override
  String get noBiometricMethods => 'لا توجد طرق مصادقة بيومترية متاحة';

  @override
  String get authenticateReason => 'تحقق من هويتك لتفعيل قفل التطبيق';

  @override
  String get authFailedAppLockNotEnabled =>
      'فشلت المصادقة. لم يتم تفعيل قفل التطبيق.';

  @override
  String get appLockEnabledSuccess => 'تم تفعيل قفل التطبيق بنجاح';

  @override
  String get appLockDisabledSuccess => 'تم إلغاء تفعيل قفل التطبيق بنجاح';

  @override
  String get failedToEnableAppLock => 'فشل تفعيل قفل التطبيق';

  @override
  String get failedToDisableAppLock => 'فشل إلغاء تفعيل قفل التطبيق';

  @override
  String get pickAppColor => 'اختر لون التطبيق';

  @override
  String get reset => 'إعادة تعيين';

  @override
  String get selectAction => 'اختيار';

  @override
  String get appColorResetDefault =>
      'تمت إعادة تعيين لون التطبيق إلى الافتراضي!';

  @override
  String get deviceNotSupportBiometricsOrAuth =>
      'لا يدعم الجهاز البصمة الحيوية أو مصادقة الجهاز.';

  @override
  String get appLockEnabledDot => 'تم تفعيل قفل التطبيق.';

  @override
  String get appLockDisabledDot => 'تم إلغاء تفعيل قفل التطبيق.';

  @override
  String get cautionToUse => 'احذر عند الاستخدام';

  @override
  String get autoDetectCautionDesc =>
      'هذه الميزة ليست دقيقة بنسبة 100% ولكنها قد تعمل. تتم معالجة جميع بيانات الرسائل النصية والإشعارات محليًا بالكامل على جهازك لضمان خصوصية تامة.';

  @override
  String get autoDetectSettingSubtitle =>
      'اكتشاف المعاملات تلقائيًا من الإشعارات';

  @override
  String get permissionsRequiredNoAccess =>
      'الأذونات مطلوبة: لم يتم منح إذن الوصول إلى الإشعارات أو الرسائل النصية. لا يمكن تفعيل الاكتشاف التلقائي.';

  @override
  String get noteNotificationAccessMissing =>
      'ملاحظة: إذن الوصول إلى الإشعارات مفقود. سيعمل اكتشاف الرسائل النصية فقط.';

  @override
  String get noteSmsPermissionMissing =>
      'ملاحظة: إذن الرسائل النصية مفقود. سيعمل اكتشاف الإشعارات فقط.';

  @override
  String get autoDetectionEnabledExclaim => 'تم تفعيل الاكتشاف التلقائي!';

  @override
  String get autoDetectionDisabledExclaim =>
      'تم إلغاء تفعيل الاكتشاف التلقائي!';

  @override
  String get processRecentDataTitle => 'معالجة البيانات الأخيرة';

  @override
  String get processRecentDataSubtitle =>
      'فحص الإشعارات الأخيرة بحثًا عن معاملات';

  @override
  String get recentDataProcessed => 'تمت معالجة البيانات الأخيرة بنجاح!';

  @override
  String get errorProcessingData => 'خطأ في معالجة البيانات';

  @override
  String get testDetectionLogicTitle => 'اختبار منطق الاكتشاف';

  @override
  String get testDetectionLogicSubtitle => 'محاكاة إشعار للتحقق من دقة التحليل';

  @override
  String get showDetectionHistoryTitle => 'عرض سجل الاكتشاف';

  @override
  String get showDetectionHistorySubtitle =>
      'عرض سجلات تفصيلية للمعاملات المكتشفة';

  @override
  String get autoDeleteUndetectedTitle => 'الحذف التلقائي للسجل غير المكتشف';

  @override
  String get autoDeleteUndetectedSubtitle =>
      'حذف العناصر غير المكتشفة بعد 12 ساعة';

  @override
  String get detectionKeywordsTitle => 'الكلمات المفتاحية للكشف';

  @override
  String get detectionKeywordsSubtitle => 'الكلمات التي تُفعّل الكشف التلقائي';

  @override
  String get detectionKeywordsSheetDesc =>
      'تتم مطابقة هذه الكلمات أو العبارات القصيرة مع رسائل البنك الواردة للكشف تلقائيًا عن معاملات الدخل (أخضر) والمصروفات (أحمر). اضغط على أي كلمة لتعديلها أو حذفها.';

  @override
  String get keywordsInYourLanguage => 'بلغتك';

  @override
  String get keywordsEnglishSection => 'الإنجليزية';

  @override
  String get keywordsOtherSection => 'أخرى';

  @override
  String get noKeywordsYet => 'لا توجد كلمات مفتاحية بعد';

  @override
  String get addKeywordTitle => 'إضافة كلمة مفتاحية';

  @override
  String get keywordHint =>
      'مثال: تم الإيداع، أو عبارة قصيرة مثل \"تم استلام المبلغ\"';

  @override
  String get editKeywordTitle => 'تعديل الكلمة المفتاحية';

  @override
  String get removeKeyword => 'إزالة الكلمة المفتاحية';

  @override
  String get testParserDiagnosticTitle => 'تشخيص اختبار المحلل';

  @override
  String get testParserDiagnosticDesc =>
      'أدخل نص إشعار كعينة لترى كيف يتعامل المحلل معه.';

  @override
  String get pasteNotificationHint => 'الصق نص الإشعار هنا...';

  @override
  String get statusBalanceSync => 'مزامنة الرصيد';

  @override
  String get statusNoActionDetected => 'لم يتم اكتشاف أي إجراء';

  @override
  String get transactionType => 'النوع';

  @override
  String get resultLabelMerchant => 'التاجر';

  @override
  String get resultLabelBank => 'البنك';

  @override
  String get balanceLabel => 'الرصيد';

  @override
  String get resultLabelConfidence => 'مستوى الثقة';

  @override
  String get unknown => 'غير معروف';

  @override
  String get general => 'عام';

  @override
  String get notAvailable => 'غير متاح';

  @override
  String get close => 'إغلاق';

  @override
  String get parseText => 'تحليل النص';

  @override
  String get deleteAllDataTitle => 'حذف جميع البيانات';

  @override
  String get deleteAllDataWarningSubtitle =>
      '⚠️ لا يمكن التراجع عن هذا الإجراء';

  @override
  String get resetIntroTitle => 'إعادة تعيين المقدمة';

  @override
  String get resetIntroSubtitle => 'إظهار شاشات المقدمة مرة أخرى';

  @override
  String get incomeCategories => 'فئات الدخل';

  @override
  String get incomeCategoriesDesc => 'إدارة فئات الدخل';

  @override
  String get expenseCategories => 'فئات المصروفات';

  @override
  String get expenseCategoriesDesc => 'إدارة فئات المصروفات';

  @override
  String get accountsTitle => 'الحسابات';

  @override
  String get accountsDesc => 'إدارة حساباتك';

  @override
  String get enterNamePlaceholder => 'أدخل الاسم...';

  @override
  String get aboutAppSubtitle => 'المطور، الخصوصية، الدعم والمزيد';

  @override
  String get setMonthlySpendingLimit => 'حدد حدًا أقصى للإنفاق الشهري';

  @override
  String get joinPreviousMonthBalanceTitle => 'ضم رصيد الشهر السابق';

  @override
  String get joinPreviousMonthBalanceDesc =>
      'تضمين رصيد الشهر السابق في الإجمالي الحالي';

  @override
  String get setMonthlyBudgetTitle => 'تحديد الميزانية الشهرية';

  @override
  String get budgetAmountLabel => 'مبلغ الميزانية';

  @override
  String get budgetUpdated => 'تم تحديث الميزانية!';

  @override
  String get confirmDeleteTitle => 'تأكيد الحذف';

  @override
  String get confirmDeleteAllDesc =>
      'هل أنت متأكد أنك تريد حذف جميع المعاملات وإعادة تعيين رصيدك؟ لا يمكن التراجع عن هذا الإجراء.';

  @override
  String get deleteAllButton => 'حذف الكل';

  @override
  String get failedDeleteAllData =>
      'فشل حذف جميع البيانات. يرجى المحاولة مرة أخرى.';

  @override
  String get resetIntroConfirmDesc =>
      'سيؤدي هذا إلى إظهار شاشات المقدمة مرة أخرى في المرة القادمة التي تفتح فيها التطبيق. ستظل بياناتك دون تغيير.';

  @override
  String editFieldTitle(String field) {
    return 'تعديل $field';
  }

  @override
  String enterFieldHint(String field) {
    return 'أدخل $field';
  }

  @override
  String statusLabel(String status) {
    return 'الحالة: $status';
  }

  @override
  String manageItemsTitle(String type) {
    return 'إدارة $type';
  }

  @override
  String noItemsFound(String type) {
    return 'لم يتم العثور على $type.';
  }

  @override
  String addItemButton(String type) {
    return 'إضافة $type';
  }

  @override
  String editItemTitle(String type) {
    return 'تعديل $type';
  }

  @override
  String itemNameLabel(String type) {
    return 'اسم $type';
  }

  @override
  String get chooseIconLabel => 'اختر أيقونة';

  @override
  String monthlyLimitSubtitle(String budget) {
    return 'الحد الشهري: $budget';
  }

  @override
  String failedResetIntro(String error) {
    return 'فشلت إعادة تعيين المقدمة. يرجى المحاولة مرة أخرى.\\n$error';
  }

  @override
  String get failedUpdateAutoDetection => 'فشل تحديث الاكتشاف التلقائي';

  @override
  String get actionCannotBeUndone => 'لا يمكن التراجع عن هذا الإجراء.';

  @override
  String deleteTransactionsCountTitle(int count) {
    return 'حذف $count معاملة؟';
  }

  @override
  String deletedTransactionsCount(int count) {
    return 'تم حذف $count معاملة';
  }

  @override
  String get transactionHistoryTitle => 'سجل المعاملات';

  @override
  String get upiIdMissingTitle => 'معرف UPI مفقود';

  @override
  String get upiIdMissingDesc =>
      'يرجى تعيين معرف UPI الخاص بك في الإعدادات لطلب الأموال عبر رمز الاستجابة السريعة.';

  @override
  String get openSettings => 'فتح الإعدادات';

  @override
  String get recipientFallback => 'المستلم';

  @override
  String get paymentLinkCopied => 'تم نسخ رابط الدفع!';

  @override
  String get linkButton => 'الرابط';

  @override
  String get shareQr => 'مشاركة رمز الاستجابة السريعة';

  @override
  String get upiPaymentLinkSubject => 'رابط دفع UPI';

  @override
  String requestingFrom(String name) {
    return 'طلب من $name';
  }

  @override
  String upiIdColonValue(String id) {
    return 'معرف UPI: $id';
  }

  @override
  String failedShareQr(String error) {
    return 'فشلت مشاركة صورة رمز الاستجابة السريعة: $error';
  }

  @override
  String payViaUpiQrFor(String name) {
    return 'الدفع عبر رمز UPI QR لـ $name';
  }

  @override
  String get pleaseSelectPerson => 'يرجى اختيار شخص';

  @override
  String get amountInInr => 'المبلغ بالروبية الهندية (INR)';

  @override
  String get currency => 'العملة';

  @override
  String get selectCurrency => 'اختر العملة';

  @override
  String get searchCurrency => 'ابحث عن عملة';

  @override
  String get autoDetectCurrency => 'الكشف التلقائي عن العملة';

  @override
  String get autoDetectCurrencyDesc => 'المطابقة التلقائية مع منطقة جهازك';

  @override
  String get popularCurrencies => 'شائعة';

  @override
  String get allCurrencies => 'جميع العملات';

  @override
  String get noCurrencyFound => 'لم يتم العثور على عملة';

  @override
  String get requiredField => 'مطلوب';

  @override
  String get quickCategories => 'فئات سريعة';

  @override
  String get saveToPerson => 'الحفظ لدى شخص';

  @override
  String get noPeopleCreateHint =>
      'لم تتم إضافة أي أشخاص بعد. أنشئ أشخاصًا ضمن قسم الأشخاص.';

  @override
  String get selectPersonLabel => 'اختر شخصًا';

  @override
  String get selectCategoryTitle => 'اختر الفئة';

  @override
  String get updateTransactionButton => 'تحديث المعاملة';

  @override
  String get saveTransactionButton => 'حفظ المعاملة';

  @override
  String linkedToRecord(String name) {
    return 'تم الربط بسجل $name';
  }

  @override
  String selectItemTitle(String type) {
    return 'اختر $type';
  }

  @override
  String get personSingular => 'شخص';

  @override
  String get error => 'خطأ';

  @override
  String get retry => 'إعادة المحاولة';

  @override
  String get setupFailedRetry => 'فشل إكمال الإعداد. يرجى المحاولة مرة أخرى.';

  @override
  String get backButton => 'رجوع';

  @override
  String get voiceInputExampleHint => 'قل شيئًا مثل \"أنفقت 500 على العشاء\"';

  @override
  String get autoDetectionEnabledSuccess => 'تم تفعيل الاكتشاف التلقائي بنجاح!';

  @override
  String openingRequestQrFor(String name) {
    return 'فتح رمز طلب الأموال لـ $name';
  }

  @override
  String get add => 'إضافة';

  @override
  String get uncategorized => 'غير مصنف';

  @override
  String get timeLabel => 'الوقت';

  @override
  String get statusColumnLabel => 'الحالة';

  @override
  String get completedLabel => 'مكتمل';

  @override
  String get notes => 'ملاحظات';

  @override
  String get serviceLabel => 'الخدمة';

  @override
  String get refIdLabel => 'معرف المرجع';

  @override
  String get detectedViaLabel => 'تم الاكتشاف عبر';

  @override
  String get attachmentsLabel => 'المرفقات';

  @override
  String get originalLogLabel => 'السجل الأصلي';

  @override
  String get noNoteProvided => 'لم يتم تقديم أي ملاحظة';

  @override
  String get tapToUnlock => 'اضغط لفتح القفل';

  @override
  String get addPeopleEmptyDesc => 'أضف أشخاصًا لتتبع المعاملات معهم';

  @override
  String get noPeopleMatchSearch => 'لا يوجد أشخاص يطابقون بحثك';

  @override
  String get okay => 'حسنًا';

  @override
  String get confirm => 'تأكيد';

  @override
  String get ok => 'موافق';

  @override
  String get unexpectedErrorOccurred => 'حدث خطأ غير متوقع';

  @override
  String get autoDetectionActive => 'الاكتشاف التلقائي نشط';

  @override
  String get unknownSource => 'مصدر غير معروف';

  @override
  String get noMessageContentAvailable => 'لا يوجد محتوى رسالة متاح';

  @override
  String get addManually => 'إضافة يدويًا';

  @override
  String get detectedAsIncome => 'تم اكتشافه كدخل';

  @override
  String get detectedAsExpense => 'تم اكتشافه كمصروف';

  @override
  String sourceColonValue(String source) {
    return 'المصدر: $source';
  }

  @override
  String get sourceNotification => 'إشعار';

  @override
  String get sourceSms => 'رسالة نصية';

  @override
  String get sourceRecheckHistory => 'إعادة فحص السجل';

  @override
  String get sourceManualAddHistory => 'إضافة يدوية (من السجل)';

  @override
  String get recentLabel => 'الأحدث';

  @override
  String get oldestLabel => 'الأقدم';

  @override
  String get highestLabel => 'الأعلى';

  @override
  String get lowestLabel => 'الأدنى';

  @override
  String get glassBlurEffectsTitle => 'تأثيرات الضبابية الزجاجية';

  @override
  String get glassBlurEffectsSubtitle =>
      'تأثير ضبابي ناعم على اللوحات الزجاجية ومربعات الحوار — يستهلك المزيد من قدرة المعالجة، لذا أوقفه على الأجهزة القديمة لأداء أكثر سلاسة.';

  @override
  String get tourBalanceCardTitle => 'رصيدك';

  @override
  String get tourBalanceCardDesc =>
      'اضغط لعرض تفاصيل الدخل والمصروفات. اضغط مطولاً لتعديل رصيدك الافتتاحي.';

  @override
  String get tourAddIncomeTitle => 'إضافة دخل';

  @override
  String get tourAddIncomeDesc => 'سجّل الأموال التي استلمتها.';

  @override
  String get tourMicTitle => 'التسجيل بالصوت';

  @override
  String get tourMicDesc =>
      'اضغط باستمرار وقل المبلغ والغرض ثم ارفع إصبعك — يُحفظ تلقائياً.';

  @override
  String get tourAddExpenseTitle => 'إضافة مصروف';

  @override
  String get tourAddExpenseDesc => 'سجّل الأموال التي أنفقتها.';

  @override
  String get tourAddPersonTitle => 'إضافة شخص';

  @override
  String get tourAddPersonDesc => 'تابع ما يدين به كل منكما للآخر.';

  @override
  String get tourPersonCardTitle => 'افتح دفتر حسابه';

  @override
  String get tourPersonCardDesc =>
      'اضغط على البطاقة لعرض السجل الكامل مع هذا الشخص وتسوية الحساب.';

  @override
  String get tourPayNowTitle => 'تسوية الحساب';

  @override
  String get tourPayNowDesc => 'ادفع ما عليك له مباشرةً عبر UPI.';

  @override
  String get tourEditPersonTitle => 'تعديل الشخص';

  @override
  String get tourEditPersonDesc => 'غيّر اسمه أو صورته.';

  @override
  String get tourDeletePersonTitle => 'انتبه — الضغط المطوّل يحذف';

  @override
  String get tourDeletePersonDesc =>
      'الضغط مطولاً على هذا العنوان يحذف الشخص وسجله نهائياً. سيُطلب منك التأكيد أولاً.';

  @override
  String get tourDeleteTxTitle => 'اضغط مطولاً للحذف';

  @override
  String get tourDeleteTxDesc =>
      'اضغط على المعاملة لتعديلها، أو اضغط مطولاً لحذفها.';

  @override
  String get replayTipsTitle => 'إظهار النصائح مرة أخرى';

  @override
  String get replayTipsSubtitle => 'أعد تشغيل الجولات الإرشادية في كل شاشة.';

  @override
  String get replayTipsDone =>
      'ستظهر النصائح مجدداً عند فتح تلك الشاشات في المرة القادمة.';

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
  String get importSmsTitle => 'الاستيراد من الرسائل القصيرة';

  @override
  String get importSmsSubtitle =>
      'ابحث عن المعاملات السابقة في صندوق الرسائل القصيرة';

  @override
  String get importRangeAllTitle => 'كل الرسائل';

  @override
  String get importRangeAllDesc => 'فحص صندوق الرسائل القصيرة بالكامل';

  @override
  String get importRangeDateTitle => 'من تاريخ محدد';

  @override
  String get importRangeDateDesc => 'الفحص من تاريخ محدد حتى اليوم';

  @override
  String get importPickDateHelp => 'استيراد الرسائل من';

  @override
  String get importScanning => 'جارٍ فحص رسائلك…';

  @override
  String get importNothingFound => 'لم يتم العثور على معاملات جديدة';

  @override
  String get importNothingFoundDesc =>
      'لا توجد رسالة في هذه الفترة تطابق الكشف التلقائي، أو أنها موجودة بالفعل في سجلك.';

  @override
  String get importPermissionTitle => 'مطلوب إذن الوصول إلى الرسائل القصيرة';

  @override
  String get importPermissionDesc =>
      'اسمح بالوصول إلى الرسائل القصيرة ليتمكن Aspends من العثور على رسائل البنك والدفع.';

  @override
  String importFoundCount(int count) {
    return 'تم العثور على $count';
  }

  @override
  String get importSelectAll => 'تحديد الكل';

  @override
  String get importDeselectAll => 'إلغاء تحديد الكل';

  @override
  String importConfirmButton(int count) {
    return 'استيراد المحدد ($count)';
  }

  @override
  String importDone(int count) {
    return 'اكتمل الاستيراد: تمت إضافة $count';
  }

  @override
  String get tourWalletsTitle => 'حساباتك';

  @override
  String get tourWalletsDesc =>
      'اسحب لعرض رصيد كل حساب؛ وتتم تصفية القائمة أدناه وفقاً له. اضغط مطولاً على البطاقة لإعادة التسمية أو الحذف. البطاقة الأخيرة تضيف حساباً.';

  @override
  String get tourDetectionTitle => 'الكشف التلقائي';

  @override
  String get tourDetectionDesc =>
      'تُسجَّل رسائل البنك القصيرة وإشعارات الدفع تلقائياً. اضغط لمراجعة ما تم اكتشافه.';

  @override
  String get tourSearchTitle => 'البحث والتصفية';

  @override
  String get tourSearchDesc =>
      'ابحث في معاملاتك، أو اضغط زر التصفية للترتيب والتصفية حسب الفئة أو الحساب.';

  @override
  String get tourHomeTxTitle => 'تفاصيل المعاملة';

  @override
  String get tourHomeTxDesc =>
      'اضغط على المعاملة لعرض تفاصيلها، ثم عدّلها أو احذفها.';

  @override
  String get tourPeopleSearchTitle => 'البحث والترتيب';

  @override
  String get tourPeopleSearchDesc =>
      'ابحث عن شخص بالاسم، أو اضغط زر التصفية للترتيب حسب الاسم أو الرصيد.';

  @override
  String get tourPersonSummaryTitle => 'من يدين لمن';

  @override
  String get tourPersonSummaryDesc =>
      'يوضّح هل يدين لك هذا الشخص أم تدين له، والإجمالي الحالي.';

  @override
  String get tourRequestMoneyTitle => 'طلب المال';

  @override
  String get tourRequestMoneyDesc =>
      'اعرض رمز QR الخاص بـ UPI ليتمكن من الدفع لك فوراً.';

  @override
  String get tourPersonSortTitle => 'ترتيب السجل';

  @override
  String get tourPersonSortDesc =>
      'رتّب المعاملات حسب الأحدث أو الأقدم أو الأعلى أو الأدنى مبلغاً.';

  @override
  String get tourPersonActionsTitle => 'إضافة وتسوية';

  @override
  String get tourPersonActionsDesc =>
      'اضغط + حين يدين لك بالمزيد، أو − حين تدين له بالمزيد. «تسوية الرصيد» تجعل الإجمالي صفراً.';

  @override
  String get tourChartsRangeTitle => 'اختر الفترة';

  @override
  String get tourChartsRangeDesc =>
      'بدّل بين الكل واليوم والأسبوع والشهر والسنة — وكل ما تحتها يتغيّر تبعاً لذلك.';

  @override
  String get tourChartsStatsTitle => 'الدخل والمصروفات';

  @override
  String get tourChartsStatsDesc =>
      'اضغط على أي بطاقة لعرض المعاملات التي شكّلت الإجمالي.';

  @override
  String get tourChartsTabsTitle => 'استكشف الرسوم';

  @override
  String get tourChartsTabsDesc =>
      'المس عمودًا لرؤية أرقامه، واضغط على فئة في الأسفل لتصفية السجل.';

  @override
  String get tourSettingsSearchTitle => 'البحث في الإعدادات';

  @override
  String get tourSettingsSearchDesc => 'اكتب للانتقال مباشرةً إلى أي إعداد.';

  @override
  String get tourSettingsDetectionTitle => 'الكشف التلقائي';

  @override
  String get tourSettingsDetectionDesc =>
      'فعّل الكشف التلقائي من رسائل البنك القصيرة والإشعارات. تبقى جميع البيانات على هاتفك.';

  @override
  String get tourSettingsBackupTitle => 'انسخ بياناتك احتياطياً';

  @override
  String get tourSettingsBackupDesc =>
      'لا يوجد حساب أو خادم، لذا أنشئ هنا نسخة احتياطية كاملة لحماية بياناتك.';

  @override
  String get tourSettingsReplayTitle => 'أعد عرض هذه النصائح';

  @override
  String get tourSettingsReplayDesc =>
      'اضغط هنا في أي وقت لمشاهدة جميع الجولات مرة أخرى.';

  @override
  String get budgets => 'الميزانيات';

  @override
  String get categoryBudgets => 'ميزانيات الفئات';

  @override
  String get categoryBudgetsDesc => 'حدّد حدًا للإنفاق لكل فئة';

  @override
  String categoryBudgetsCount(int count) {
    return 'الميزانيات النشطة: $count';
  }

  @override
  String get addBudget => 'إضافة ميزانية';

  @override
  String get editBudget => 'تعديل الميزانية';

  @override
  String get periodWeekly => 'أسبوعي';

  @override
  String get periodMonthly => 'شهري';

  @override
  String get periodYearly => 'سنوي';

  @override
  String budgetSpentOf(String spent, String limit) {
    return '$spent من $limit';
  }

  @override
  String budgetLeft(String amount) {
    return 'المتبقي $amount';
  }

  @override
  String budgetDaysLeft(int count) {
    return 'الأيام المتبقية في هذه الفترة: $count';
  }

  @override
  String budgetDailyAllowance(String amount) {
    return 'يمكنك إنفاق $amount يوميًا';
  }

  @override
  String get budgetNoBudgetsTitle => 'لا توجد ميزانيات فئات بعد';

  @override
  String get budgetNoBudgetsDesc => 'أضف حدًا لفئة وتابع المتبقي أثناء إنفاقك.';

  @override
  String get budgetDuplicate => 'لهذه الفئة ميزانية بالفعل لهذه الفترة';

  @override
  String get budgetSaved => 'تم حفظ الميزانية';

  @override
  String get deleteBudgetTitle => 'حذف هذه الميزانية؟';

  @override
  String get deleteBudgetDesc => 'لن تتأثر معاملاتك.';

  @override
  String get selectCategoryPrompt => 'اختر فئة';

  @override
  String get budgetBiggestExpenses => 'أكبر المصروفات';

  @override
  String get budgetNoSpendingYet => 'لا مصروفات في هذه الفترة بعد';

  @override
  String get backupProtectTitle => 'حماية هذه النسخة الاحتياطية؟';

  @override
  String get backupProtectDesc =>
      'أضف كلمة مرور لتشفير ملف النسخة الاحتياطية، أو اتركها فارغة للحفظ بدونها. لا يمكن استرجاع كلمة المرور المنسية.';

  @override
  String get backupPasswordOptionalLabel => 'كلمة المرور (اختياري)';

  @override
  String get backupPasswordRepeatLabel => 'أعد إدخال كلمة المرور';

  @override
  String get backupPasswordMismatch => 'كلمتا المرور غير متطابقتين';

  @override
  String get backupPasswordTooShort => 'استخدم 8 أحرف على الأقل';

  @override
  String get backupCreateAction => 'إنشاء نسخة احتياطية';

  @override
  String get backupPasswordNeededTitle => 'كلمة مرور النسخة الاحتياطية';

  @override
  String get backupPasswordNeededDesc =>
      'هذه النسخة الاحتياطية محمية بكلمة مرور.';

  @override
  String get backupPasswordWrong => 'لم تفتح كلمة المرور هذه النسخة الاحتياطية';

  @override
  String get passwordLabel => 'كلمة المرور';

  @override
  String get restoreAction => 'استعادة';

  @override
  String get goals => 'الأهداف';

  @override
  String get goalsDesc => 'ادّخر لشيء ما وأشّر على ما تشتريه';

  @override
  String goalsCount(int count) {
    return 'الأهداف: $count';
  }

  @override
  String get addGoal => 'إضافة هدف';

  @override
  String get editGoal => 'تعديل الهدف';

  @override
  String get goalTitleLabel => 'ما الغرض منه؟';

  @override
  String get goalTargetLabel => 'المبلغ المستهدف (اختياري)';

  @override
  String get goalTargetHelp => 'اتركه فارغًا لاستخدام مجموع القائمة';

  @override
  String get goalDeadlineLabel => 'التاريخ المستهدف';

  @override
  String get goalNoDeadline => 'لا يوجد تاريخ مستهدف';

  @override
  String get goalNoGoalsTitle => 'لا توجد أهداف بعد';

  @override
  String get goalNoGoalsDesc =>
      'أنشئ هدفًا لرحلة أو جهاز أو زفاف، واكتب ما تحتاجه وتابع اكتماله.';

  @override
  String get goalSaved => 'تم حفظ الهدف';

  @override
  String get deleteGoalTitle => 'حذف هذا الهدف؟';

  @override
  String get deleteGoalDesc => 'سيتم حذف قائمته أيضًا.';

  @override
  String goalFundedOf(String funded, String target) {
    return '$funded من $target';
  }

  @override
  String get goalSavedLabel => 'المدّخر';

  @override
  String get goalBoughtLabel => 'المشترى';

  @override
  String get goalRemainingLabel => 'المتبقي';

  @override
  String goalPerMonth(String amount) {
    return 'ادّخر $amount شهريًا لتصل في الموعد';
  }

  @override
  String goalDaysLeft(int count) {
    return 'الأيام المتبقية: $count';
  }

  @override
  String get goalOverdue => 'تجاوز التاريخ المستهدف';

  @override
  String get goalReached => 'تم بلوغ الهدف';

  @override
  String get goalUpdateSavings => 'تحديث المدّخرات';

  @override
  String get goalSavingsLabel => 'المبلغ المدّخر';

  @override
  String get goalChecklist => 'القائمة';

  @override
  String goalChecklistProgress(int done, int total) {
    return 'تم $done من $total';
  }

  @override
  String get addItem => 'إضافة عنصر';

  @override
  String get editItem => 'تعديل العنصر';

  @override
  String get goalItemTitleLabel => 'العنصر';

  @override
  String get goalItemPriceLabel => 'السعر (اختياري)';

  @override
  String get goalItemLinkLabel => 'المتجر أو الرابط (اختياري)';

  @override
  String get goalNoItems => 'لا شيء في القائمة بعد';

  @override
  String get goalItemRequired => 'أدخل اسمًا';

  @override
  String get sortAdded => 'ترتيب الإضافة';

  @override
  String get sortPendingFirst => 'غير المشتراة أولًا';

  @override
  String get sortCheapest => 'الأرخص';

  @override
  String get sortMostExpensive => 'الأغلى';

  @override
  String get goalLogExpense => 'إضافة كمصروف';

  @override
  String goalItemBought(String title) {
    return 'تم تعليم «$title» كمشترى';
  }

  @override
  String get pinGoal => 'تثبيت في الرئيسية';

  @override
  String get unpinGoal => 'إلغاء التثبيت من الرئيسية';

  @override
  String get openLink => 'فتح الرابط';

  @override
  String get paste => 'لصق';

  @override
  String get netFlowTitle => 'صافي التدفق';

  @override
  String get netFlowDesc => 'الإجمالي التراكمي للدخل ناقص الإنفاق';

  @override
  String get netFlowNeedsMoreDays => 'أضف معاملات في أكثر من يوم لرؤية الاتجاه';

  @override
  String get savingsRate => 'معدل الادخار';

  @override
  String get spendingVsPrevious => 'الإنفاق مقارنة بالفترة السابقة';

  @override
  String get recurringTitle => 'المعاملات المتكررة';

  @override
  String get recurringDesc =>
      'الإيجار والراتب والاشتراكات — تُسجَّل لك في موعدها';

  @override
  String recurringCount(int count) {
    return 'النشطة: $count';
  }

  @override
  String get addRecurring => 'إضافة متكررة';

  @override
  String get editRecurring => 'تعديل المتكررة';

  @override
  String get recurringNameLabel => 'الاسم (مثل الإيجار)';

  @override
  String get recurringNextDateLabel => 'التاريخ التالي';

  @override
  String get recurringEndDateLabel => 'ينتهي';

  @override
  String get recurringNoEnd => 'أبدًا';

  @override
  String get recurringAutoPostTitle => 'الإضافة تلقائيًا';

  @override
  String get recurringAutoPostOnDesc => 'تُسجَّل في معاملاتك عند حلول التاريخ';

  @override
  String get recurringAutoPostOffDesc => 'سيتم تذكيرك ويمكنك تسجيلها أو تخطيها';

  @override
  String get recurringSaved => 'تم حفظ المعاملة المتكررة';

  @override
  String get deleteRecurringTitle => 'حذف هذه المعاملة المتكررة؟';

  @override
  String get deleteRecurringDesc => 'المعاملات التي أضافتها سابقًا ستبقى.';

  @override
  String get recurringEmptyTitle => 'لا توجد معاملات متكررة بعد';

  @override
  String get recurringEmptyDesc =>
      'أضف الإيجار أو الراتب أو اشتراكًا مرة واحدة وسيُسجَّل في موعده دائمًا.';

  @override
  String get recurringDueNow => 'مستحقة الآن';

  @override
  String get recurringAllRules => 'كل المتكررة';

  @override
  String recurringWaitingCount(int count) {
    return 'المرات المنتظرة: $count';
  }

  @override
  String get recurringRecordNow => 'تسجيل';

  @override
  String get recurringRecorded => 'تم تسجيل المعاملة';

  @override
  String recurringNextOn(String date) {
    return 'التالية: $date';
  }

  @override
  String get recurringPaused => 'متوقفة مؤقتًا';

  @override
  String recurringDueTitle(String name) {
    return 'مستحق اليوم: $name';
  }

  @override
  String recurringPostedCount(int count) {
    return 'المعاملات المتكررة المسجَّلة: $count';
  }

  @override
  String get periodDaily => 'يومي';

  @override
  String get selectAccountPrompt => 'اختر حسابًا';

  @override
  String get remindersSection => 'التذكيرات والمتكررة';

  @override
  String get dailyReminderSettingTitle => 'تذكير يومي';

  @override
  String dailyReminderSettingDesc(String time) {
    return 'كل يوم في $time';
  }

  @override
  String get dailyReminderOffDesc => 'احصل على تنبيه لتسجيل إنفاقك';

  @override
  String get dailyReminderTitle => 'سجّل إنفاق اليوم';

  @override
  String get dailyReminderBody => 'خذ لحظة لإضافة معاملات اليوم.';

  @override
  String get remindersChannelName => 'التذكيرات';

  @override
  String get notificationsDenied =>
      'إشعارات Aspends متوقفة. اسمح بها من إعدادات النظام لتلقي التذكيرات.';

  @override
  String get subcategoryOfLabel => 'فئة فرعية من';

  @override
  String get subcategoryNone => 'لا شيء (المستوى الرئيسي)';

  @override
  String budgetIncludes(String names) {
    return 'يشمل: $names';
  }

  @override
  String walletCurrencyTitle(String wallet) {
    return 'عملة $wallet';
  }

  @override
  String get walletCurrencyDesc =>
      'تُدخَل مبالغ هذه المحفظة وتُعرض بهذه العملة.';

  @override
  String exchangeRateLabel(String code, String base) {
    return '1 $code بعملة $base';
  }

  @override
  String get exchangeRateHelp =>
      'يُستخدم لإدراج هذه المحفظة في الإجماليات والميزانيات والرسوم. لا يُجلب شيء من الإنترنت — حدّثه متى شئت.';

  @override
  String get exchangeRateInvalid => 'أدخل سعرًا أكبر من صفر';

  @override
  String get walletCurrencySaved => 'تم تحديث عملة المحفظة';

  @override
  String get appColorDefault => 'الافتراضي';

  @override
  String get adaptiveColorDesc =>
      'يستخدم ألوان النظام. في Android 12 وما بعده تتبع خلفية الشاشة.';

  @override
  String get netLabel => 'الصافي';

  @override
  String get incomeVsSpendingTitle => 'الدخل مقابل الإنفاق';

  @override
  String get spendingByCategoryTitle => 'الإنفاق حسب الفئة';

  @override
  String get spendingByCategoryDesc => 'اضغط على فئة لتصفية السجل أدناه';

  @override
  String get weekdayTitle => 'متى تنفق';

  @override
  String get weekdayDesc => 'إجمالي الإنفاق حسب يوم الأسبوع';

  @override
  String showAll(int count) {
    return 'عرض الكل ($count)';
  }

  @override
  String get showLess => 'عرض أقل';

  @override
  String get vsPreviousPeriod => 'مقابل السابق';

  @override
  String get previousPeriod => 'الفترة السابقة';

  @override
  String get nextPeriod => 'الفترة التالية';

  @override
  String get jumpToCurrent => 'الانتقال إلى الفترة الحالية';

  @override
  String get aboutRate => 'تقييم';

  @override
  String get aboutShare => 'مشاركة';

  @override
  String get aboutSource => 'المصدر';

  @override
  String get aboutSupport => 'الدعم';

  @override
  String aboutShareText(String url) {
    return 'أتتبع إنفاقي عبر Aspends — خاص، دون اتصال ومجاني: $url';
  }

  @override
  String get aboutVersion => 'الإصدار';

  @override
  String get aboutVersionCopied => 'تم نسخ الإصدار';

  @override
  String navTabSemantic(String label) {
    return 'علامة تبويب $label';
  }

  @override
  String get pressBackAgainToExit => 'اضغط رجوع مرة أخرى للخروج';
}
