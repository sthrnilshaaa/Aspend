// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Japanese (`ja`).
class AppLocalizationsJa extends AppLocalizations {
  AppLocalizationsJa([String locale = 'ja']) : super(locale);

  @override
  String get appName => 'Aspends';

  @override
  String get appTagline => '賢い支出をシンプルに。';

  @override
  String get totalBalance => '合計残高';

  @override
  String get income => '所得';

  @override
  String get expense => '費用';

  @override
  String get monthlyBudget => '月次予算';

  @override
  String get transactions => '取引';

  @override
  String get recentTransactions => '最近の取引';

  @override
  String get seeAll => 'すべて見る';

  @override
  String get settings => '設定';

  @override
  String get language => '言語';

  @override
  String get theme => 'テーマ';

  @override
  String get darkMode => 'ダークモード';

  @override
  String get lightMode => 'ライトモード';

  @override
  String get systemDefault => 'システムのデフォルト';

  @override
  String get adaptiveColor => 'アダプティブカラー';

  @override
  String get customColor => 'カスタムカラー';

  @override
  String get backup => 'バックアップと復元';

  @override
  String get export => 'データのエクスポート';

  @override
  String get import => 'データのインポート';

  @override
  String get privacyPolicy => 'プライバシーポリシー';

  @override
  String get telegramSupport => '電報サポート';

  @override
  String get addTransaction => 'トランザクションの追加';

  @override
  String get editTransaction => 'トランザクションの編集';

  @override
  String get deleteTransaction => 'トランザクションの削除';

  @override
  String get amount => '額';

  @override
  String get category => 'カテゴリ';

  @override
  String get account => 'アカウント';

  @override
  String get date => '日付';

  @override
  String get note => '注記 (オプション)';

  @override
  String get save => '保存';

  @override
  String get cancel => 'キャンセル';

  @override
  String get delete => '消去';

  @override
  String get search => 'トランザクションを検索...';

  @override
  String get noTransactions => 'トランザクションが見つかりませんでした';

  @override
  String get voiceInput => '音声入力';

  @override
  String get speechUnavailable => '音声認識は利用できません';

  @override
  String get microPermissionDenied => 'マイクの許可が拒否されました';

  @override
  String get microPermissionTitle => 'マイクへのアクセスが必要です';

  @override
  String get microPermissionDesc =>
      'Aspendsでは、音声コマンドで取引の詳細を入力できるようにするためにマイクへのアクセスが必要です。音声入力はすべて端末上でオフラインで解析され、アップロードや共有は一切行われません。';

  @override
  String get microPermissionGrant => '音声を有効にする';

  @override
  String get appearance => '外観';

  @override
  String get security => '安全';

  @override
  String get autoDetection => '自動トランザクション検出';

  @override
  String get backupExport => 'バックアップとエクスポート';

  @override
  String get dataManagement => 'データ管理';

  @override
  String get budgetingBalance => '予算とバランス';

  @override
  String get customDropdowns => 'カスタムドロップダウン項目';

  @override
  String get appInformation => 'アプリ情報';

  @override
  String get developedBy => 'Sthrnilshaa による ❤️ で開発されました';

  @override
  String get chooseTheme => '好みのテーマを選択してください';

  @override
  String get appLock => 'アプリロック';

  @override
  String get appLockDesc => 'アプリを開くにはデバイス認証が必要です';

  @override
  String get upiId => 'UPI ID';

  @override
  String get upiIdDesc => '送金リクエスト用の UPI ID を設定する';

  @override
  String get upiName => '表示名';

  @override
  String get upiNameDesc => 'オプション: UPI リクエストに表示される名前';

  @override
  String get personUpiIdHelp =>
      'UPIはインドの即時決済ネットワークです(形式: name@bank)。このフィールドはアプリの通貨がインドルピー(₹)の場合のみ表示されます。';

  @override
  String get analytics => '分析';

  @override
  String get people => '人々';

  @override
  String get charts => 'チャート';

  @override
  String get sortBy => '並べ替え';

  @override
  String get holdToRecord => '長押ししてトランザクションを記録する';

  @override
  String get couldNotFindAmount => '金額が見つかりませんでした。試してください: 「食費に 500 を費やしました」';

  @override
  String savedAmount(String amount, String category) {
    return '$category で $amount を節約しました';
  }

  @override
  String logsDeleted(int count) {
    return '$count 個のログが削除されました';
  }

  @override
  String patternsIgnored(int count) {
    return '$count パターンを永久に無視します';
  }

  @override
  String transactionsCount(int count) {
    return '$count 件の取引';
  }

  @override
  String get recheckComplete => '再チェック完了';

  @override
  String get aboutApp => 'アスペンズについて';

  @override
  String get developerDesigner => '開発者＆デザイナー';

  @override
  String get leadDesigner => 'リードデザイナー';

  @override
  String get developer => '開発者';

  @override
  String get supportLegal => 'サポートと法務';

  @override
  String get privacyPolicyDesc => '当社のプライバシーポリシー文書を読む';

  @override
  String get helpSupport => 'ヘルプとサポート';

  @override
  String get telegramSupportDesc => 'Telegram に参加してサポートを受けてください';

  @override
  String get projectInfo => 'プロジェクト情報';

  @override
  String get openSource => 'オープンソース';

  @override
  String get openSourceDesc => 'GitHub で堂々とオープンソース';

  @override
  String get licenses => 'オープンソースライセンス';

  @override
  String get licensesDesc => 'このアプリで使用されているサードパーティライセンスを表示します';

  @override
  String get rateApp => 'レートの上昇';

  @override
  String get rateAppDesc => '5 つ星の評価でサポートしてください';

  @override
  String get couldNotLaunchUrl => 'リンクを開けませんでした';

  @override
  String errorWithDetails(String error) {
    return 'エラー: $error';
  }

  @override
  String get madeWithLove => 'より良い家計管理のために❤️を込めて作りました';

  @override
  String get howAspendWorks => 'アスペンドの仕組み';

  @override
  String get howItWorksTitle1 => '1. インテリジェントな傍受';

  @override
  String get howItWorksDesc1 =>
      '安全でバッテリーが最適化されたバックグラウンド サービスは、SMS および銀行通知の受信を待機します。';

  @override
  String get howItWorksTitle2 => '2.ゼロクラウドローカル解析';

  @override
  String get howItWorksDesc2 =>
      'スマートなオフライン アルゴリズムにより、金額、カテゴリ、販売者が即座に、100% デバイス上で抽出されます。';

