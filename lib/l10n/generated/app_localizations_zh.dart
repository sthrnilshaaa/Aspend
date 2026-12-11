// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Chinese (`zh`).
class AppLocalizationsZh extends AppLocalizations {
  AppLocalizationsZh([String locale = 'zh']) : super(locale);

  @override
  String get appName => 'Aspends';

  @override
  String get appTagline => '智能支出，简化。';

  @override
  String get totalBalance => '总余额';

  @override
  String get income => '收入';

  @override
  String get expense => '费用';

  @override
  String get monthlyBudget => '每月预算';

  @override
  String get transactions => '交易';

  @override
  String get recentTransactions => '最近交易';

  @override
  String get seeAll => '查看全部';

  @override
  String get settings => '设置';

  @override
  String get language => '语言';

  @override
  String get theme => '主题';

  @override
  String get darkMode => '深色模式';

  @override
  String get lightMode => '灯光模式';

  @override
  String get systemDefault => '系统默认值';

  @override
  String get adaptiveColor => '自适应颜色';

  @override
  String get customColor => '定制颜色';

  @override
  String get backup => '备份与恢复';

  @override
  String get export => '导出数据';

  @override
  String get import => '导入数据';

  @override
  String get privacyPolicy => '隐私政策';

  @override
  String get telegramSupport => '电报支持';

  @override
  String get addTransaction => '添加交易';

  @override
  String get editTransaction => '编辑交易';

  @override
  String get deleteTransaction => '删除交易';

  @override
  String get amount => '数量';

  @override
  String get category => '类别';

  @override
  String get account => '帐户';

  @override
  String get date => '日期';

  @override
  String get note => '注意（可选）';

  @override
  String get save => '节省';

  @override
  String get cancel => '取消';

  @override
  String get delete => '删除';

  @override
  String get search => '搜索交易...';

  @override
  String get noTransactions => '未找到交易';

  @override
  String get voiceInput => '语音输入';

  @override
  String get speechUnavailable => '语音识别不可用';

  @override
  String get microPermissionDenied => '麦克风权限被拒绝';

  @override
  String get microPermissionTitle => '需要麦克风权限';

  @override
  String get microPermissionDesc =>
      'Aspends 需要麦克风权限，以便您通过语音命令输入交易详情。您的语音输入完全在设备上离线解析，绝不会上传或共享。';

  @override
  String get microPermissionGrant => '启用语音';

  @override
  String get appearance => '外貌';

  @override
  String get security => '安全';

  @override
  String get autoDetection => '自动交易检测';

  @override
  String get backupExport => '备份与导出';

  @override
  String get dataManagement => '数据管理';

  @override
  String get budgetingBalance => '预算与平衡';

  @override
  String get customDropdowns => '自定义下拉项';

  @override
  String get appInformation => '应用信息';

  @override
  String get developedBy => '由 Sthrnilshaa 与 ❤️ 一起开发';

  @override
  String get chooseTheme => '选择您喜欢的主题';

  @override
  String get appLock => '应用锁';

  @override
  String get appLockDesc => '需要设备身份验证才能打开应用程序';

  @override
  String get upiId => '统一识别​​码';

  @override
  String get upiIdDesc => '为付款请求设置您的 UPI ID';

  @override
  String get upiName => '显示名称';

  @override
  String get upiNameDesc => '可选：UPI 请求中显示的名称';

  @override
  String get personUpiIdHelp =>
      'UPI 是印度的即时支付网络(格式:name@bank)。仅当应用货币设置为印度卢比(₹)时才会显示此字段。';

  @override
  String get analytics => '分析';

  @override
  String get people => '人们';

  @override
  String get charts => '图表';

  @override
  String get sortBy => '排序方式';

  @override
  String get holdToRecord => '按住记录交易';

  @override
  String get couldNotFindAmount => '找不到金额。尝试：“在食物上花了 500 美元”';

  @override
  String savedAmount(String amount, String category) {
    return '为 $category 节省了 $amount';
  }

  @override
  String logsDeleted(int count) {
    return '已删除 $count 条日志';
  }

  @override
  String patternsIgnored(int count) {
    return '永久忽略 $count 模式';
  }

  @override
  String transactionsCount(int count) {
    return '$count 笔交易';
  }

  @override
  String get recheckComplete => '复检完成';

  @override
  String get aboutApp => '关于阿斯彭德斯';

  @override
  String get developerDesigner => '开发商及设计师';

  @override
  String get leadDesigner => '首席设计师';

  @override
  String get developer => '开发商';

  @override
  String get supportLegal => '支持与法律';

  @override
  String get privacyPolicyDesc => '阅读我们的隐私政策文件';

  @override
  String get helpSupport => '帮助与支持';

  @override
  String get telegramSupportDesc => '加入我们的 Telegram 以获得支持';

  @override
  String get projectInfo => '项目信息';

  @override
  String get openSource => '开源';

  @override
  String get openSourceDesc => '自豪地在 GitHub 上开源';

  @override
  String get licenses => '开源许可证';

  @override
  String get licensesDesc => '查看此应用中使用的第三方许可证';

  @override
  String get rateApp => '费率上升';

  @override
  String get rateAppDesc => '支持我们并给予 5 星评级';

  @override
  String get couldNotLaunchUrl => '无法打开链接';

  @override
  String errorWithDetails(String error) {
    return '错误：$error';
  }

  @override
  String get madeWithLove => '用 ❤️ 打造，只为更好的理财';

  @override
  String get howAspendWorks => 'ASPEND 如何运作';

  @override
  String get howItWorksTitle1 => '1. 智能拦截';

  @override
  String get howItWorksDesc1 => '安全、电池优化的后台服务监听传入的短信和银行通知。';

  @override
  String get howItWorksTitle2 => '2. 零云本地解析';