  @override
  String get howItWorksTitle3 => '3. オフライン自動回復';

  @override
  String get howItWorksDesc3 =>
      'Aspend を開いたり再開したりするたびに、不在中に見逃した取引の履歴が自動スキャンされます。';

  @override
  String get howItWorksTitle4 => '4.究極のプライバシーロック';

  @override
  String get howItWorksDesc4 =>
      'サーバーも Web リクエストもありません。財務データは、暗号化された Hive ストレージ内でローカルに保護されます。';

  @override
  String get autoDetectionSetup => '自動検出のセットアップ';

  @override
  String get autoDetectionSetupDesc =>
      '取引を自動で検出するには、Aspends に SMS の権限が必要です。通知へのアクセスは任意で、決済アプリの通知も読み取れるようになります。すべて端末内で完全にオフラインで処理され、メッセージがアップロードや共有されることはありません。';

  @override
  String get notificationAccess => '2. 通知へのアクセス (オプション)';

  @override
  String get notificationAccessDesc => '銀行や支払いアプリからの取引アラートを読み取ることができます。';

  @override
  String get smsPermission => '1. SMSの許可';

  @override
  String get smsPermissionDesc => '銀行からのトランザクション SMS の読み取りを有効にします。';

  @override
  String get finishSetup => 'セットアップを完了する';

  @override
  String get grant => '付与';

  @override
  String get appNameShort => 'Aspends';

  @override
  String get splashTagline => 'スマートなお金の管理';

  @override
  String get budget => '予算';

  @override
  String overBudgetBy(String amount) {
    return '⚠️ $amount オーバーしています';
  }

  @override
  String get balanceDetailsTitle => '残高詳細';

  @override
  String get editBalanceTitle => '残高の編集';

  @override
  String get tapHoldToEditBalance => '長押しで残高を編集';

  @override
  String get longPressBalanceCardHint => 'ホーム画面の残高カードを長押ししてください';

  @override
  String get newBalanceLabel => 'ニューバランス';

  @override
  String get viewAll => 'すべて見る';

  @override
  String get searchHint => 'カテゴリまたはメモを検索...';

  @override
  String get emptyWalletTitle => 'あなたの財布は静かです';

  @override
  String get emptyWalletDesc => 'まずトランザクションを手動で追加するか、自動検出を有効にして支出を簡単に追跡します。';

  @override
  String get addPerson => '人物を追加';

  @override
  String get addNewPerson => '新しい人を追加';

  @override
  String get editPerson => '人物の編集';

  @override
  String get addPhoto => '写真を追加';

  @override
  String get personName => '人名';

  @override
  String get youGet => 'あなたが所有する';

  @override
  String get youGive => 'あなたが借りる';

  @override
  String get youWillGet => 'あなたが所有するでしょう';

  @override
  String get youWillGive => 'あなたは借ります';

  @override
  String get noPeopleYet => 'まだ人が追加されていません';

  @override
  String get searchPeople => '人を検索...';

  @override
  String get enterNameHint => '取引を追跡したい人の名前を入力してください';

  @override
  String get updateDetailsHint => 'この人の詳細を更新します';

  @override
  String get expenses => '経費';

  @override
  String get history => '歴史';

  @override
  String get overview => '概要';

  @override
  String get trends => 'トレンド';

  @override
  String get categories => 'カテゴリー';

  @override
  String get noDataFound => 'データレコードが見つかりませんでした';

  @override
  String get appColor => 'アプリの色';

  @override
  String get selectColor => 'カスタムアプリの色を選択してください';

  @override
  String get welcomeTitle => 'アスペンズトラッカーへようこそ';

  @override
  String get welcomeSubtitle => 'あなたのパーソナルファイナンスパートナー';

  @override
  String get welcomeDesc => '収入と支出を追跡し、お金を簡単に管理します。財務目標を常に把握しましょう。';

  @override
  String get smartTrackingTitle => 'スマートなトランザクション追跡';

  @override
  String get smartTrackingSubtitle => '財務を整理する';

  @override
  String get smartTrackingDesc => '取引を分類し、メモを追加し、支出パターンに関する詳細な洞察を取得します。';

  @override
  String get peopleTrackingTitle => '個人間の追跡';

  @override
  String get peopleTrackingSubtitle => '共有経費を管理する';

  @override
  String get peopleTrackingDesc =>
      'あなたが借りているお金、または他人が借りているお金を追跡します。ルームメイト、友人、家族に最適です。';

  @override
  String get analyticsTitle => '美しい分析';

  @override
  String get analyticsSubtitle => 'データを視覚化する';

  @override
  String get analyticsDesc => 'チャートやグラフは、支出習慣や財務傾向を理解するのに役立ちます。';

  @override
  String get offlineTitle => '完全にオフライン';

  @override
  String get offlineSubtitle => 'データは機密性を保ちます';

  @override
  String get offlineDesc =>
      'すべての財務データはデバイス上にローカルに保存されます。インターネットは不要で、完全なプライバシーが保たれます。';

  @override
  String get autoDetectTitle => '自動トランザクション検出';

  @override
  String get autoDetectSubtitle => 'スマートかつ自動化';

  @override
  String get autoDetectDesc =>
      '銀行通知からトランザクションを自動的に検出します。手動入力はもう必要ありません - 取引は即座に記録されます。';

  @override
  String get readyTitle => '始める準備はできていますか?';

  @override
  String get readySubtitle => '旅を始めましょう';

  @override
  String get readyDesc => '準備は完了です!今すぐ家計の追跡を始めて、お金を管理しましょう。';

  @override
  String get introFeaturesLabel => 'できること';

  @override
  String get introCurrencyTitle => '通貨を選択';

  @override
  String get introCurrencySubtitle => 'すべての金額をあなたの通貨で';

  @override
  String get introCurrencyDesc =>
      '普段使っている通貨を選んでください。すべての金額をその通貨で表示します。設定からいつでも変更できます。';

  @override
  String get introCurrencyDetectedLabel => '端末から検出';

  @override
  String get introTrustOffline => '完全にデバイス内で処理';

  @override
  String get introTrustPrivate => 'データはアップロードされません';

  @override
  String get introTrustControl => 'いつでもオフにできます';

  @override
  String get introAutoDetectOffLabel => '自動検出はオフです';

  @override
  String get settingUpApp => 'アプリをセットアップしています...';

  @override
  String get skip => 'スキップ';

  @override
  String get next => '次';

  @override
  String get getStarted => '始めましょう';

  @override
  String get requestMoney => 'お金を要求する';

  @override
  String get requestMoneyTooltip => 'UPI経由で送金をリクエスト';

  @override
  String get generateQr => '支払いQRの生成';

  @override
  String get sortByNameAZ => '名前 (A ～ Z)';

  @override
  String get sortByNameZA => '名前 (Z-A)';

  @override
  String get sortByBalanceHighest => 'バランス（最高）';

  @override
  String get sortByBalanceLowest => '残高（最低）';

  @override
  String get upiIdNotSet => 'この人には UPI ID が設定されていません。編集から追加してください。';

  @override
  String get couldNotFindUpiApp => 'UPI 支払いアプリが見つかりませんでした';

  @override
  String get noTransactionsYet => 'まだ取引はありません';

  @override
  String get addFirstTransaction => 'その人との最初のトランザクションを追加します';

  @override
  String get settleBalance => '残高の決済';

  @override
  String settleBalanceDesc(String amount) {
    return 'これにより、$amount のトランザクションが追加され、残高がゼロになります。続く？';
  }

  @override
  String get settle => '解決する';

  @override
  String get deletePerson => '個人の削除';

  @override
  String deletePersonDesc(String name) {
    return '$name を削除してもよろしいですか?この操作は元に戻すことができません。';
  }

  @override
  String get deleteTransactionDesc => 'このトランザクションを削除してもよろしいですか?';

  @override
  String get update => 'アップデート';

  @override
  String get sortTransactionsBy => 'トランザクションの並べ替え基準';

  @override
  String get sortByDateRecent => '日付 (最近)';

  @override
  String get sortByDateOldest => '日付 (最も古いもの)';

  @override
  String get sortByAmountHighest => '金額（最高額）';

  @override
  String get sortByAmountLowest => '金額（最低額）';

  @override
  String get rangeAll => '全て';

  @override
  String get rangeDay => '日';

  @override
  String get rangeWeek => '週';

  @override
  String get rangeMonth => '月';

  @override
  String get rangeYear => '年';

  @override
  String get topCategory => 'トップカテゴリー';

  @override
  String get noSpending => '支出なし';

  @override
  String get avgDailySpend => '平均毎日の支出';

  @override
  String get perDay => '1日あたり';

  @override
  String get monitoredApps => '監視対象アプリ';

  @override
  String get searchAppsHint => '支払いアプリや銀行アプリを検索...';

  @override
  String get noEligibleApps => '対象となるアプリが見つかりませんでした';

  @override
  String get noAppsMatchSearch => '検索に一致するアプリはありません';

  @override
  String get unknownApp => '不明なアプリ';

  @override
  String errorLoadingApps(String error) {
    return 'アプリの読み込みエラー: $error';
  }

  @override
  String selectedCount(int count) {
    return '$count 個が選択されました';
  }

  @override
  String get ignorePatternsTooltip => 'パターンを無視する';

  @override
  String get deleteSelectedTooltip => '選択したものを削除';

  @override
  String get clearHistoryTitle => '履歴をクリアしますか?';

  @override
  String get clearHistoryDesc => 'これにより、保存されているすべての検出ログが削除されます。';

  @override
  String get clear => 'クリア';

  @override
  String get transactionDetected => 'トランザクションが検出されました';

  @override
  String get notificationLogged => '通知が記録されました';

  @override
  String get patternNotMatched => 'パターンが一致しません';

  @override
  String get notificationDataTitle => '通知データ';

  @override
  String get copiedToClipboard => 'メッセージがクリップボードにコピーされました';

  @override
  String get copy => 'コピー';

  @override
  String get smsMessage => 'SMSメッセージ';

  @override
  String get received => '受け取った';

  @override
  String get paid => '有料';

  @override
  String get listeningHint => 'リスニング...';

  @override
  String get keepSpeaking => '話し続けてください...';

  @override
  String get done => '終わり';

  @override
  String get fullBackupTitle => 'フルバックアップ';

  @override
  String get fullBackupDesc => 'すべてのデータとレシート写真を1つのファイルに保存';

  @override
  String get restoreBackupTitle => 'バックアップを復元';

  @override
  String get restoreBackupDesc => 'バックアップファイルからデータを復元';

  @override
  String get backupCompleted => 'バックアップが完了しました！';

  @override
  String backupFailed(String error) {
    return 'バックアップに失敗しました: $error';
  }

  @override
  String get restoreCompleted => 'データは無事復元されました！';

  @override
  String get restoreFailedCancelled => '復元が失敗したか、キャンセルされました';

  @override
  String restoreFailed(String error) {
    return '復元に失敗しました: $error';
  }

  @override
  String get pdfExported => 'PDF が正常にエクスポートされました。';

  @override
  String pdfExportFailed(String error) {
    return 'PDF のエクスポートに失敗しました: $error';
  }

  @override
  String get peopleExported => '人物データがエクスポートされました!';

  @override
  String peopleExportFailed(String error) {
    return '人物データのエクスポートに失敗しました: $error';
  }

  @override
  String get allDataDeleted => 'すべてのデータが正常に削除されました。';

  @override
  String get introReset => 'イントロリセット成功！';

  @override
  String get selectRestoreMode => '復元モードの選択';

  @override
  String get restoreModeDesc => 'データの復元中に既存のトランザクション レコードを処理する方法を選択します。';

  @override
  String get mergeSkipDuplicates => '重複のマージとスキップ';

  @override
  String get mergeSkipDesc => 'すべての一意の新しいアイテムを維持しながら、重複したエントリを回避します。';

  @override
  String get overwriteConflicts => '上書きと更新の競合';

  @override
  String get overwriteConflictsDesc =>
      '競合が発生した場合に備えて、既存のトランザクション レコードをバックアップ バージョンに置き換えます。';

  @override
  String get exportCsvTitle => 'トランザクションのエクスポート (CSV)';

  @override
  String get exportCsvDesc => 'トランザクションを CSV にエクスポートする';

  @override
  String get exportCsvSuccess => 'エクスポートは正常に完了しました。';

  @override
  String exportCsvFailed(String error) {
    return 'エクスポートに失敗しました: $error';
  }

  @override
  String get exportPeopleTitle => '人物データのエクスポート';

  @override
  String get exportPeopleDesc => '人のトランザクションをバックアップする';