  @override
  String get howItWorksDesc2 => '智能离线算法可在您的设备上 100% 即时提取金额、类别和商家。';

  @override
  String get howItWorksTitle3 => '3. 离线自动恢复';

  @override
  String get howItWorksDesc3 => '每次您打开或恢复 Aspend 时，它都会自动扫描历史记录以查找您不在期间错过的交易。';

  @override
  String get howItWorksTitle4 => '4.终极隐私锁';

  @override
  String get howItWorksDesc4 => '没有服务器，没有网络请求。您的财务数据在加密的 Hive 存储中受到本地保护。';

  @override
  String get autoDetectionSetup => '自动检测设置';

  @override
  String get autoDetectionSetupDesc =>
      '要自动检测交易，Aspends 需要短信权限。通知访问为可选项，开启后还能识别支付应用的提醒。所有内容都在您的设备上完全离线读取——您的消息绝不会被上传或共享。';

  @override
  String get notificationAccess => '2. 通知访问（可选）';

  @override
  String get notificationAccessDesc => '允许我们读取来自银行和支付应用程序的交易警报。';

  @override
  String get smsPermission => '1. 短信权限';

  @override
  String get smsPermissionDesc => '启用从银行读取交易短信。';

  @override
  String get finishSetup => '完成设置';

  @override
  String get grant => '授予';

  @override
  String get appNameShort => 'Aspends';

  @override
  String get splashTagline => '智能资金管理';

  @override
  String get budget => '预算';

  @override
  String overBudgetBy(String amount) {
    return '⚠️ 超支 $amount';
  }

  @override
  String get balanceDetailsTitle => '余额详情';

  @override
  String get editBalanceTitle => '编辑余额';

  @override
  String get tapHoldToEditBalance => '按住可编辑余额';

  @override
  String get longPressBalanceCardHint => '长按主屏幕上的余额卡片';

  @override
  String get newBalanceLabel => '新百伦';

  @override
  String get viewAll => '查看全部';

  @override
  String get searchHint => '搜索类别或注释...';

  @override
  String get emptyWalletTitle => '你的钱包很安静';

  @override
  String get emptyWalletDesc => '首先手动添加交易或启用自动检测以轻松跟踪您的支出。';

  @override
  String get addPerson => '添加人员';

  @override
  String get addNewPerson => '添加新人';

  @override
  String get editPerson => '编辑人物';

  @override
  String get addPhoto => '添加照片';

  @override
  String get personName => '人名';

  @override
  String get youGet => '你拥有';

  @override
  String get youGive => '你借';

  @override
  String get youWillGet => '你将拥有';

  @override
  String get youWillGive => '你会借';

  @override
  String get noPeopleYet => '尚未添加人员';

  @override
  String get searchPeople => '搜人...';

  @override
  String get enterNameHint => '输入您想要跟踪交易的人员的姓名';

  @override
  String get updateDetailsHint => '更新此人的详细信息';

  @override
  String get expenses => '开支';

  @override
  String get history => '历史';

  @override
  String get overview => '概述';

  @override
  String get trends => '趋势';

  @override
  String get categories => '类别';

  @override
  String get noDataFound => '没有找到数据记录';

  @override
  String get appColor => '应用程序颜色';

  @override
  String get selectColor => '选择自定义应用程序颜色';

  @override
  String get welcomeTitle => '欢迎来到阿斯彭德跟踪器';

  @override
  String get welcomeSubtitle => '您的个人理财伴侣';

  @override
  String get welcomeDesc => '跟踪您的收入、支出并轻松管理您的资金。掌控您的财务目标。';

  @override
  String get smartTrackingTitle => '智能交易追踪';

  @override
  String get smartTrackingSubtitle => '整理你的财务';

  @override
  String get smartTrackingDesc => '对交易进行分类、添加注释并详细了解您的支出模式。';

  @override
  String get peopleTrackingTitle => '人对人追踪';

  @override
  String get peopleTrackingSubtitle => '管理共享费用';

  @override
  String get peopleTrackingDesc => '跟踪您欠下的钱或别人欠下的钱。非常适合室友、朋友和家人。';

  @override
  String get analyticsTitle => '美丽的分析';

  @override
  String get analyticsSubtitle => '可视化您的数据';

  @override
  String get analyticsDesc => '图表和图表可帮助您了解您的消费习惯和财务趋势。';

  @override
  String get offlineTitle => '完全离线';

  @override
  String get offlineSubtitle => '您的数据保持私密';

  @override
  String get offlineDesc => '您的所有财务数据都存储在您的本地设备上。无需互联网，完全隐私。';

  @override
  String get autoDetectTitle => '自动交易检测';

  @override
  String get autoDetectSubtitle => '智能自动化';

  @override
  String get autoDetectDesc => '自动检测银行通知中的交易。不再需要手动输入 - 您的交易会立即被捕获！';

  @override
  String get readyTitle => '准备好开始了吗？';

  @override
  String get readySubtitle => '让我们开始你的旅程';

  @override
  String get readyDesc => '你都准备好了！从今天开始跟踪您的财务状况并掌控您的资金。';

  @override
  String get introFeaturesLabel => '您可以做什么';

  @override
  String get introCurrencyTitle => '选择您的货币';

  @override
  String get introCurrencySubtitle => '每一笔金额都用您的货币显示';

  @override
  String get introCurrencyDesc => '选择您日常使用的货币，我们会据此格式化每一笔金额，您可以随时在设置中更改。';

  @override
  String get introCurrencyDetectedLabel => '已根据您的设备检测';

  @override
  String get introTrustOffline => '100% 本地处理';

  @override
  String get introTrustPrivate => '数据绝不上传';

  @override
  String get introTrustControl => '随时可关闭';

  @override
  String get introAutoDetectOffLabel => '自动检测已关闭';

  @override
  String get settingUpApp => '正在设置您的应用程序...';