  @override
  String get exportPdfTitle => 'PDFとしてエクスポート';

  @override
  String get exportPdfDesc => 'PDF レポートを生成する';

  @override
  String get biometricNotSupported => 'このデバイスは生体認証に対応していません';

  @override
  String get noBiometricMethods => '利用可能な生体認証方式がありません';

  @override
  String get authenticateReason => 'アプリロックを有効にするには認証してください';

  @override
  String get authFailedAppLockNotEnabled => '認証に失敗しました。アプリロックは有効になりませんでした。';

  @override
  String get appLockEnabledSuccess => 'アプリロックが正常に有効になりました';

  @override
  String get appLockDisabledSuccess => 'アプリロックが正常に無効になりました';

  @override
  String get failedToEnableAppLock => 'アプリロックを有効にできませんでした';

  @override
  String get failedToDisableAppLock => 'アプリロックを無効にできませんでした';

  @override
  String get pickAppColor => 'アプリの色を選択';

  @override
  String get reset => 'リセット';

  @override
  String get selectAction => '選択';

  @override
  String get appColorResetDefault => 'アプリの色をデフォルトにリセットしました！';

  @override
  String get deviceNotSupportBiometricsOrAuth =>
      'このデバイスは生体認証またはデバイス認証に対応していません。';

  @override
  String get appLockEnabledDot => 'アプリロックを有効にしました。';

  @override
  String get appLockDisabledDot => 'アプリロックを無効にしました。';

  @override
  String get cautionToUse => '使用上の注意';

  @override
  String get autoDetectCautionDesc =>
      'この機能は100%完璧ではありませんが、動作する可能性があります。すべてのSMSと通知データは、完全なプライバシーのためにデバイス上で100%ローカルに処理されます。';

  @override
  String get autoDetectSettingSubtitle => '通知から取引を自動的に検出します';

  @override
  String get permissionsRequiredNoAccess =>
      '権限が必要です：通知またはSMSへのアクセスが許可されていません。自動検出を有効にできません。';

  @override
  String get noteNotificationAccessMissing =>
      '注意：通知へのアクセスがありません。SMS検出のみが機能します。';

  @override
  String get noteSmsPermissionMissing => '注意：SMSの権限がありません。通知検出のみが機能します。';

  @override
  String get autoDetectionEnabledExclaim => '自動検出が有効になりました！';

  @override
  String get autoDetectionDisabledExclaim => '自動検出が無効になりました！';

  @override
  String get processRecentDataTitle => '最近のデータを処理';

  @override
  String get processRecentDataSubtitle => '最近の通知から取引をスキャンします';

  @override
  String get recentDataProcessed => '最近のデータが正常に処理されました！';

  @override
  String get errorProcessingData => 'データの処理中にエラーが発生しました';

  @override
  String get testDetectionLogicTitle => '検出ロジックをテスト';

  @override
  String get testDetectionLogicSubtitle => '通知をシミュレートして解析を確認します';

  @override
  String get showDetectionHistoryTitle => '検出履歴を表示';

  @override
  String get showDetectionHistorySubtitle => '検出された取引の詳細ログを表示します';

  @override
  String get autoDeleteUndetectedTitle => '未検出の履歴を自動削除';

  @override
  String get autoDeleteUndetectedSubtitle => '未検出の項目を12時間後に削除します';

  @override
  String get detectionKeywordsTitle => '検出キーワード';

  @override
  String get detectionKeywordsSubtitle => '自動検出のきっかけとなる単語';

  @override
  String get detectionKeywordsSheetDesc =>
      'これらの単語や短いフレーズは、受信した銀行メッセージと照合され、収入(緑)と支出(赤)の取引を自動的に検出します。キーワードをタップすると編集または削除できます。';

  @override
  String get keywordsInYourLanguage => 'あなたの言語';

  @override
  String get keywordsEnglishSection => '英語';

  @override
  String get keywordsOtherSection => 'その他';

  @override
  String get noKeywordsYet => 'まだキーワードがありません';

  @override
  String get addKeywordTitle => 'キーワードを追加';

  @override
  String get keywordHint => '例: 入金、または「お金を受け取った」のような短いフレーズ';

  @override
  String get editKeywordTitle => 'キーワードを編集';

  @override
  String get removeKeyword => 'キーワードを削除';

  @override
  String get testParserDiagnosticTitle => 'パーサー診断テスト';

  @override
  String get testParserDiagnosticDesc =>
      'サンプルの通知メッセージを入力して、パーサーがどのように処理するかを確認してください。';

  @override
  String get pasteNotificationHint => 'ここに通知テキストを貼り付けてください...';

  @override
  String get statusBalanceSync => '残高同期';

  @override
  String get statusNoActionDetected => 'アクションは検出されませんでした';

  @override
  String get transactionType => '種類';

  @override
  String get resultLabelMerchant => '販売店';

  @override
  String get resultLabelBank => '銀行';

  @override
  String get balanceLabel => '残高';

  @override
  String get resultLabelConfidence => '信頼度';

  @override
  String get unknown => '不明';

  @override
  String get general => '一般';

  @override
  String get notAvailable => '該当なし';

  @override
  String get close => '閉じる';

  @override
  String get parseText => 'テキストを解析';

  @override
  String get deleteAllDataTitle => 'すべてのデータを削除';

  @override
  String get deleteAllDataWarningSubtitle => '⚠️ この操作は元に戻せません';

  @override
  String get resetIntroTitle => 'イントロをリセット';

  @override
  String get resetIntroSubtitle => 'イントロ画面を再度表示します';

  @override
  String get incomeCategories => '収入カテゴリー';

  @override
  String get incomeCategoriesDesc => '収入のカテゴリーを管理します';

  @override
  String get expenseCategories => '支出カテゴリー';

  @override
  String get expenseCategoriesDesc => '支出のカテゴリーを管理します';

  @override
  String get accountsTitle => 'アカウント';

  @override
  String get accountsDesc => 'アカウントを管理します';

  @override
  String get enterNamePlaceholder => '名前を入力...';

  @override
  String get aboutAppSubtitle => '開発者、プライバシー、サポートなど';

  @override
  String get setMonthlySpendingLimit => '月々の支出上限を設定します';

  @override
  String get joinPreviousMonthBalanceTitle => '前月の残高を合算する';

  @override
  String get joinPreviousMonthBalanceDesc => '現在の合計に前月の残高を含めます';

  @override
  String get setMonthlyBudgetTitle => '月間予算を設定';

  @override
  String get budgetAmountLabel => '予算金額';

  @override
  String get budgetUpdated => '予算を更新しました！';

  @override
  String get confirmDeleteTitle => '削除の確認';

  @override
  String get confirmDeleteAllDesc =>
      'すべての取引を削除し、残高をリセットしてもよろしいですか？この操作は元に戻せません。';

  @override
  String get deleteAllButton => 'すべて削除';

  @override
  String get failedDeleteAllData => 'すべてのデータを削除できませんでした。もう一度お試しください。';

  @override
  String get resetIntroConfirmDesc =>
      'これにより、次回アプリを開いたときに再びイントロ画面が表示されます。データは変更されません。';

  @override
  String editFieldTitle(String field) {
    return '$fieldを編集';
  }

  @override
  String enterFieldHint(String field) {
    return '$fieldを入力';
  }

  @override
  String statusLabel(String status) {
    return 'ステータス: $status';
  }

  @override
  String manageItemsTitle(String type) {
    return '$typeを管理';
  }

  @override
  String noItemsFound(String type) {
    return '$typeが見つかりません。';
  }

  @override
  String addItemButton(String type) {
    return '$typeを追加';
  }

  @override
  String editItemTitle(String type) {
    return '$typeを編集';
  }

  @override
  String itemNameLabel(String type) {
    return '$type名';
  }

  @override
  String get chooseIconLabel => 'アイコンを選択';

  @override
  String monthlyLimitSubtitle(String budget) {
    return '月間上限: $budget';
  }

  @override
  String failedResetIntro(String error) {
    return 'イントロをリセットできませんでした。もう一度お試しください。\\n$error';
  }

  @override
  String get failedUpdateAutoDetection => '自動検出を更新できませんでした';

  @override
  String get actionCannotBeUndone => 'この操作は元に戻せません。';

  @override
  String deleteTransactionsCountTitle(int count) {
    return '$count件の取引を削除しますか？';
  }

  @override
  String deletedTransactionsCount(int count) {
    return '$count件の取引を削除しました';
  }

  @override
  String get transactionHistoryTitle => '取引履歴';

  @override
  String get upiIdMissingTitle => 'UPI IDがありません';

  @override
  String get upiIdMissingDesc => 'QRコードで送金をリクエストするには、設定でUPI IDを設定してください。';

  @override
  String get openSettings => '設定を開く';

  @override
  String get recipientFallback => '受取人';

  @override
  String get paymentLinkCopied => '支払いリンクをコピーしました！';

  @override
  String get linkButton => 'リンク';

  @override
  String get shareQr => 'QRを共有';

  @override
  String get upiPaymentLinkSubject => 'UPI支払いリンク';

  @override
  String requestingFrom(String name) {
    return '$nameにリクエスト中';
  }

  @override
  String upiIdColonValue(String id) {
    return 'UPI ID: $id';
  }

  @override
  String failedShareQr(String error) {
    return 'QR画像を共有できませんでした: $error';
  }

  @override
  String payViaUpiQrFor(String name) {
    return '$nameへのUPI QRでの支払い';
  }

  @override
  String get pleaseSelectPerson => '人物を選択してください';

  @override
  String get amountInInr => '金額（INR）';

  @override
  String get currency => '通貨';

  @override
  String get selectCurrency => '通貨を選択';

  @override
  String get searchCurrency => '通貨を検索';

  @override
  String get autoDetectCurrency => '通貨を自動検出';

  @override
  String get autoDetectCurrencyDesc => 'デバイスの地域に自動的に合わせます';

  @override
  String get popularCurrencies => '人気';

  @override
  String get allCurrencies => 'すべての通貨';

  @override
  String get noCurrencyFound => '通貨が見つかりません';

  @override
  String get requiredField => '必須';

  @override
  String get quickCategories => 'クイックカテゴリー';

  @override
  String get saveToPerson => '人物に保存';

  @override
  String get noPeopleCreateHint => 'まだ人物が追加されていません。「People」セクションで人物を作成してください。';

  @override
  String get selectPersonLabel => '人物を選択';

  @override
  String get selectCategoryTitle => 'カテゴリーを選択';

  @override
  String get updateTransactionButton => '取引を更新';

  @override
  String get saveTransactionButton => '取引を保存';

  @override
  String linkedToRecord(String name) {
    return '$nameの記録にリンクしました';
  }

  @override
  String selectItemTitle(String type) {
    return '$typeを選択';
  }

  @override
  String get personSingular => '人物';

  @override
  String get error => 'エラー';

  @override
  String get retry => '再試行';

  @override
  String get setupFailedRetry => 'セットアップを完了できませんでした。もう一度お試しください。';

  @override
  String get backButton => '戻る';

  @override
  String get voiceInputExampleHint => '「夕食に500円使った」のように話してください';

  @override
  String get autoDetectionEnabledSuccess => '自動検出が正常に有効になりました！';

  @override
  String openingRequestQrFor(String name) {
    return '$nameのリクエストQRを開いています';
  }

  @override
  String get add => '追加';

  @override
  String get uncategorized => '未分類';

  @override
  String get timeLabel => '時刻';

  @override
  String get statusColumnLabel => 'ステータス';

  @override
  String get completedLabel => '完了';

  @override
  String get notes => 'メモ';

  @override
  String get serviceLabel => 'サービス';

  @override
  String get refIdLabel => '参照ID';

  @override
  String get detectedViaLabel => '検出元';

  @override
  String get attachmentsLabel => '添付ファイル';

  @override
  String get originalLogLabel => '元のログ';

  @override
  String get noNoteProvided => 'メモはありません';

  @override
  String get tapToUnlock => 'タップしてロック解除';

  @override
  String get addPeopleEmptyDesc => '人物を追加して取引を記録しましょう';

  @override
  String get noPeopleMatchSearch => '検索に一致する人はいません';

  @override
  String get okay => 'OK';

  @override
  String get confirm => '確認';

  @override
  String get ok => 'OK';

  @override
  String get unexpectedErrorOccurred => '予期しないエラーが発生しました';

  @override
  String get autoDetectionActive => '自動検出が有効';

  @override
  String get unknownSource => '不明な送信元';

  @override
  String get noMessageContentAvailable => 'メッセージ内容がありません';

  @override
  String get addManually => '手動で追加';

  @override
  String get detectedAsIncome => '収入として検出されました';