  @override
  String get skip => '跳过';

  @override
  String get next => '下一个';

  @override
  String get getStarted => '开始使用';

  @override
  String get requestMoney => '索要钱';

  @override
  String get requestMoneyTooltip => '通过 UPI 请求付款';

  @override
  String get generateQr => '生成支付二维码';

  @override
  String get sortByNameAZ => '姓名（A-Z）';

  @override
  String get sortByNameZA => '姓名（Z-A）';

  @override
  String get sortByBalanceHighest => '余额（最高）';

  @override
  String get sortByBalanceLowest => '余额（最低）';

  @override
  String get upiIdNotSet => '未为此人设置 UPI ID。请从编辑中添加它。';

  @override
  String get couldNotFindUpiApp => '找不到 UPI 支付应用';

  @override
  String get noTransactionsYet => '还没有交易';

  @override
  String get addFirstTransaction => '添加您与此人的第一笔交易';

  @override
  String get settleBalance => '结算余额';

  @override
  String settleBalanceDesc(String amount) {
    return '这将添加 $amount 的交易，使余额为零。继续？';
  }

  @override
  String get settle => '定居';

  @override
  String get deletePerson => '删除人员';

  @override
  String deletePersonDesc(String name) {
    return '您确定要删除$name吗？此操作无法撤消。';
  }

  @override
  String get deleteTransactionDesc => '您确定要删除此交易吗？';

  @override
  String get update => '更新';

  @override
  String get sortTransactionsBy => '交易排序依据';

  @override
  String get sortByDateRecent => '日期（最近）';

  @override
  String get sortByDateOldest => '日期（最早的）';

  @override
  String get sortByAmountHighest => '金额（最高）';

  @override
  String get sortByAmountLowest => '金额（最低）';

  @override
  String get rangeAll => '全部';

  @override
  String get rangeDay => '天';

  @override
  String get rangeWeek => '星期';

  @override
  String get rangeMonth => '月';

  @override
  String get rangeYear => '年';

  @override
  String get topCategory => '顶级类别';

  @override
  String get noSpending => '没有支出';

  @override
  String get avgDailySpend => '平均。每日消费';

  @override
  String get perDay => '每天';

  @override
  String get monitoredApps => '受监控的应用程序';

  @override
  String get searchAppsHint => '搜索支付或银行应用程序...';

  @override
  String get noEligibleApps => '找不到符合条件的应用程序';

  @override
  String get noAppsMatchSearch => '没有与您的搜索匹配的应用';

  @override
  String get unknownApp => '未知应用程序';

  @override
  String errorLoadingApps(String error) {
    return '加载应用程序时出错：$error';
  }

  @override
  String selectedCount(int count) {
    return '$count 已选择';
  }

  @override
  String get ignorePatternsTooltip => '忽略模式';

  @override
  String get deleteSelectedTooltip => '删除所选内容';

  @override
  String get clearHistoryTitle => '清除历史记录？';

  @override
  String get clearHistoryDesc => '这将删除所有保存的检测日志。';

  @override
  String get clear => '清除';

  @override
  String get transactionDetected => '检测到交易';

  @override
  String get notificationLogged => '已记录通知';

  @override
  String get patternNotMatched => '模式不匹配';

  @override
  String get notificationDataTitle => '通知数据';

  @override
  String get copiedToClipboard => '消息已复制到剪贴板';

  @override
  String get copy => '复制';

  @override
  String get smsMessage => '短信';

  @override
  String get received => '已收到';

  @override
  String get paid => '有薪酬的';

  @override
  String get listeningHint => '听...';

  @override
  String get keepSpeaking => '继续说...';

  @override
  String get done => '完毕';

  @override
  String get fullBackupTitle => '完整备份';

  @override
  String get fullBackupDesc => '将所有数据和票据照片保存到一个文件';

  @override
  String get restoreBackupTitle => '恢复备份';

  @override
  String get restoreBackupDesc => '从备份文件恢复您的数据';

  @override
  String get backupCompleted => '备份完成！';

  @override
  String backupFailed(String error) {
    return '备份失败：$error';
  }

  @override
  String get restoreCompleted => '数据恢复成功！';

  @override
  String get restoreFailedCancelled => '恢复失败或取消';

  @override
  String restoreFailed(String error) {
    return '恢复失败：$error';
  }

  @override
  String get pdfExported => 'PDF导出成功！';

  @override
  String pdfExportFailed(String error) {
    return 'PDF 导出失败：$error';
  }

  @override
  String get peopleExported => '人员数据导出！';

  @override
  String peopleExportFailed(String error) {
    return '人员数据导出失败：$error';
  }

  @override
  String get allDataDeleted => '全部数据删除成功！';

  @override
  String get introReset => '简介重置成功！';

  @override
  String get selectRestoreMode => '选择恢复模式';

  @override
  String get restoreModeDesc => '选择在数据恢复期间如何处理现有事务记录。';

  @override
  String get mergeSkipDuplicates => '合并和跳过重复项';

  @override
  String get mergeSkipDesc => '避免重复条目，同时保留所有独特的新项目。';

  @override
  String get overwriteConflicts => '覆盖和更新冲突';

  @override
  String get overwriteConflictsDesc => '如果发生冲突，请用备份版本替换现有事务记录。';

  @override
  String get exportCsvTitle => '出口交易 (CSV)';

  @override
  String get exportCsvDesc => '将您的交易导出为 CSV';

  @override
  String get exportCsvSuccess => '导出成功！';

  @override
  String exportCsvFailed(String error) {
    return '导出失败：$error';
  }

  @override
  String get exportPeopleTitle => '导出人员数据';

  @override
  String get exportPeopleDesc => '备份人员交易';

  @override
  String get exportPdfTitle => '导出为 PDF';

  @override
  String get exportPdfDesc => '生成 PDF 报告';