  @override
  String get detectedAsExpense => '支出として検出されました';

  @override
  String sourceColonValue(String source) {
    return '送信元: $source';
  }

  @override
  String get sourceNotification => '通知';

  @override
  String get sourceSms => 'SMS';

  @override
  String get sourceRecheckHistory => '履歴の再チェック';

  @override
  String get sourceManualAddHistory => '手動追加（履歴から）';

  @override
  String get recentLabel => '最近';

  @override
  String get oldestLabel => '最も古い';

  @override
  String get highestLabel => '最高';

  @override
  String get lowestLabel => '最低';

  @override
  String get glassBlurEffectsTitle => 'グラスブラー効果';

  @override
  String get glassBlurEffectsSubtitle =>
      'ガラスパネルやダイアログに柔らかなぼかし効果を追加します。処理能力を多く使用するため、古いデバイスではオフにするとスムーズに動作します。';

  @override
  String get tourBalanceCardTitle => '残高';

  @override
  String get tourBalanceCardDesc => 'タップすると収入と支出の詳細を表示。長押しで開始残高を編集できます。';

  @override
  String get tourAddIncomeTitle => '収入を追加';

  @override
  String get tourAddIncomeDesc => '受け取ったお金を記録します。';

  @override
  String get tourMicTitle => '音声で記録';

  @override
  String get tourMicDesc => '長押しして金額と用途を話し、指を離すと自動で保存されます。';

  @override
  String get tourAddExpenseTitle => '支出を追加';

  @override
  String get tourAddExpenseDesc => '使ったお金を記録します。';

  @override
  String get tourAddPersonTitle => '人を追加';

  @override
  String get tourAddPersonDesc => 'お互いの貸し借りを記録して管理します。';

  @override
  String get tourPersonCardTitle => 'その人の帳簿を開く';

  @override
  String get tourPersonCardDesc => 'カードをタップすると、この人とのすべての履歴を確認して精算できます。';

  @override
  String get tourPayNowTitle => '精算する';

  @override
  String get tourPayNowDesc => '借りている分をUPIで直接支払います。';

  @override
  String get tourEditPersonTitle => '人を編集';

  @override
  String get tourEditPersonDesc => '名前や写真を変更します。';

  @override
  String get tourDeletePersonTitle => '注意：長押しで削除されます';

  @override
  String get tourDeletePersonDesc =>
      'このヘッダーを長押しすると、この人と履歴が完全に削除されます。先に確認が表示されます。';

  @override
  String get tourDeleteTxTitle => '長押しで削除';

  @override
  String get tourDeleteTxDesc => '取引をタップすると編集、長押しすると削除できます。';

  @override
  String get replayTipsTitle => 'ヒントをもう一度表示';

  @override
  String get replayTipsSubtitle => 'すべての画面のガイドツアーをもう一度再生します。';

  @override
  String get replayTipsDone => '次にこれらの画面を開いたときに、ヒントが再び表示されます。';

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
  String get importSmsTitle => 'SMSからインポート';

  @override
  String get importSmsSubtitle => 'SMS受信箱から過去の取引を探します';

  @override
  String get importRangeAllTitle => 'すべてのメッセージ';

  @override
  String get importRangeAllDesc => 'SMS受信箱全体をスキャンします';

  @override
  String get importRangeDateTitle => '日付を指定';

  @override
  String get importRangeDateDesc => '指定した日付から今日までスキャンします';

  @override
  String get importPickDateHelp => 'この日付以降のメッセージをインポート';

  @override
  String get importScanning => 'メッセージをスキャン中…';

  @override
  String get importNothingFound => '新しい取引は見つかりませんでした';

  @override
  String get importNothingFoundDesc => 'この期間に自動検出に一致するメッセージがないか、すでに履歴に存在します。';

  @override
  String get importPermissionTitle => 'SMSへのアクセスが必要です';

  @override
  String get importPermissionDesc =>
      'Aspendsが銀行や決済のメッセージを見つけられるよう、SMSへのアクセスを許可してください。';

  @override
  String importFoundCount(int count) {
    return '$count件見つかりました';
  }

  @override
  String get importSelectAll => 'すべて選択';

  @override
  String get importDeselectAll => 'すべて選択解除';

  @override
  String importConfirmButton(int count) {
    return '選択した$count件をインポート';
  }

  @override
  String importDone(int count) {
    return 'インポート完了：$count件を追加しました';
  }

  @override
  String get tourWalletsTitle => 'アカウント';

  @override
  String get tourWalletsDesc =>
      'スワイプして各アカウントの残高を確認できます。下の一覧もそのアカウントに絞り込まれます。カードを長押しで名前変更・削除、最後のカードでアカウントを追加します。';

  @override
  String get tourDetectionTitle => '自動検出';

  @override
  String get tourDetectionDesc => '銀行のSMSや支払い通知は自動で記録されます。タップして検出内容を確認できます。';

  @override
  String get tourSearchTitle => '検索とフィルター';

  @override
  String get tourSearchDesc => '取引を検索するか、フィルターボタンでカテゴリやアカウントごとに並べ替え・絞り込みできます。';

  @override
  String get tourHomeTxTitle => '取引の詳細';

  @override
  String get tourHomeTxDesc => '取引をタップすると詳細が開き、編集や削除ができます。';

  @override
  String get tourPeopleSearchTitle => '検索と並べ替え';

  @override
  String get tourPeopleSearchDesc => '名前で人を検索するか、フィルターボタンで名前や残高順に並べ替えます。';

  @override
  String get tourPersonSummaryTitle => 'どちらが借りているか';

  @override
  String get tourPersonSummaryDesc => '相手があなたに借りているか、あなたが借りているかと、現在の合計を表示します。';

  @override
  String get tourRequestMoneyTitle => '支払いを依頼';

  @override
  String get tourRequestMoneyDesc => 'UPIのQRコードを表示して、その場で支払ってもらえます。';

  @override
  String get tourPersonSortTitle => '履歴を並べ替え';

  @override
  String get tourPersonSortDesc => '新しい順、古い順、金額の高い順・低い順で取引を並べ替えます。';

  @override
  String get tourPersonActionsTitle => '追加と精算';

  @override
  String get tourPersonActionsDesc =>
      '相手の借りが増えたら＋、自分の借りが増えたら－をタップ。「残高の決済」で合計をゼロにします。';

  @override
  String get tourChartsRangeTitle => '期間を選択';

  @override
  String get tourChartsRangeDesc => 'すべて・日・週・月・年を切り替えると、下の内容がすべて連動します。';

  @override
  String get tourChartsStatsTitle => '収入と支出';

  @override
  String get tourChartsStatsDesc => 'どちらかのカードをタップすると、合計の内訳の取引を確認できます。';

  @override
  String get tourChartsTabsTitle => 'グラフを見てみよう';

  @override
  String get tourChartsTabsDesc => 'バーに触れると数値を確認でき、下のカテゴリをタップすると履歴を絞り込めます。';

  @override
  String get tourSettingsSearchTitle => '設定を検索';

  @override
  String get tourSettingsSearchDesc => '入力すると、目的の設定にすぐ移動できます。';

  @override
  String get tourSettingsDetectionTitle => '自動検出';

  @override
  String get tourSettingsDetectionDesc =>
      '銀行のSMSや通知からの自動検出をオンにします。データはすべて端末内に保存されます。';

  @override
  String get tourSettingsBackupTitle => 'データをバックアップ';

  @override
  String get tourSettingsBackupDesc =>
      'アカウントもサーバーもないため、ここで完全バックアップを作成してデータを守りましょう。';

  @override
  String get tourSettingsReplayTitle => 'ヒントをもう一度見る';

  @override
  String get tourSettingsReplayDesc => 'いつでもここをタップして、すべてのツアーをもう一度見られます。';

  @override
  String get budgets => '予算';

  @override
  String get categoryBudgets => 'カテゴリ別予算';

  @override
  String get categoryBudgetsDesc => 'カテゴリごとに支出の上限を設定';

  @override
  String categoryBudgetsCount(int count) {
    return '有効な予算: $count';
  }

  @override
  String get addBudget => '予算を追加';

  @override
  String get editBudget => '予算を編集';

  @override
  String get periodWeekly => '毎週';

  @override
  String get periodMonthly => '毎月';

  @override
  String get periodYearly => '毎年';

  @override
  String budgetSpentOf(String spent, String limit) {
    return '$spent / $limit';
  }

  @override
  String budgetLeft(String amount) {
    return '残り $amount';
  }

  @override
  String budgetDaysLeft(int count) {
    return 'この期間の残り日数: $count';
  }

  @override
  String budgetDailyAllowance(String amount) {
    return '1日あたり $amount 使えます';
  }

  @override
  String get budgetNoBudgetsTitle => 'カテゴリ別予算はまだありません';

  @override
  String get budgetNoBudgetsDesc => 'カテゴリに上限を設定すると、使うたびに残額を確認できます。';

  @override
  String get budgetDuplicate => 'このカテゴリにはその期間の予算がすでにあります';

  @override
  String get budgetSaved => '予算を保存しました';

  @override
  String get deleteBudgetTitle => 'この予算を削除しますか？';

  @override
  String get deleteBudgetDesc => '取引には影響しません。';

  @override
  String get selectCategoryPrompt => 'カテゴリを選択してください';

  @override
  String get budgetBiggestExpenses => '大きな支出';

  @override
  String get budgetNoSpendingYet => 'この期間の支出はまだありません';

  @override
  String get backupProtectTitle => 'このバックアップを保護しますか？';

  @override
  String get backupProtectDesc =>
      'パスワードを設定するとバックアップファイルを暗号化できます。空欄のままならパスワードなしで保存します。忘れたパスワードは復元できません。';

  @override
  String get backupPasswordOptionalLabel => 'パスワード（任意）';

  @override
  String get backupPasswordRepeatLabel => 'パスワードを再入力';

  @override
  String get backupPasswordMismatch => 'パスワードが一致しません';

  @override
  String get backupPasswordTooShort => '8文字以上で入力してください';

  @override
  String get backupCreateAction => 'バックアップを作成';

  @override
  String get backupPasswordNeededTitle => 'バックアップのパスワード';

  @override
  String get backupPasswordNeededDesc => 'このバックアップはパスワードで保護されています。';

  @override
  String get backupPasswordWrong => 'そのパスワードではバックアップを開けませんでした';

  @override
  String get passwordLabel => 'パスワード';

  @override
  String get restoreAction => '復元';

  @override
  String get goals => '目標';

  @override
  String get goalsDesc => '目的に向けて貯め、買ったものにチェック';

  @override
  String goalsCount(int count) {
    return '目標: $count';
  }

  @override
  String get addGoal => '目標を追加';

  @override
  String get editGoal => '目標を編集';

  @override
  String get goalTitleLabel => '何のための目標ですか？';

  @override
  String get goalTargetLabel => '目標金額（任意）';

  @override
  String get goalTargetHelp => '空欄にするとチェックリストの合計を使います';

  @override
  String get goalDeadlineLabel => '目標日';

  @override
  String get goalNoDeadline => '目標日なし';

  @override
  String get goalNoGoalsTitle => '目標はまだありません';

  @override
  String get goalNoGoalsDesc =>
      '旅行やガジェット、結婚式などの目標を作り、必要なものをリストにして進み具合を確認しましょう。';

  @override
  String get goalSaved => '目標を保存しました';

  @override
  String get deleteGoalTitle => 'この目標を削除しますか？';

  @override
  String get deleteGoalDesc => 'チェックリストも削除されます。';

  @override
  String goalFundedOf(String funded, String target) {
    return '$funded / $target';
  }

  @override
  String get goalSavedLabel => '貯めた額';

  @override
  String get goalBoughtLabel => '購入済み';

  @override
  String get goalRemainingLabel => '残り';

  @override
  String goalPerMonth(String amount) {
    return '期日に間に合わせるには毎月 $amount を貯めましょう';
  }

  @override
  String goalDaysLeft(int count) {
    return '残り日数: $count';
  }

  @override
  String get goalOverdue => '目標日を過ぎています';

  @override
  String get goalReached => '目標達成';

  @override
  String get goalUpdateSavings => '貯めた額を更新';

  @override
  String get goalSavingsLabel => '貯めた金額';

  @override
  String get goalChecklist => 'チェックリスト';

  @override
  String goalChecklistProgress(int done, int total) {
    return '$done / $total 完了';
  }

  @override
  String get addItem => '項目を追加';

  @override
  String get editItem => '項目を編集';

  @override
  String get goalItemTitleLabel => '項目';

  @override
  String get goalItemPriceLabel => '価格（任意）';

  @override
  String get goalItemLinkLabel => 'お店またはリンク（任意）';