  @override
  String get biometricNotSupported => '此设备不支持生物识别身份验证';

  @override
  String get noBiometricMethods => '没有可用的生物识别身份验证方式';

  @override
  String get authenticateReason => '进行身份验证以启用应用锁';

  @override
  String get authFailedAppLockNotEnabled => '身份验证失败。应用锁未启用。';

  @override
  String get appLockEnabledSuccess => '应用锁已成功启用';

  @override
  String get appLockDisabledSuccess => '应用锁已成功禁用';

  @override
  String get failedToEnableAppLock => '启用应用锁失败';

  @override
  String get failedToDisableAppLock => '禁用应用锁失败';

  @override
  String get pickAppColor => '选择应用颜色';

  @override
  String get reset => '重置';

  @override
  String get selectAction => '选择';

  @override
  String get appColorResetDefault => '应用颜色已重置为默认值！';

  @override
  String get deviceNotSupportBiometricsOrAuth => '该设备不支持生物识别或设备身份验证。';

  @override
  String get appLockEnabledDot => '应用锁已启用。';

  @override
  String get appLockDisabledDot => '应用锁已禁用。';

  @override
  String get cautionToUse => '使用须知';

  @override
  String get autoDetectCautionDesc =>
      '此功能并非100%完美，但可能有效。所有短信和通知数据均100%在您的设备本地处理，以确保绝对隐私。';

  @override
  String get autoDetectSettingSubtitle => '自动从通知中检测交易';

  @override
  String get permissionsRequiredNoAccess => '需要权限：未授予通知或短信访问权限。无法启用自动检测。';

  @override
  String get noteNotificationAccessMissing => '注意：缺少通知访问权限。仅短信检测可用。';

  @override
  String get noteSmsPermissionMissing => '注意：缺少短信权限。仅通知检测可用。';

  @override
  String get autoDetectionEnabledExclaim => '自动检测已启用！';

  @override
  String get autoDetectionDisabledExclaim => '自动检测已禁用！';

  @override
  String get processRecentDataTitle => '处理近期数据';

  @override
  String get processRecentDataSubtitle => '扫描近期通知以查找交易';

  @override
  String get recentDataProcessed => '近期数据处理成功！';

  @override
  String get errorProcessingData => '处理数据时出错';

  @override
  String get testDetectionLogicTitle => '测试检测逻辑';

  @override
  String get testDetectionLogicSubtitle => '模拟一条通知以验证解析效果';

  @override
  String get showDetectionHistoryTitle => '显示检测历史记录';

  @override
  String get showDetectionHistorySubtitle => '查看已检测交易的详细日志';

  @override
  String get autoDeleteUndetectedTitle => '自动删除未检测到的记录';

  @override
  String get autoDeleteUndetectedSubtitle => '12小时后删除未检测到的项目';

  @override
  String get detectionKeywordsTitle => '检测关键词';

  @override
  String get detectionKeywordsSubtitle => '触发自动检测的词语';

  @override
  String get detectionKeywordsSheetDesc =>
      '这些词语或短语会与收到的银行消息进行匹配，以自动检测收入(绿色)和支出(红色)交易。点击任意关键词即可编辑或删除。';

  @override
  String get keywordsInYourLanguage => '您的语言';

  @override
  String get keywordsEnglishSection => '英语';

  @override
  String get keywordsOtherSection => '其他';

  @override
  String get noKeywordsYet => '暂无关键词';

  @override
  String get addKeywordTitle => '添加关键词';

  @override
  String get keywordHint => '例如：已入账，或类似\"收到款项\"的短语';

  @override
  String get editKeywordTitle => '编辑关键词';

  @override
  String get removeKeyword => '删除关键词';

  @override
  String get testParserDiagnosticTitle => '解析器诊断测试';

  @override
  String get testParserDiagnosticDesc => '输入示例通知文本，查看解析器的处理效果。';

  @override
  String get pasteNotificationHint => '在此粘贴通知文本...';

  @override
  String get statusBalanceSync => '余额同步';

  @override
  String get statusNoActionDetected => '未检测到任何操作';

  @override
  String get transactionType => '类型';

  @override
  String get resultLabelMerchant => '商户';

  @override
  String get resultLabelBank => '银行';

  @override
  String get balanceLabel => '余额';

  @override
  String get resultLabelConfidence => '置信度';

  @override
  String get unknown => '未知';

  @override
  String get general => '常规';

  @override
  String get notAvailable => '不适用';

  @override
  String get close => '关闭';

  @override
  String get parseText => '解析文本';

  @override
  String get deleteAllDataTitle => '删除所有数据';

  @override
  String get deleteAllDataWarningSubtitle => '⚠️ 此操作无法撤销';

  @override
  String get resetIntroTitle => '重置引导页';

  @override
  String get resetIntroSubtitle => '再次显示引导页';

  @override
  String get incomeCategories => '收入类别';

  @override
  String get incomeCategoriesDesc => '管理收入类别';

  @override
  String get expenseCategories => '支出类别';

  @override
  String get expenseCategoriesDesc => '管理支出类别';

  @override
  String get accountsTitle => '账户';

  @override
  String get accountsDesc => '管理您的账户';

  @override
  String get enterNamePlaceholder => '输入名称...';

  @override
  String get aboutAppSubtitle => '开发者、隐私、支持等信息';

  @override
  String get setMonthlySpendingLimit => '设置每月支出限额';

  @override
  String get joinPreviousMonthBalanceTitle => '合并上月余额';

  @override
  String get joinPreviousMonthBalanceDesc => '在当前总额中包含上月余额';

  @override
  String get setMonthlyBudgetTitle => '设置每月预算';

  @override
  String get budgetAmountLabel => '预算金额';

  @override
  String get budgetUpdated => '预算已更新！';