  @override
  String get goalNoItems => 'チェックリストはまだ空です';

  @override
  String get goalItemRequired => '名前を入力してください';

  @override
  String get sortAdded => '追加順';

  @override
  String get sortPendingFirst => '未購入を先に';

  @override
  String get sortCheapest => '安い順';

  @override
  String get sortMostExpensive => '高い順';

  @override
  String get goalLogExpense => '支出として追加';

  @override
  String goalItemBought(String title) {
    return '「$title」を購入済みにしました';
  }

  @override
  String get pinGoal => 'ホームに固定';

  @override
  String get unpinGoal => 'ホームの固定を解除';

  @override
  String get openLink => 'リンクを開く';

  @override
  String get paste => '貼り付け';

  @override
  String get netFlowTitle => '収支の推移';

  @override
  String get netFlowDesc => '収入から支出を引いた累計';

  @override
  String get netFlowNeedsMoreDays => '推移を見るには2日以上の取引を追加してください';

  @override
  String get savingsRate => '貯蓄率';

  @override
  String get spendingVsPrevious => '前期間比の支出';

  @override
  String get recurringTitle => '定期的な取引';

  @override
  String get recurringDesc => '家賃・給与・サブスクを予定どおり自動で記録';

  @override
  String recurringCount(int count) {
    return '有効: $count';
  }

  @override
  String get addRecurring => '定期取引を追加';

  @override
  String get editRecurring => '定期取引を編集';

  @override
  String get recurringNameLabel => '名前（例：家賃）';

  @override
  String get recurringNextDateLabel => '次回の日付';

  @override
  String get recurringEndDateLabel => '終了';

  @override
  String get recurringNoEnd => 'なし';

  @override
  String get recurringAutoPostTitle => '自動で追加';

  @override
  String get recurringAutoPostOnDesc => '日付になると取引に記録されます';

  @override
  String get recurringAutoPostOffDesc => '通知が届き、記録するかスキップするか選べます';

  @override
  String get recurringSaved => '定期取引を保存しました';

  @override
  String get deleteRecurringTitle => 'この定期取引を削除しますか？';

  @override
  String get deleteRecurringDesc => 'すでに追加された取引は残ります。';

  @override
  String get recurringEmptyTitle => '定期取引はまだありません';

  @override
  String get recurringEmptyDesc => '家賃・給与・サブスクを一度追加すれば、予定どおり記録され続けます。';

  @override
  String get recurringDueNow => '期限到来';

  @override
  String get recurringAllRules => 'すべての定期取引';

  @override
  String recurringWaitingCount(int count) {
    return '未処理の回数: $count';
  }

  @override
  String get recurringRecordNow => '記録';

  @override
  String get recurringRecorded => '取引を記録しました';

  @override
  String recurringNextOn(String date) {
    return '次回: $date';
  }

  @override
  String get recurringPaused => '一時停止中';

  @override
  String recurringDueTitle(String name) {
    return '本日期限: $name';
  }

  @override
  String recurringPostedCount(int count) {
    return '記録した定期取引: $count';
  }

  @override
  String get periodDaily => '毎日';

  @override
  String get selectAccountPrompt => 'アカウントを選択してください';

  @override
  String get remindersSection => 'リマインダーと定期取引';

  @override
  String get dailyReminderSettingTitle => '毎日のリマインダー';

  @override
  String dailyReminderSettingDesc(String time) {
    return '毎日 $time';
  }

  @override
  String get dailyReminderOffDesc => '支出の記録を促す通知を受け取る';

  @override
  String get dailyReminderTitle => '今日の支出を記録しましょう';

  @override
  String get dailyReminderBody => '今日の取引を追加する時間をとりましょう。';

  @override
  String get remindersChannelName => 'リマインダー';

  @override
  String get notificationsDenied =>
      'Aspends の通知がオフになっています。リマインダーを受け取るにはシステム設定で許可してください。';

  @override
  String get subcategoryOfLabel => '親カテゴリ';

  @override
  String get subcategoryNone => 'なし（最上位）';

  @override
  String budgetIncludes(String names) {
    return '含まれるカテゴリ: $names';
  }

  @override
  String walletCurrencyTitle(String wallet) {
    return '$wallet の通貨';
  }

  @override
  String get walletCurrencyDesc => 'このウォレットの金額はこの通貨で入力・表示されます。';

  @override
  String exchangeRateLabel(String code, String base) {
    return '1 $code あたりの $base';
  }

  @override
  String get exchangeRateHelp =>
      'このウォレットを合計・予算・グラフに含めるために使います。オンラインでは取得しないので、いつでも更新できます。';

  @override
  String get exchangeRateInvalid => '0 より大きいレートを入力してください';

  @override
  String get walletCurrencySaved => 'ウォレットの通貨を更新しました';

  @override
  String get appColorDefault => 'デフォルト';

  @override
  String get adaptiveColorDesc => 'システムの色を使用します。Android 12 以降では壁紙に合わせた色になります。';

  @override
  String get netLabel => '収支';

  @override
  String get incomeVsSpendingTitle => '収入と支出';

  @override
  String get spendingByCategoryTitle => 'カテゴリ別の支出';

  @override
  String get spendingByCategoryDesc => 'カテゴリをタップすると下の履歴を絞り込めます';

  @override
  String get weekdayTitle => '支出の多い曜日';

  @override
  String get weekdayDesc => '曜日ごとの支出合計';

  @override
  String showAll(int count) {
    return '$count 件すべて表示';
  }

  @override
  String get showLess => '折りたたむ';

  @override
  String get vsPreviousPeriod => '前期間比';

  @override
  String get previousPeriod => '前の期間';

  @override
  String get nextPeriod => '次の期間';

  @override
  String get jumpToCurrent => '現在の期間へ';

  @override
  String get aboutRate => '評価';

  @override
  String get aboutShare => '共有';

  @override
  String get aboutSource => 'ソース';

  @override
  String get aboutSupport => 'サポート';

  @override
  String aboutShareText(String url) {
    return 'Aspends で支出を管理しています。プライベートでオフライン、しかも無料: $url';
  }

  @override
  String get aboutVersion => 'バージョン';

  @override
  String get aboutVersionCopied => 'バージョンをコピーしました';

  @override
  String navTabSemantic(String label) {
    return '$label タブ';
  }

  @override
  String get pressBackAgainToExit => 'もう一度戻るを押すと終了します';
}