  @override
  String get confirmDeleteTitle => '确认删除';

  @override
  String get confirmDeleteAllDesc => '确定要删除所有交易并重置余额吗？此操作无法撤销。';

  @override
  String get deleteAllButton => '全部删除';

  @override
  String get failedDeleteAllData => '删除所有数据失败，请重试。';

  @override
  String get resetIntroConfirmDesc => '下次打开应用时将再次显示引导页。您的数据不会受到影响。';

  @override
  String editFieldTitle(String field) {
    return '编辑$field';
  }

  @override
  String enterFieldHint(String field) {
    return '输入$field';
  }

  @override
  String statusLabel(String status) {
    return '状态：$status';
  }

  @override
  String manageItemsTitle(String type) {
    return '管理$type';
  }

  @override
  String noItemsFound(String type) {
    return '未找到$type。';
  }

  @override
  String addItemButton(String type) {
    return '添加$type';
  }

  @override
  String editItemTitle(String type) {
    return '编辑$type';
  }

  @override
  String itemNameLabel(String type) {
    return '$type名称';
  }

  @override
  String get chooseIconLabel => '选择图标';

  @override
  String monthlyLimitSubtitle(String budget) {
    return '每月限额：$budget';
  }

  @override
  String failedResetIntro(String error) {
    return '重置引导页失败，请重试。\\n$error';
  }

  @override
  String get failedUpdateAutoDetection => '更新自动检测失败';

  @override
  String get actionCannotBeUndone => '此操作无法撤销。';

  @override
  String deleteTransactionsCountTitle(int count) {
    return '删除$count笔交易？';
  }

  @override
  String deletedTransactionsCount(int count) {
    return '已删除$count笔交易';
  }

  @override
  String get transactionHistoryTitle => '交易历史';

  @override
  String get upiIdMissingTitle => '缺少 UPI ID';

  @override
  String get upiIdMissingDesc => '请在设置中设置您的 UPI ID，以便通过二维码请求付款。';

  @override
  String get openSettings => '打开设置';

  @override
  String get recipientFallback => '收款人';

  @override
  String get paymentLinkCopied => '支付链接已复制！';

  @override
  String get linkButton => '链接';

  @override
  String get shareQr => '分享二维码';

  @override
  String get upiPaymentLinkSubject => 'UPI 支付链接';

  @override
  String requestingFrom(String name) {
    return '正在向$name请求';
  }

  @override
  String upiIdColonValue(String id) {
    return 'UPI ID：$id';
  }

  @override
  String failedShareQr(String error) {
    return '分享二维码图片失败：$error';
  }

  @override
  String payViaUpiQrFor(String name) {
    return '通过 UPI 二维码向$name付款';
  }

  @override
  String get pleaseSelectPerson => '请选择一个人';

  @override
  String get amountInInr => '金额（印度卢比）';

  @override
  String get currency => '货币';

  @override
  String get selectCurrency => '选择货币';

  @override
  String get searchCurrency => '搜索货币';

  @override
  String get autoDetectCurrency => '自动检测货币';

  @override
  String get autoDetectCurrencyDesc => '根据您设备的地区自动设置';

  @override
  String get popularCurrencies => '常用';

  @override
  String get allCurrencies => '所有货币';

  @override
  String get noCurrencyFound => '未找到货币';

  @override
  String get requiredField => '必填';

  @override
  String get quickCategories => '快速类别';

  @override
  String get saveToPerson => '保存到某人';

  @override
  String get noPeopleCreateHint => '尚未添加任何人。请在“人员”部分创建人员。';

  @override
  String get selectPersonLabel => '选择人员';

  @override
  String get selectCategoryTitle => '选择类别';

  @override
  String get updateTransactionButton => '更新交易';

  @override
  String get saveTransactionButton => '保存交易';

  @override
  String linkedToRecord(String name) {
    return '已关联到$name的记录';
  }

  @override
  String selectItemTitle(String type) {
    return '选择$type';
  }

  @override
  String get personSingular => '人员';

  @override
  String get error => '错误';

  @override
  String get retry => '重试';

  @override
  String get setupFailedRetry => '设置未能完成，请重试。';

  @override
  String get backButton => '返回';

  @override
  String get voiceInputExampleHint => '试着说\"晚餐花了500元\"';

  @override
  String get autoDetectionEnabledSuccess => '自动检测已成功启用！';

  @override
  String openingRequestQrFor(String name) {
    return '正在打开$name的请求二维码';
  }

  @override
  String get add => '添加';

  @override
  String get uncategorized => '未分类';

  @override
  String get timeLabel => '时间';

  @override
  String get statusColumnLabel => '状态';

  @override
  String get completedLabel => '已完成';

  @override
  String get notes => '备注';

  @override
  String get serviceLabel => '服务';

  @override
  String get refIdLabel => '参考编号';

  @override
  String get detectedViaLabel => '检测来源';

  @override
  String get attachmentsLabel => '附件';

  @override
  String get originalLogLabel => '原始日志';

  @override
  String get noNoteProvided => '未提供备注';

  @override
  String get tapToUnlock => '点击解锁';

  @override
  String get addPeopleEmptyDesc => '添加联系人以跟踪与他们的交易';

  @override
  String get noPeopleMatchSearch => '没有与您的搜索匹配的联系人';

  @override
  String get okay => '好的';

  @override
  String get confirm => '确认';

  @override
  String get ok => '确定';

  @override
  String get unexpectedErrorOccurred => '发生意外错误';

  @override
  String get autoDetectionActive => '自动检测已启用';

  @override
  String get unknownSource => '未知来源';

  @override
  String get noMessageContentAvailable => '无可用消息内容';

  @override
  String get addManually => '手动添加';

  @override
  String get detectedAsIncome => '已检测为收入';

  @override
  String get detectedAsExpense => '已检测为支出';

  @override
  String sourceColonValue(String source) {
    return '来源：$source';
  }

  @override
  String get sourceNotification => '通知';

  @override
  String get sourceSms => '短信';

  @override
  String get sourceRecheckHistory => '历史记录复检';

  @override
  String get sourceManualAddHistory => '手动添加（来自历史记录）';

  @override
  String get recentLabel => '最近';

  @override
  String get oldestLabel => '最早';

  @override
  String get highestLabel => '最高';

  @override
  String get lowestLabel => '最低';

  @override
  String get glassBlurEffectsTitle => '玻璃模糊效果';

  @override
  String get glassBlurEffectsSubtitle =>
      '为玻璃面板和对话框添加柔和的模糊效果——会占用更多处理性能，在旧设备上关闭可获得更流畅的体验。';

  @override
  String get tourBalanceCardTitle => '您的余额';

  @override
  String get tourBalanceCardDesc => '点按查看收入和支出明细。长按可编辑初始余额。';

  @override
  String get tourAddIncomeTitle => '添加收入';

  @override
  String get tourAddIncomeDesc => '记录您收到的钱。';

  @override
  String get tourMicTitle => '语音记账';

  @override
  String get tourMicDesc => '按住并说出金额和用途，然后松开——会自动保存。';

  @override
  String get tourAddExpenseTitle => '添加支出';

  @override
  String get tourAddExpenseDesc => '记录您花掉的钱。';

  @override
  String get tourAddPersonTitle => '添加联系人';

  @override
  String get tourAddPersonDesc => '长期记录你们之间的欠款。';

  @override
  String get tourPersonCardTitle => '打开往来账本';

  @override
  String get tourPersonCardDesc => '点按卡片可查看与此人的完整记录并结清欠款。';

  @override
  String get tourPayNowTitle => '结清欠款';

  @override
  String get tourPayNowDesc => '通过 UPI 直接支付您欠对方的钱。';

  @override
  String get tourEditPersonTitle => '编辑联系人';

  @override
  String get tourEditPersonDesc => '修改对方的姓名或照片。';

  @override
  String get tourDeletePersonTitle => '小心——长按会删除';

  @override
  String get tourDeletePersonDesc => '长按此标题会永久删除该联系人及其全部记录。删除前会先请您确认。';

  @override
  String get tourDeleteTxTitle => '长按删除';

  @override
  String get tourDeleteTxDesc => '点按交易可编辑，长按可删除。';

  @override
  String get replayTipsTitle => '再次显示提示';

  @override
  String get replayTipsSubtitle => '重新播放每个页面的引导提示。';

  @override
  String get replayTipsDone => '下次打开这些页面时，提示将再次显示。';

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
  String get importSmsTitle => '从短信导入';

  @override
  String get importSmsSubtitle => '在短信收件箱中查找过往交易';

  @override
  String get importRangeAllTitle => '全部短信';

  @override
  String get importRangeAllDesc => '扫描整个短信收件箱';

  @override
  String get importRangeDateTitle => '从指定日期';

  @override
  String get importRangeDateDesc => '从指定日期扫描至今天';

  @override
  String get importPickDateHelp => '导入此日期之后的短信';

  @override
  String get importScanning => '正在扫描您的短信…';

  @override
  String get importNothingFound => '未找到新的交易';

  @override
  String get importNothingFoundDesc => '此时间段内没有短信符合自动检测，或已存在于您的历史记录中。';

  @override
  String get importPermissionTitle => '需要短信权限';

  @override
  String get importPermissionDesc => '请允许访问短信，以便 Aspends 查找您的银行和支付短信。';

  @override
  String importFoundCount(int count) {
    return '找到 $count 条';
  }

  @override
  String get importSelectAll => '全选';

  @override
  String get importDeselectAll => '取消全选';

  @override
  String importConfirmButton(int count) {
    return '导入所选 ($count)';
  }

  @override
  String importDone(int count) {
    return '导入完成：已添加 $count 条';
  }

  @override
  String get tourWalletsTitle => '您的账户';

  @override
  String get tourWalletsDesc =>
      '滑动可查看每个账户的余额，下方列表会随之筛选。长按卡片可重命名或删除，最后一张卡片用于添加账户。';

  @override
  String get tourDetectionTitle => '自动检测';

  @override
  String get tourDetectionDesc => '银行短信和支付通知会自动记录。点按可查看检测到的内容。';

  @override
  String get tourSearchTitle => '搜索与筛选';

  @override
  String get tourSearchDesc => '搜索您的交易，或点按筛选按钮按类别或账户排序和筛选。';

  @override
  String get tourHomeTxTitle => '交易详情';

  @override
  String get tourHomeTxDesc => '点按交易可查看详情，并进行编辑或删除。';

  @override
  String get tourPeopleSearchTitle => '搜索与排序';

  @override
  String get tourPeopleSearchDesc => '按姓名查找联系人，或点按筛选按钮按姓名或余额排序。';

  @override
  String get tourPersonSummaryTitle => '谁欠谁';

  @override
  String get tourPersonSummaryDesc => '显示是对方欠您还是您欠对方，以及当前合计。';

  @override
  String get tourRequestMoneyTitle => '请求付款';

  @override
  String get tourRequestMoneyDesc => '出示 UPI 二维码，对方即可当场付款。';

  @override
  String get tourPersonSortTitle => '排序记录';

  @override
  String get tourPersonSortDesc => '按最新、最早、金额最高或最低排列交易。';

  @override
  String get tourPersonActionsTitle => '添加与结算';

  @override
  String get tourPersonActionsDesc => '对方欠您更多时点按 +，您欠对方更多时点按 −。“结算余额”可将合计清零。';

  @override
  String get tourChartsRangeTitle => '选择时间段';

  @override
  String get tourChartsRangeDesc => '在全部、日、周、月、年之间切换——下方内容都会随之更新。';

  @override
  String get tourChartsStatsTitle => '收入与支出';

  @override
  String get tourChartsStatsDesc => '点按任一卡片，可查看构成该合计的交易。';

  @override
  String get tourChartsTabsTitle => '探索图表';

  @override
  String get tourChartsTabsDesc => '触摸柱形查看数值，点按下方的分类可筛选历史记录。';

  @override
  String get tourSettingsSearchTitle => '搜索设置';

  @override
  String get tourSettingsSearchDesc => '输入文字即可直接跳到任意设置。';

  @override
  String get tourSettingsDetectionTitle => '自动检测';

  @override
  String get tourSettingsDetectionDesc => '开启基于银行短信和通知的自动检测。所有数据都保留在您的手机上。';

  @override
  String get tourSettingsBackupTitle => '备份您的数据';

  @override
  String get tourSettingsBackupDesc => '这里没有账号和服务器，请在此创建完整备份以保护您的数据。';

  @override
  String get tourSettingsReplayTitle => '重看这些提示';

  @override
  String get tourSettingsReplayDesc => '随时点按这里，即可再次查看所有引导。';

  @override
  String get budgets => '预算';

  @override
  String get categoryBudgets => '分类预算';

  @override
  String get categoryBudgetsDesc => '为每个分类设置支出上限';

  @override
  String categoryBudgetsCount(int count) {
    return '生效的预算：$count';
  }

  @override
  String get addBudget => '添加预算';

  @override
  String get editBudget => '编辑预算';

  @override
  String get periodWeekly => '每周';

  @override
  String get periodMonthly => '每月';

  @override
  String get periodYearly => '每年';

  @override
  String budgetSpentOf(String spent, String limit) {
    return '$spent / $limit';
  }

  @override
  String budgetLeft(String amount) {
    return '剩余 $amount';
  }

  @override
  String budgetDaysLeft(int count) {
    return '本期剩余天数：$count';
  }

  @override
  String budgetDailyAllowance(String amount) {
    return '每天可支出 $amount';
  }

  @override
  String get budgetNoBudgetsTitle => '还没有分类预算';

  @override
  String get budgetNoBudgetsDesc => '为某个分类添加上限，随时查看还剩多少。';

  @override
  String get budgetDuplicate => '该分类在此周期已有预算';

  @override
  String get budgetSaved => '预算已保存';

  @override
  String get deleteBudgetTitle => '删除此预算？';

  @override
  String get deleteBudgetDesc => '您的交易记录不受影响。';

  @override
  String get selectCategoryPrompt => '请选择分类';

  @override
  String get budgetBiggestExpenses => '最大支出';

  @override
  String get budgetNoSpendingYet => '本期暂无支出';

  @override
  String get backupProtectTitle => '保护此备份？';

  @override
  String get backupProtectDesc => '添加密码可加密备份文件，留空则不加密保存。忘记的密码无法找回。';

  @override
  String get backupPasswordOptionalLabel => '密码（可选）';

  @override
  String get backupPasswordRepeatLabel => '再次输入密码';

  @override
  String get backupPasswordMismatch => '两次输入的密码不一致';

  @override
  String get backupPasswordTooShort => '请至少使用 8 个字符';

  @override
  String get backupCreateAction => '创建备份';

  @override
  String get backupPasswordNeededTitle => '备份密码';

  @override
  String get backupPasswordNeededDesc => '此备份受密码保护。';

  @override
  String get backupPasswordWrong => '该密码无法打开备份';

  @override
  String get passwordLabel => '密码';

  @override
  String get restoreAction => '恢复';

  @override
  String get goals => '目标';

  @override
  String get goalsDesc => '为心愿攒钱，买到就打勾';

  @override
  String goalsCount(int count) {
    return '目标：$count';
  }

  @override
  String get addGoal => '添加目标';

  @override
  String get editGoal => '编辑目标';

  @override
  String get goalTitleLabel => '这是为了什么？';

  @override
  String get goalTargetLabel => '目标金额（可选）';

  @override
  String get goalTargetHelp => '留空则使用清单合计';

  @override
  String get goalDeadlineLabel => '目标日期';

  @override
  String get goalNoDeadline => '无目标日期';

  @override
  String get goalNoGoalsTitle => '还没有目标';

  @override
  String get goalNoGoalsDesc => '为旅行、数码产品或婚礼创建目标，列出所需物品，看着它一点点完成。';

  @override
  String get goalSaved => '目标已保存';

  @override
  String get deleteGoalTitle => '删除此目标？';

  @override
  String get deleteGoalDesc => '其清单也会一并删除。';

  @override
  String goalFundedOf(String funded, String target) {
    return '$funded / $target';
  }

  @override
  String get goalSavedLabel => '已存';

  @override
  String get goalBoughtLabel => '已购';

  @override
  String get goalRemainingLabel => '还需';

  @override
  String goalPerMonth(String amount) {
    return '每月存 $amount 即可按时达成';
  }

  @override
  String goalDaysLeft(int count) {
    return '剩余天数：$count';
  }

  @override
  String get goalOverdue => '已超过目标日期';

  @override
  String get goalReached => '目标已达成';

  @override
  String get goalUpdateSavings => '更新存款';

  @override
  String get goalSavingsLabel => '已存金额';

  @override
  String get goalChecklist => '清单';

  @override
  String goalChecklistProgress(int done, int total) {
    return '已完成 $done / $total';
  }

  @override
  String get addItem => '添加项目';

  @override
  String get editItem => '编辑项目';

  @override
  String get goalItemTitleLabel => '项目';

  @override
  String get goalItemPriceLabel => '价格（可选）';

  @override
  String get goalItemLinkLabel => '店铺或链接（可选）';

  @override
  String get goalNoItems => '清单还是空的';

  @override
  String get goalItemRequired => '请输入名称';

  @override
  String get sortAdded => '添加顺序';

  @override
  String get sortPendingFirst => '未购买优先';

  @override
  String get sortCheapest => '价格最低';

  @override
  String get sortMostExpensive => '价格最高';

  @override
  String get goalLogExpense => '记为支出';

  @override
  String goalItemBought(String title) {
    return '已将“$title”标记为已购';
  }

  @override
  String get pinGoal => '固定到首页';

  @override
  String get unpinGoal => '从首页取消固定';

  @override
  String get openLink => '打开链接';

  @override
  String get paste => '粘贴';

  @override
  String get netFlowTitle => '净流量';

  @override
  String get netFlowDesc => '收入减支出的累计值';

  @override
  String get netFlowNeedsMoreDays => '添加多于一天的交易即可查看趋势';

  @override
  String get savingsRate => '储蓄率';

  @override
  String get spendingVsPrevious => '支出较上一周期';

  @override
  String get recurringTitle => '周期性交易';

  @override
  String get recurringDesc => '房租、工资、订阅——到期自动记账';

  @override
  String recurringCount(int count) {
    return '生效中：$count';
  }

  @override
  String get addRecurring => '添加周期交易';

  @override
  String get editRecurring => '编辑周期交易';

  @override
  String get recurringNameLabel => '名称（如：房租）';

  @override
  String get recurringNextDateLabel => '下次日期';

  @override
  String get recurringEndDateLabel => '结束';

  @override
  String get recurringNoEnd => '永不';

  @override
  String get recurringAutoPostTitle => '自动添加';

  @override
  String get recurringAutoPostOnDesc => '到期时自动记入交易';

  @override
  String get recurringAutoPostOffDesc => '届时提醒您，可选择记录或跳过';

  @override
  String get recurringSaved => '周期交易已保存';

  @override
  String get deleteRecurringTitle => '删除此周期交易？';

  @override
  String get deleteRecurringDesc => '已添加的交易会保留。';

  @override
  String get recurringEmptyTitle => '还没有周期交易';

  @override
  String get recurringEmptyDesc => '添加一次房租、工资或订阅，之后会按期自动记录。';

  @override
  String get recurringDueNow => '现已到期';

  @override
  String get recurringAllRules => '全部周期交易';

  @override
  String recurringWaitingCount(int count) {
    return '待处理次数：$count';
  }

  @override
  String get recurringRecordNow => '记录';

  @override
  String get recurringRecorded => '交易已记录';

  @override
  String recurringNextOn(String date) {
    return '下次：$date';
  }

  @override
  String get recurringPaused => '已暂停';

  @override
  String recurringDueTitle(String name) {
    return '今日到期：$name';
  }

  @override
  String recurringPostedCount(int count) {
    return '已记录的周期交易：$count';
  }

  @override
  String get periodDaily => '每天';

  @override
  String get selectAccountPrompt => '请选择账户';

  @override
  String get remindersSection => '提醒与周期交易';

  @override
  String get dailyReminderSettingTitle => '每日提醒';

  @override
  String dailyReminderSettingDesc(String time) {
    return '每天 $time';
  }

  @override
  String get dailyReminderOffDesc => '提醒您记录支出';

  @override
  String get dailyReminderTitle => '记录今天的支出';

  @override
  String get dailyReminderBody => '花一点时间添加今天的交易。';

  @override
  String get remindersChannelName => '提醒';

  @override
  String get notificationsDenied => 'Aspends 的通知已关闭。请在系统设置中允许通知以接收提醒。';

  @override
  String get subcategoryOfLabel => '所属上级分类';

  @override
  String get subcategoryNone => '无（顶级分类）';

  @override
  String budgetIncludes(String names) {
    return '包含：$names';
  }

  @override
  String walletCurrencyTitle(String wallet) {
    return '$wallet 的货币';
  }

  @override
  String get walletCurrencyDesc => '此钱包中的金额以该货币输入和显示。';

  @override
  String exchangeRateLabel(String code, String base) {
    return '1 $code 折合 $base';
  }

  @override
  String get exchangeRateHelp => '用于把此钱包计入总额、预算和图表。不会联网获取，可随时更新。';

  @override
  String get exchangeRateInvalid => '请输入大于零的汇率';

  @override
  String get walletCurrencySaved => '钱包货币已更新';

  @override
  String get appColorDefault => '默认';

  @override
  String get adaptiveColorDesc => '使用系统颜色。在 Android 12 及更高版本上会跟随壁纸。';

  @override
  String get netLabel => '净额';

  @override
  String get incomeVsSpendingTitle => '收入与支出';

  @override
  String get spendingByCategoryTitle => '按分类的支出';

  @override
  String get spendingByCategoryDesc => '点按分类可筛选下方的历史记录';

  @override
  String get weekdayTitle => '消费时间分布';

  @override
  String get weekdayDesc => '按星期统计的总支出';

  @override
  String showAll(int count) {
    return '显示全部 $count 项';
  }

  @override
  String get showLess => '收起';

  @override
  String get vsPreviousPeriod => '较上期';

  @override
  String get previousPeriod => '上一周期';

  @override
  String get nextPeriod => '下一周期';

  @override
  String get jumpToCurrent => '回到当前周期';

  @override
  String get aboutRate => '评分';

  @override
  String get aboutShare => '分享';

  @override
  String get aboutSource => '源码';

  @override
  String get aboutSupport => '支持';

  @override
  String aboutShareText(String url) {
    return '我用 Aspends 记录开支——私密、离线且免费：$url';
  }

  @override
  String get aboutVersion => '版本';

  @override
  String get aboutVersionCopied => '已复制版本号';

  @override
  String navTabSemantic(String label) {
    return '$label 标签页';
  }

  @override
  String get pressBackAgainToExit => '再按一次返回键退出';
}
