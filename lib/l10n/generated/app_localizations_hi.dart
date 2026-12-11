// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Hindi (`hi`).
class AppLocalizationsHi extends AppLocalizations {
  AppLocalizationsHi([String locale = 'hi']) : super(locale);

  @override
  String get appName => 'Aspends';

  @override
  String get appTagline => 'स्मार्ट खर्च, सरलीकृत।';

  @override
  String get totalBalance => 'कुल शेष';

  @override
  String get income => 'आय';

  @override
  String get expense => 'व्यय';

  @override
  String get monthlyBudget => 'मासिक बजट';

  @override
  String get transactions => 'लेनदेन';

  @override
  String get recentTransactions => 'हाल के लेनदेन';

  @override
  String get seeAll => 'सभी देखें';

  @override
  String get settings => 'सेटिंग्स';

  @override
  String get language => 'भाषा';

  @override
  String get theme => 'विषय';

  @override
  String get darkMode => 'डार्क मोड';

  @override
  String get lightMode => 'लाइट मोड';

  @override
  String get systemDefault => 'प्रणालीगत चूक';

  @override
  String get adaptiveColor => 'अनुकूली रंग';

  @override
  String get customColor => 'कस्टम रंग';

  @override
  String get backup => 'बैकअप और पुनर्स्थापना';

  @override
  String get export => 'डेटा निर्यात करें';

  @override
  String get import => 'डेटा आयात करें';

  @override
  String get privacyPolicy => 'गोपनीयता नीति';

  @override
  String get telegramSupport => 'टेलीग्राम समर्थन';

  @override
  String get addTransaction => 'लेन-देन जोड़ें';

  @override
  String get editTransaction => 'लेन-देन संपादित करें';

  @override
  String get deleteTransaction => 'लेन-देन हटाएँ';

  @override
  String get amount => 'मात्रा';

  @override
  String get category => 'वर्ग';

  @override
  String get account => 'खाता';

  @override
  String get date => 'तारीख';

  @override
  String get note => 'नोट (वैकल्पिक)';

  @override
  String get save => 'बचाना';

  @override
  String get cancel => 'रद्द करना';

  @override
  String get delete => 'मिटाना';

  @override
  String get search => 'लेनदेन खोजें...';

  @override
  String get noTransactions => 'कोई परिणाम नहीं मिले';

  @override
  String get voiceInput => 'ध्वनि इनपुट';

  @override
  String get speechUnavailable => 'वाक् पहचान अनुपलब्ध';

  @override
  String get microPermissionDenied => 'माइक्रोफ़ोन की अनुमति अस्वीकृत';

  @override
  String get microPermissionTitle => 'माइक्रोफ़ोन एक्सेस आवश्यक है';

  @override
  String get microPermissionDesc =>
      'Aspends को आपको वॉइस कमांड के ज़रिए लेन-देन का विवरण दर्ज करने देने के लिए माइक्रोफ़ोन एक्सेस की आवश्यकता है। आपकी वॉइस इनपुट पूरी तरह से आपके डिवाइस पर ऑफ़लाइन प्रोसेस की जाती है और इन्हें कभी भी अपलोड या साझा नहीं किया जाता।';

  @override
  String get microPermissionGrant => 'वॉइस सक्षम करें';

  @override
  String get appearance => 'उपस्थिति';

  @override
  String get security => 'सुरक्षा';

  @override
  String get autoDetection => 'ऑटो लेनदेन का पता लगाना';

  @override
  String get backupExport => 'बैकअप और निर्यात';

  @override
  String get dataManagement => 'डेटा प्रबंधन';

  @override
  String get budgetingBalance => 'बजट और संतुलन';

  @override
  String get customDropdowns => 'कस्टम ड्रॉपडाउन आइटम';

  @override
  String get appInformation => 'ऐप की जानकारी';

  @override
  String get developedBy => 'Sthrnilshaa द्वारा ❤️ के साथ विकसित किया गया';

  @override
  String get chooseTheme => 'अपनी पसंदीदा थीम चुनें';

  @override
  String get appLock => 'ऐप लॉक';

  @override
  String get appLockDesc => 'ऐप खोलने के लिए डिवाइस प्रमाणीकरण की आवश्यकता है';

  @override
  String get upiId => 'यूपीआई आईडी';

  @override
  String get upiIdDesc => 'धन अनुरोधों के लिए अपनी UPI आईडी सेट करें';

  @override
  String get upiName => 'प्रदर्शित होने वाला नाम';

  @override
  String get upiNameDesc => 'वैकल्पिक: UPI अनुरोध में दिखाया गया नाम';

  @override
  String get personUpiIdHelp =>
      'UPI भारत का तुरंत भुगतान नेटवर्क है (फ़ॉर्मैट: name@bank)। यह फ़ील्ड तभी दिखता है जब आपकी ऐप मुद्रा भारतीय रुपया (₹) हो।';

  @override
  String get analytics => 'एनालिटिक्स';

  @override
  String get people => 'लोग';

  @override
  String get charts => 'चार्ट';

  @override
  String get sortBy => 'इसके अनुसार क्रमबद्ध करें';

  @override
  String get holdToRecord => 'लेन-देन रिकॉर्ड करने के लिए होल्ड करें';

  @override
  String get couldNotFindAmount =>
      'राशि नहीं मिल सकी. आज़माएँ: \'भोजन पर 500 खर्च किए\'';

  @override
  String savedAmount(String amount, String category) {
    return '$amount को $category के लिए सहेजा गया';
  }

  @override
  String logsDeleted(int count) {
    return '$count लॉग हटा दिए गए';
  }

  @override
  String patternsIgnored(int count) {
    return '$count पैटर्न को स्थायी रूप से अनदेखा कर दिया गया';
  }

  @override
  String transactionsCount(int count) {
    return '$count लेनदेन';
  }

  @override
  String get recheckComplete => 'पुन: जाँच पूर्ण करें';

  @override
  String get aboutApp => 'Aspendes के बारे में';

  @override
  String get developerDesigner => 'डेवलपर एवं डिज़ाइनर';

  @override
  String get leadDesigner => 'लीड डिज़ाइनर';

  @override
  String get developer => 'डेवलपर';

  @override
  String get supportLegal => 'समर्थन एवं कानूनी';

  @override
  String get privacyPolicyDesc => 'हमारा गोपनीयता नीति दस्तावेज़ पढ़ें';

  @override
  String get helpSupport => 'सहायता एवं सहायता';

  @override
  String get telegramSupportDesc => 'सहायता के लिए हमारे टेलीग्राम से जुड़ें';

  @override
  String get projectInfo => 'परियोजना की जानकारी';

  @override
  String get openSource => 'खुला स्त्रोत';

  @override
  String get openSourceDesc => 'GitHub पर गर्व से खुला स्रोत';

  @override
  String get licenses => 'ओपन सोर्स लाइसेंस';

  @override
  String get licensesDesc =>
      'इस ऐप में इस्तेमाल किए गए थर्ड-पार्टी लाइसेंस देखें';

  @override
  String get rateApp => 'दर निर्भर करती है';

  @override
  String get rateAppDesc => '5-स्टार रेटिंग के साथ हमारा समर्थन करें';

  @override
  String get couldNotLaunchUrl => 'लिंक नहीं खोला जा सका';

  @override
  String errorWithDetails(String error) {
    return 'त्रुटि: $error';
  }

  @override
  String get madeWithLove => 'बेहतर वित्त के लिए ❤️ से बनाया गया';

  @override
  String get howAspendWorks => 'एस्पेंड कैसे काम करता है';

  @override
  String get howItWorksTitle1 => '1. बुद्धिमान अवरोधन';

  @override
  String get howItWorksDesc1 =>
      'एक सुरक्षित, बैटरी-अनुकूलित पृष्ठभूमि सेवा आने वाले एसएमएस और बैंकिंग सूचनाओं को सुनती है।';

  @override
  String get howItWorksTitle2 => '2. जीरो-क्लाउड स्थानीय पार्सिंग';

  @override
  String get howItWorksDesc2 =>
      'स्मार्ट ऑफ़लाइन एल्गोरिदम आपके डिवाइस पर रकम, श्रेणियां और व्यापारियों को तुरंत निकालता है—100%।';

  @override
  String get howItWorksTitle3 => '3. ऑफलाइन ऑटो-रिकवरी';

  @override
  String get howItWorksDesc3 =>
      'हर बार जब आप एस्पेंड खोलते हैं या फिर से शुरू करते हैं, तो यह आपकी अनुपस्थिति के दौरान छूटे हुए लेनदेन के इतिहास को स्वचालित रूप से स्कैन करता है।';

  @override
  String get howItWorksTitle4 => '4. अल्टीमेट प्राइवेसी लॉक';

  @override
  String get howItWorksDesc4 =>
      'कोई सर्वर नहीं, कोई वेब अनुरोध नहीं। आपका वित्तीय डेटा एन्क्रिप्टेड हाइव स्टोरेज के अंदर स्थानीय रूप से सुरक्षित है।';

  @override
  String get autoDetectionSetup => 'ऑटो-डिटेक्शन सेटअप';

  @override
  String get autoDetectionSetupDesc =>
      'लेन-देन अपने आप पहचानने के लिए Aspends को एसएमएस अनुमति चाहिए। नोटिफ़िकेशन एक्सेस वैकल्पिक है और इससे पेमेंट ऐप्स के अलर्ट भी पकड़े जाते हैं। सब कुछ आपके डिवाइस पर, पूरी तरह ऑफ़लाइन पढ़ा जाता है — आपके संदेश कभी अपलोड या साझा नहीं किए जाते।';

  @override
  String get notificationAccess => '2. अधिसूचना पहुंच (वैकल्पिक)';

  @override
  String get notificationAccessDesc =>
      'हमें बैंक और भुगतान ऐप्स से लेनदेन अलर्ट पढ़ने की अनुमति देता है।';

  @override
  String get smsPermission => '1. एसएमएस अनुमति';

  @override
  String get smsPermissionDesc =>
      'आपके बैंक से लेनदेन एसएमएस पढ़ने में सक्षम बनाता है।';

  @override
  String get finishSetup => 'सेटअप समाप्त करें';

  @override
  String get grant => 'अनुदान';

  @override
  String get appNameShort => 'Aspends';

  @override
  String get splashTagline => 'स्मार्ट मनी मैनेजमेंट';

  @override
  String get budget => 'बजट';

  @override
  String overBudgetBy(String amount) {
    return '⚠️ $amount अधिक खर्च हो गया';
  }

  @override
  String get balanceDetailsTitle => 'शेष विवरण';

  @override
  String get editBalanceTitle => 'संतुलन संपादित करें';

  @override
  String get tapHoldToEditBalance => 'बैलेंस संपादित करने के लिए दबाकर रखें';

  @override
  String get longPressBalanceCardHint =>
      'होम स्क्रीन पर बैलेंस कार्ड को देर तक दबाएं';

  @override
  String get newBalanceLabel => 'नया शेष';

  @override
  String get viewAll => 'सभी को देखें';

  @override
  String get searchHint => 'श्रेणियाँ या नोट्स खोजें...';

  @override
  String get emptyWalletTitle => 'आपका बटुआ शांत है';

  @override
  String get emptyWalletDesc =>
      'लेन-देन को मैन्युअल रूप से जोड़कर प्रारंभ करें या अपने खर्च को आसानी से ट्रैक करने के लिए ऑटो-डिटेक्शन सक्षम करें।';

  @override
  String get addPerson => 'व्यक्ति जोड़ें';

  @override
  String get addNewPerson => 'नया व्यक्ति जोड़ें';

  @override
  String get editPerson => 'व्यक्ति संपादित करें';

  @override
  String get addPhoto => 'तस्वीर जोड़ो';

  @override
  String get personName => 'व्यक्ति का नाम';

  @override
  String get youGet => 'आपका अपना';

  @override
  String get youGive => 'आप उधार लें';

  @override
  String get youWillGet => 'आपका स्वामित्व होगा';

  @override
  String get youWillGive => 'आप उधार लेंगे';

  @override
  String get noPeopleYet => 'अभी तक कोई व्यक्ति नहीं जोड़ा गया';

  @override
  String get searchPeople => 'लोगों को खोजें...';

  @override
  String get enterNameHint =>
      'उस व्यक्ति का नाम दर्ज करें जिसके साथ आप लेनदेन ट्रैक करना चाहते हैं';

  @override
  String get updateDetailsHint => 'इस व्यक्ति का विवरण अपडेट करें';

  @override
  String get expenses => 'खर्च';

  @override
  String get history => 'इतिहास';

  @override
  String get overview => 'सिंहावलोकन';

  @override
  String get trends => 'प्रवृत्तियों';

  @override
  String get categories => 'श्रेणियाँ';

  @override
  String get noDataFound => 'कोई डेटा रिकॉर्ड नहीं मिला';

  @override
  String get appColor => 'ऐप का रंग';

  @override
  String get selectColor => 'एक कस्टम ऐप रंग चुनें';

  @override
  String get welcomeTitle => 'एस्पेंड्स ट्रैकर में आपका स्वागत है';

  @override
  String get welcomeSubtitle => 'आपका व्यक्तिगत वित्त साथी';

  @override
  String get welcomeDesc =>
      'अपनी आय, खर्चों पर नज़र रखें और आसानी से अपने पैसे का प्रबंधन करें। अपने वित्तीय लक्ष्यों के शीर्ष पर रहें.';

  @override
  String get smartTrackingTitle => 'स्मार्ट लेनदेन ट्रैकिंग';

  @override
  String get smartTrackingSubtitle => 'अपने वित्त को व्यवस्थित करें';

  @override
  String get smartTrackingDesc =>
      'लेन-देन को वर्गीकृत करें, नोट्स जोड़ें और अपने खर्च पैटर्न के बारे में विस्तृत जानकारी प्राप्त करें।';

  @override
  String get peopleTrackingTitle => 'व्यक्ति-से-व्यक्ति ट्रैकिंग';

  @override
  String get peopleTrackingSubtitle => 'साझा खर्चों का प्रबंधन करें';

  @override
  String get peopleTrackingDesc =>
      'उन पैसों का पता लगाएं जो आप पर बकाया हैं या दूसरों पर बकाया हैं। रूममेट्स, दोस्तों और परिवार के लिए बिल्कुल सही।';

  @override
  String get analyticsTitle => 'सुंदर विश्लेषण';

  @override
  String get analyticsSubtitle => 'अपना डेटा विज़ुअलाइज़ करें';

  @override
  String get analyticsDesc =>
      'चार्ट और ग्राफ़ आपकी खर्च करने की आदतों और वित्तीय रुझानों को समझने में आपकी मदद करते हैं।';

  @override
  String get offlineTitle => 'पूर्णतः ऑफ़लाइन';

  @override
  String get offlineSubtitle => 'आपका डेटा निजी रहता है';

  @override
  String get offlineDesc =>
      'आपका सारा वित्तीय डेटा आपके डिवाइस पर स्थानीय रूप से संग्रहीत है। इंटरनेट की आवश्यकता नहीं, पूर्ण गोपनीयता।';

  @override
  String get autoDetectTitle => 'ऑटो लेनदेन का पता लगाना';

  @override
  String get autoDetectSubtitle => 'स्मार्ट एवं स्वचालित';

  @override
  String get autoDetectDesc =>
      'बैंकिंग सूचनाओं से स्वचालित रूप से लेनदेन का पता लगाएं। कोई और मैन्युअल प्रविष्टि नहीं - आपके लेनदेन तुरंत कैप्चर किए जाते हैं!';

  @override
  String get readyTitle => 'शुरू करने के लिए तैयार हैं?';

  @override
  String get readySubtitle => 'आइए अपनी यात्रा शुरू करें';

  @override
  String get readyDesc =>
      'तुम सब सेट हो! अपने वित्त पर नज़र रखना शुरू करें और आज ही अपने पैसे पर नियंत्रण रखें।';

  @override
  String get introFeaturesLabel => 'आप क्या कर सकते हैं';

  @override
  String get introCurrencyTitle => 'अपनी मुद्रा चुनें';

  @override
  String get introCurrencySubtitle => 'हर राशि, आपकी मुद्रा में';

  @override
  String get introCurrencyDesc =>
      'वह मुद्रा चुनें जिसका आप रोज़ उपयोग करते हैं। हम हर राशि उसी अनुसार दिखाएंगे — आप इसे कभी भी सेटिंग्स में बदल सकते हैं।';

  @override
  String get introCurrencyDetectedLabel => 'आपके डिवाइस से पहचानी गई';

  @override
  String get introTrustOffline => '100% डिवाइस पर';

  @override
  String get introTrustPrivate => 'कुछ भी कभी अपलोड नहीं होता';

  @override
  String get introTrustControl => 'कभी भी बंद करें';

  @override
  String get introAutoDetectOffLabel => 'ऑटो-डिटेक्शन बंद है';

  @override
  String get settingUpApp => 'आपका ऐप सेट किया जा रहा है...';

  @override
  String get skip => 'छोडना';

  @override
  String get next => 'अगला';

  @override
  String get getStarted => 'शुरू हो जाओ';

  @override
  String get requestMoney => 'पैसे का अनुरोध';

  @override
  String get requestMoneyTooltip => 'UPI के ज़रिए पैसे मांगें';

  @override
  String get generateQr => 'भुगतान क्यूआर उत्पन्न करें';

  @override
  String get sortByNameAZ => 'नाम (ए-जेड)';

  @override
  String get sortByNameZA => 'नाम (जेड-ए)';

  @override
  String get sortByBalanceHighest => 'शेष (उच्चतम)';

  @override
  String get sortByBalanceLowest => 'शेष (न्यूनतम)';

  @override
  String get upiIdNotSet =>
      'इस व्यक्ति के लिए UPI आईडी सेट नहीं है. कृपया इसे संपादन से जोड़ें.';

  @override
  String get couldNotFindUpiApp => 'UPI भुगतान ऐप नहीं मिल सका';

  @override
  String get noTransactionsYet => 'अभी तक कोई लेन-देन नहीं';

  @override
  String get addFirstTransaction =>
      'उस व्यक्ति के साथ अपना पहला लेन-देन जोड़ें';

  @override
  String get settleBalance => 'संतुलन व्यवस्थित करें';

  @override
  String settleBalanceDesc(String amount) {
    return 'इससे शेष राशि को शून्य पर लाने के लिए $amount का लेनदेन जोड़ा जाएगा। जारी रखना?';
  }

  @override
  String get settle => 'निपटारा करना';

  @override
  String get deletePerson => 'व्यक्ति हटाएं';

  @override
  String deletePersonDesc(String name) {
    return 'क्या आप वाकई $name को हटाना चाहते हैं? इस एक्शन को वापस नहीं किया जा सकता।';
  }

  @override
  String get deleteTransactionDesc =>
      'क्या आप वाकई इस लेन-देन को हटाना चाहते हैं?';

  @override
  String get update => 'अद्यतन';

  @override
  String get sortTransactionsBy => 'लेनदेन को इसके अनुसार क्रमबद्ध करें';

  @override
  String get sortByDateRecent => 'दिनांक (हाल का)';

  @override
  String get sortByDateOldest => 'दिनांक (सबसे पुराना)';

  @override
  String get sortByAmountHighest => 'राशि (उच्चतम)';

  @override
  String get sortByAmountLowest => 'राशि (न्यूनतम)';

  @override
  String get rangeAll => 'सभी';

  @override
  String get rangeDay => 'दिन';

  @override
  String get rangeWeek => 'सप्ताह';

  @override
  String get rangeMonth => 'महीना';

  @override
  String get rangeYear => 'वर्ष';

  @override
  String get topCategory => 'शीर्ष श्रेणी';

  @override
  String get noSpending => 'कोई खर्च नहीं';

  @override
  String get avgDailySpend => 'औसत दैनिक खर्च';

  @override
  String get perDay => 'प्रति दिन';

  @override
  String get monitoredApps => 'मॉनिटर किए गए ऐप्स';

  @override
  String get searchAppsHint => 'भुगतान या बैंकिंग ऐप्स खोजें...';

  @override
  String get noEligibleApps => 'कोई योग्य ऐप्स नहीं मिला';

  @override
  String get noAppsMatchSearch => 'कोई भी ऐप्स आपकी खोज से मेल नहीं खाता';

  @override
  String get unknownApp => 'अज्ञात ऐप';

  @override
  String errorLoadingApps(String error) {
    return 'ऐप्स लोड करने में त्रुटि: $error';
  }

  @override
  String selectedCount(int count) {
    return '$count चयनित';
  }

  @override
  String get ignorePatternsTooltip => 'पैटर्न पर ध्यान न दें';

  @override
  String get deleteSelectedTooltip => 'चयनित को हटाओ';

  @override
  String get clearHistoryTitle => 'इतिहास मिटा दें?';

  @override
  String get clearHistoryDesc =>
      'इससे सभी सहेजे गए डिटेक्शन लॉग हटा दिए जाएंगे.';

  @override
  String get clear => 'स्पष्ट';

  @override
  String get transactionDetected => 'लेन-देन का पता चला';

  @override
  String get notificationLogged => 'अधिसूचना लॉग की गई';

  @override
  String get patternNotMatched => 'पैटर्न मेल नहीं खाता';

  @override
  String get notificationDataTitle => 'अधिसूचना डेटा';

  @override
  String get copiedToClipboard => 'संदेश क्लिपबोर्ड पर कॉपी किया गया';

  @override
  String get copy => 'कॉपी';

  @override
  String get smsMessage => 'एसएमएस संदेश';

  @override
  String get received => 'प्राप्त';

  @override
  String get paid => 'चुकाया गया';

  @override
  String get listeningHint => 'सुनना...';

  @override
  String get keepSpeaking => 'बोलते रहो...';

  @override
  String get done => 'हो गया';

  @override
  String get fullBackupTitle => 'पूर्ण बैकअप';

  @override
  String get fullBackupDesc =>
      'सारा डेटा और रसीद की तस्वीरें एक फ़ाइल में सहेजें';

  @override
  String get restoreBackupTitle => 'बैकअप पुनर्स्थापित करें';

  @override
  String get restoreBackupDesc => 'बैकअप फ़ाइल से अपना डेटा पुनर्स्थापित करें';

  @override
  String get backupCompleted => 'बैकअप पूरा हुआ!';

  @override
  String backupFailed(String error) {
    return 'बैकअप विफल: $error';
  }

  @override
  String get restoreCompleted => 'डेटा सफलतापूर्वक बहाल हो गया!';

  @override
  String get restoreFailedCancelled => 'पुनर्स्थापना विफल या रद्द कर दी गई';

  @override
  String restoreFailed(String error) {
    return 'पुनर्स्थापना विफल: $error';
  }

  @override
  String get pdfExported => 'पीडीएफ सफलतापूर्वक निर्यात किया गया!';

  @override
  String pdfExportFailed(String error) {
    return 'पीडीएफ निर्यात विफल: $error';
  }

  @override
  String get peopleExported => 'लोगों का डेटा निर्यात किया गया!';

  @override
  String peopleExportFailed(String error) {
    return 'लोगों का डेटा निर्यात विफल: $error';
  }

  @override
  String get allDataDeleted => 'सारा डेटा सफलतापूर्वक हटा दिया गया!';

  @override
  String get introReset => 'परिचय रीसेट सफलतापूर्वक!';

  @override
  String get selectRestoreMode => 'पुनर्स्थापना मोड का चयन करें';

  @override
  String get restoreModeDesc =>
      'डेटा पुनर्स्थापना के दौरान मौजूदा लेनदेन रिकॉर्ड को संभालने का तरीका चुनें।';

  @override
  String get mergeSkipDuplicates => 'डुप्लिकेट को मर्ज करें और छोड़ें';

  @override
  String get mergeSkipDesc =>
      'सभी अद्वितीय नई वस्तुओं को रखते हुए डुप्लिकेट प्रविष्टियों से बचें।';

  @override
  String get overwriteConflicts => 'विरोधों को अधिलेखित एवं अद्यतन करें';

  @override
  String get overwriteConflictsDesc =>
      'टकराव की स्थिति में मौजूदा लेनदेन रिकॉर्ड को बैकअप संस्करणों से बदलें।';

  @override
  String get exportCsvTitle => 'निर्यात लेनदेन (सीएसवी)';

  @override
  String get exportCsvDesc => 'अपने लेनदेन को सीएसवी में निर्यात करें';

  @override
  String get exportCsvSuccess => 'निर्यात सफलतापूर्वक पूरा हुआ!';

  @override
  String exportCsvFailed(String error) {
    return 'निर्यात विफल: $error';
  }

  @override
  String get exportPeopleTitle => 'लोगों का डेटा निर्यात करें';

  @override
  String get exportPeopleDesc => 'बैकअप लोगों के लेनदेन';

  @override
  String get exportPdfTitle => 'पीडीएफ के रूप में निर्यात करें';

  @override
  String get exportPdfDesc => 'पीडीएफ रिपोर्ट तैयार करें';

  @override
  String get biometricNotSupported =>
      'इस डिवाइस पर बायोमेट्रिक प्रमाणीकरण समर्थित नहीं है';

  @override
  String get noBiometricMethods =>
      'कोई बायोमेट्रिक प्रमाणीकरण विधि उपलब्ध नहीं है';

  @override
  String get authenticateReason => 'ऐप लॉक सक्षम करने के लिए प्रमाणित करें';

  @override
  String get authFailedAppLockNotEnabled =>
      'प्रमाणीकरण विफल रहा। ऐप लॉक सक्षम नहीं हुआ।';

  @override
  String get appLockEnabledSuccess => 'ऐप लॉक सफलतापूर्वक सक्षम किया गया';

  @override
  String get appLockDisabledSuccess => 'ऐप लॉक सफलतापूर्वक अक्षम किया गया';

  @override
  String get failedToEnableAppLock => 'ऐप लॉक सक्षम करने में विफल';

  @override
  String get failedToDisableAppLock => 'ऐप लॉक अक्षम करने में विफल';

  @override
  String get pickAppColor => 'ऐप का रंग चुनें';

  @override
  String get reset => 'रीसेट करें';

  @override
  String get selectAction => 'चुनें';

  @override
  String get appColorResetDefault => 'ऐप का रंग डिफ़ॉल्ट पर रीसेट कर दिया गया!';

  @override
  String get deviceNotSupportBiometricsOrAuth =>
      'डिवाइस बायोमेट्रिक्स या डिवाइस प्रमाणीकरण का समर्थन नहीं करता।';

  @override
  String get appLockEnabledDot => 'ऐप लॉक सक्षम किया गया।';

  @override
  String get appLockDisabledDot => 'ऐप लॉक अक्षम किया गया।';

  @override
  String get cautionToUse => 'उपयोग में सावधानी बरतें';

  @override
  String get autoDetectCautionDesc =>
      'यह सुविधा 100% सटीक नहीं है लेकिन काम कर सकती है। पूर्ण गोपनीयता के लिए सभी SMS और नोटिफिकेशन डेटा पूरी तरह से आपके डिवाइस पर स्थानीय रूप से प्रोसेस किया जाता है।';

  @override
  String get autoDetectSettingSubtitle =>
      'नोटिफिकेशन से लेन-देन स्वचालित रूप से पहचानें';

  @override
  String get permissionsRequiredNoAccess =>
      'अनुमतियाँ आवश्यक हैं: कोई नोटिफिकेशन या SMS एक्सेस नहीं दी गई। ऑटो-डिटेक्शन सक्षम नहीं किया जा सकता।';

  @override
  String get noteNotificationAccessMissing =>
      'नोट: नोटिफिकेशन एक्सेस गायब है। केवल SMS डिटेक्शन काम करेगा।';

  @override
  String get noteSmsPermissionMissing =>
      'नोट: SMS अनुमति गायब है। केवल नोटिफिकेशन डिटेक्शन काम करेगा।';

  @override
  String get autoDetectionEnabledExclaim => 'ऑटो-डिटेक्शन सक्षम किया गया!';

  @override
  String get autoDetectionDisabledExclaim => 'ऑटो-डिटेक्शन अक्षम किया गया!';

  @override
  String get processRecentDataTitle => 'हाल का डेटा प्रोसेस करें';

  @override
  String get processRecentDataSubtitle =>
      'लेन-देन के लिए हाल की नोटिफिकेशन स्कैन करें';

  @override
  String get recentDataProcessed => 'हाल का डेटा सफलतापूर्वक प्रोसेस किया गया!';

  @override
  String get errorProcessingData => 'डेटा प्रोसेस करने में त्रुटि';

  @override
  String get testDetectionLogicTitle => 'डिटेक्शन लॉजिक परखें';

  @override
  String get testDetectionLogicSubtitle =>
      'पार्सिंग जांचने के लिए एक नोटिफिकेशन सिम्युलेट करें';

  @override
  String get showDetectionHistoryTitle => 'डिटेक्शन इतिहास दिखाएं';

  @override
  String get showDetectionHistorySubtitle =>
      'पहचानी गई लेन-देन के विस्तृत लॉग देखें';

  @override
  String get autoDeleteUndetectedTitle => 'अनडिटेक्टेड इतिहास स्वतः हटाएं';

  @override
  String get autoDeleteUndetectedSubtitle =>
      '12 घंटे बाद अनडिटेक्टेड आइटम हटाएं';

  @override
  String get detectionKeywordsTitle => 'डिटेक्शन कीवर्ड';

  @override
  String get detectionKeywordsSubtitle =>
      'वे शब्द जो ऑटो-डिटेक्शन को ट्रिगर करते हैं';

  @override
  String get detectionKeywordsSheetDesc =>
      'ये शब्द या छोटे वाक्यांश आने वाले बैंक संदेशों से मिलाए जाते हैं ताकि आय (हरा) और खर्च (लाल) लेनदेन को स्वचालित रूप से पहचाना जा सके। किसी भी कीवर्ड को संपादित या हटाने के लिए उस पर टैप करें।';

  @override
  String get keywordsInYourLanguage => 'आपकी भाषा में';

  @override
  String get keywordsEnglishSection => 'अंग्रेज़ी';

  @override
  String get keywordsOtherSection => 'अन्य';

  @override
  String get noKeywordsYet => 'अभी तक कोई कीवर्ड नहीं';

  @override
  String get addKeywordTitle => 'कीवर्ड जोड़ें';

  @override
  String get keywordHint =>
      'जैसे: जमा हुआ, या \'पैसा मिला\' जैसा छोटा वाक्यांश';

  @override
  String get editKeywordTitle => 'कीवर्ड संपादित करें';

  @override
  String get removeKeyword => 'कीवर्ड हटाएं';

  @override
  String get testParserDiagnosticTitle => 'पार्सर डायग्नोस्टिक टेस्ट';

  @override
  String get testParserDiagnosticDesc =>
      'यह देखने के लिए एक नमूना नोटिफिकेशन संदेश दर्ज करें कि हमारा पार्सर इसे कैसे संभालता है।';

  @override
  String get pasteNotificationHint => 'यहां नोटिफिकेशन टेक्स्ट पेस्ट करें...';

  @override
  String get statusBalanceSync => 'बैलेंस सिंक';

  @override
  String get statusNoActionDetected => 'कोई कार्रवाई नहीं पाई गई';

  @override
  String get transactionType => 'प्रकार';

  @override
  String get resultLabelMerchant => 'व्यापारी';

  @override
  String get resultLabelBank => 'बैंक';

  @override
  String get balanceLabel => 'बैलेंस';

  @override
  String get resultLabelConfidence => 'विश्वसनीयता';

  @override
  String get unknown => 'अज्ञात';

  @override
  String get general => 'सामान्य';

  @override
  String get notAvailable => 'उपलब्ध नहीं';

  @override
  String get close => 'बंद करें';

  @override
  String get parseText => 'टेक्स्ट पार्स करें';

  @override
  String get deleteAllDataTitle => 'सभी डेटा हटाएं';

  @override
  String get deleteAllDataWarningSubtitle =>
      '⚠️ इस कार्रवाई को पूर्ववत नहीं किया जा सकता';

  @override
  String get resetIntroTitle => 'इंट्रो रीसेट करें';

  @override
  String get resetIntroSubtitle => 'इंट्रो स्क्रीन फिर से दिखाएं';

  @override
  String get incomeCategories => 'आय श्रेणियाँ';

  @override
  String get incomeCategoriesDesc => 'आय के लिए श्रेणियाँ प्रबंधित करें';

  @override
  String get expenseCategories => 'व्यय श्रेणियाँ';

  @override
  String get expenseCategoriesDesc => 'व्यय के लिए श्रेणियाँ प्रबंधित करें';

  @override
  String get accountsTitle => 'खाते';

  @override
  String get accountsDesc => 'अपने खातों को प्रबंधित करें';

  @override
  String get enterNamePlaceholder => 'नाम दर्ज करें...';

  @override
  String get aboutAppSubtitle => 'डेवलपर, गोपनीयता, सहायता और अधिक';

  @override
  String get setMonthlySpendingLimit => 'मासिक खर्च की सीमा निर्धारित करें';

  @override
  String get joinPreviousMonthBalanceTitle => 'पिछले महीने का बैलेंस जोड़ें';

  @override
  String get joinPreviousMonthBalanceDesc =>
      'वर्तमान कुल में पिछले महीने का बैलेंस शामिल करें';

  @override
  String get setMonthlyBudgetTitle => 'मासिक बजट निर्धारित करें';

  @override
  String get budgetAmountLabel => 'बजट राशि';

  @override
  String get budgetUpdated => 'बजट अपडेट किया गया!';

  @override
  String get confirmDeleteTitle => 'हटाने की पुष्टि करें';

  @override
  String get confirmDeleteAllDesc =>
      'क्या आप वाकई सभी लेन-देन हटाना और अपना बैलेंस रीसेट करना चाहते हैं? इस कार्रवाई को पूर्ववत नहीं किया जा सकता।';

  @override
  String get deleteAllButton => 'सभी हटाएं';

  @override
  String get failedDeleteAllData =>
      'सभी डेटा हटाने में विफल। कृपया पुनः प्रयास करें।';

  @override
  String get resetIntroConfirmDesc =>
      'इससे अगली बार ऐप खोलने पर इंट्रो स्क्रीन फिर से दिखेंगी। आपका डेटा अपरिवर्तित रहेगा।';

  @override
  String editFieldTitle(String field) {
    return '$field संपादित करें';
  }

  @override
  String enterFieldHint(String field) {
    return '$field दर्ज करें';
  }

  @override
  String statusLabel(String status) {
    return 'स्थिति: $status';
  }

  @override
  String manageItemsTitle(String type) {
    return '$type प्रबंधित करें';
  }

  @override
  String noItemsFound(String type) {
    return 'कोई $type नहीं मिला।';
  }

  @override
  String addItemButton(String type) {
    return '$type जोड़ें';
  }

  @override
  String editItemTitle(String type) {
    return '$type संपादित करें';
  }

  @override
  String itemNameLabel(String type) {
    return '$type नाम';
  }

  @override
  String get chooseIconLabel => 'आइकन चुनें';

  @override
  String monthlyLimitSubtitle(String budget) {
    return 'मासिक सीमा: $budget';
  }

  @override
  String failedResetIntro(String error) {
    return 'इंट्रो रीसेट करने में विफल। कृपया पुनः प्रयास करें।\\n$error';
  }

  @override
  String get failedUpdateAutoDetection => 'ऑटो-डिटेक्शन अपडेट करने में विफल';

  @override
  String get actionCannotBeUndone =>
      'इस कार्रवाई को पूर्ववत नहीं किया जा सकता।';

  @override
  String deleteTransactionsCountTitle(int count) {
    return '$count लेन-देन हटाएं?';
  }

  @override
  String deletedTransactionsCount(int count) {
    return '$count लेन-देन हटाए गए';
  }

  @override
  String get transactionHistoryTitle => 'लेन-देन इतिहास';

  @override
  String get upiIdMissingTitle => 'UPI ID गायब है';

  @override
  String get upiIdMissingDesc =>
      'QR कोड के ज़रिए पैसे मांगने के लिए कृपया सेटिंग्स में अपनी UPI ID सेट करें।';

  @override
  String get openSettings => 'सेटिंग्स खोलें';

  @override
  String get recipientFallback => 'प्राप्तकर्ता';

  @override
  String get paymentLinkCopied => 'भुगतान लिंक कॉपी हो गया!';

  @override
  String get linkButton => 'लिंक';

  @override
  String get shareQr => 'QR शेयर करें';

  @override
  String get upiPaymentLinkSubject => 'UPI भुगतान लिंक';

  @override
  String requestingFrom(String name) {
    return '$name से अनुरोध किया जा रहा है';
  }

  @override
  String upiIdColonValue(String id) {
    return 'यूपीआई आईडी: $id';
  }

  @override
  String failedShareQr(String error) {
    return 'QR छवि साझा करने में विफल: $error';
  }

  @override
  String payViaUpiQrFor(String name) {
    return '$name के लिए UPI QR से भुगतान करें';
  }

  @override
  String get pleaseSelectPerson => 'कृपया एक व्यक्ति चुनें';

  @override
  String get amountInInr => 'राशि (INR में)';

  @override
  String get currency => 'मुद्रा';

  @override
  String get selectCurrency => 'मुद्रा चुनें';

  @override
  String get searchCurrency => 'मुद्रा खोजें';

  @override
  String get autoDetectCurrency => 'मुद्रा स्वतः पहचानें';

  @override
  String get autoDetectCurrencyDesc =>
      'आपके डिवाइस के क्षेत्र के अनुसार स्वतः सेट करें';

  @override
  String get popularCurrencies => 'लोकप्रिय';

  @override
  String get allCurrencies => 'सभी मुद्राएं';

  @override
  String get noCurrencyFound => 'कोई मुद्रा नहीं मिली';

  @override
  String get requiredField => 'आवश्यक';

  @override
  String get quickCategories => 'त्वरित श्रेणियाँ';

  @override
  String get saveToPerson => 'व्यक्ति में सहेजें';

  @override
  String get noPeopleCreateHint =>
      'अभी तक कोई व्यक्ति नहीं जोड़ा गया। लोग अनुभाग में व्यक्ति बनाएं।';

  @override
  String get selectPersonLabel => 'व्यक्ति चुनें';

  @override
  String get selectCategoryTitle => 'श्रेणी चुनें';

  @override
  String get updateTransactionButton => 'लेन-देन अपडेट करें';

  @override
  String get saveTransactionButton => 'लेन-देन सहेजें';

  @override
  String linkedToRecord(String name) {
    return '$name के रिकॉर्ड से जोड़ा गया';
  }

  @override
  String selectItemTitle(String type) {
    return '$type चुनें';
  }

  @override
  String get personSingular => 'व्यक्ति';

  @override
  String get error => 'त्रुटि';

  @override
  String get retry => 'पुनः प्रयास करें';

  @override
  String get setupFailedRetry =>
      'सेटअप पूरा करने में विफल। कृपया पुनः प्रयास करें।';

  @override
  String get backButton => 'वापस';

  @override
  String get voiceInputExampleHint =>
      'कुछ ऐसा कहें जैसे \'डिनर पर 500 खर्च किए\'';

  @override
  String get autoDetectionEnabledSuccess =>
      'ऑटो-डिटेक्शन सफलतापूर्वक सक्षम किया गया!';

  @override
  String openingRequestQrFor(String name) {
    return '$name के लिए अनुरोध QR खोला जा रहा है';
  }

  @override
  String get add => 'जोड़ें';

  @override
  String get uncategorized => 'अवर्गीकृत';

  @override
  String get timeLabel => 'समय';

  @override
  String get statusColumnLabel => 'स्थिति';

  @override
  String get completedLabel => 'पूर्ण';

  @override
  String get notes => 'टिप्पणियाँ';

  @override
  String get serviceLabel => 'सेवा';

  @override
  String get refIdLabel => 'संदर्भ आईडी';

  @override
  String get detectedViaLabel => 'इसके ज़रिए पहचाना गया';

  @override
  String get attachmentsLabel => 'अनुलग्नक';

  @override
  String get originalLogLabel => 'मूल लॉग';

  @override
  String get noNoteProvided => 'कोई टिप्पणी नहीं दी गई';

  @override
  String get tapToUnlock => 'अनलॉक करने के लिए टैप करें';

  @override
  String get addPeopleEmptyDesc =>
      'उनके साथ लेन-देन ट्रैक करने के लिए लोगों को जोड़ें';

  @override
  String get noPeopleMatchSearch => 'कोई भी व्यक्ति आपकी खोज से मेल नहीं खाता';

  @override
  String get okay => 'ठीक है';

  @override
  String get confirm => 'पुष्टि करें';

  @override
  String get ok => 'ठीक है';

  @override
  String get unexpectedErrorOccurred => 'एक अप्रत्याशित त्रुटि हुई';

  @override
  String get autoDetectionActive => 'ऑटो-डिटेक्शन सक्रिय है';

  @override
  String get unknownSource => 'अज्ञात स्रोत';

  @override
  String get noMessageContentAvailable => 'कोई संदेश सामग्री उपलब्ध नहीं है';

  @override
  String get addManually => 'मैन्युअल रूप से जोड़ें';

  @override
  String get detectedAsIncome => 'आय के रूप में पहचाना गया';

  @override
  String get detectedAsExpense => 'व्यय के रूप में पहचाना गया';

  @override
  String sourceColonValue(String source) {
    return 'स्रोत: $source';
  }

  @override
  String get sourceNotification => 'सूचना';

  @override
  String get sourceSms => 'एसएमएस';

  @override
  String get sourceRecheckHistory => 'पुनः जांचा गया इतिहास';

  @override
  String get sourceManualAddHistory => 'मैन्युअल जोड़ (इतिहास से)';

  @override
  String get recentLabel => 'हाल का';

  @override
  String get oldestLabel => 'सबसे पुराना';

  @override
  String get highestLabel => 'सबसे अधिक';

  @override
  String get lowestLabel => 'सबसे कम';

  @override
  String get glassBlurEffectsTitle => 'ग्लास ब्लर इफ़ेक्ट';

  @override
  String get glassBlurEffectsSubtitle =>
      'ग्लास पैनल और डायलॉग पर हल्का ब्लर प्रभाव — इसमें अधिक प्रोसेसिंग पावर लगती है, पुराने डिवाइस पर बेहतर प्रदर्शन के लिए इसे बंद करें।';

  @override
  String get tourBalanceCardTitle => 'आपका बैलेंस';

  @override
  String get tourBalanceCardDesc =>
      'आय और व्यय का विवरण देखने के लिए टैप करें। शुरुआती बैलेंस बदलने के लिए देर तक दबाएँ।';

  @override
  String get tourAddIncomeTitle => 'आय जोड़ें';

  @override
  String get tourAddIncomeDesc => 'मिला हुआ पैसा दर्ज करें।';

  @override
  String get tourMicTitle => 'आवाज़ से दर्ज करें';

  @override
  String get tourMicDesc =>
      'दबाकर रखें, रकम और कारण बोलें, फिर छोड़ दें — यह अपने आप सहेज लिया जाएगा।';

  @override
  String get tourAddExpenseTitle => 'व्यय जोड़ें';

  @override
  String get tourAddExpenseDesc => 'खर्च किया हुआ पैसा दर्ज करें।';

  @override
  String get tourAddPersonTitle => 'व्यक्ति जोड़ें';

  @override
  String get tourAddPersonDesc => 'देखें कि आप एक-दूसरे के कितने देनदार हैं।';

  @override
  String get tourPersonCardTitle => 'उनका खाता खोलें';

  @override
  String get tourPersonCardDesc =>
      'इस व्यक्ति के साथ पूरा इतिहास देखने और हिसाब चुकाने के लिए कार्ड पर टैप करें।';

  @override
  String get tourPayNowTitle => 'हिसाब चुकाएँ';

  @override
  String get tourPayNowDesc => 'जो आपको देना है, सीधे UPI से चुकाएँ।';

  @override
  String get tourEditPersonTitle => 'व्यक्ति संपादित करें';

  @override
  String get tourEditPersonDesc => 'उनका नाम या फ़ोटो बदलें।';

  @override
  String get tourDeletePersonTitle => 'सावधान — देर तक दबाने पर हटता है';

  @override
  String get tourDeletePersonDesc =>
      'इस हेडर को देर तक दबाने से व्यक्ति और उनका पूरा इतिहास हमेशा के लिए हट जाएगा। पहले आपसे पुष्टि माँगी जाएगी।';

  @override
  String get tourDeleteTxTitle => 'हटाने के लिए देर तक दबाएँ';

  @override
  String get tourDeleteTxDesc =>
      'लेनदेन संपादित करने के लिए उस पर टैप करें, या हटाने के लिए देर तक दबाएँ।';

  @override
  String get replayTipsTitle => 'सुझाव फिर से दिखाएँ';

  @override
  String get replayTipsSubtitle => 'हर स्क्रीन पर संकेत वाले टूर फिर से चलाएँ।';

  @override
  String get replayTipsDone =>
      'इन स्क्रीन को अगली बार खोलने पर सुझाव फिर से दिखेंगे।';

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
  String get importSmsTitle => 'एसएमएस से आयात करें';

  @override
  String get importSmsSubtitle => 'अपने एसएमएस इनबॉक्स में पिछले लेनदेन खोजें';

  @override
  String get importRangeAllTitle => 'सभी संदेश';

  @override
  String get importRangeAllDesc => 'पूरा एसएमएस इनबॉक्स स्कैन करें';

  @override
  String get importRangeDateTitle => 'किसी तारीख से';

  @override
  String get importRangeDateDesc => 'किसी तारीख से आज तक स्कैन करें';

  @override
  String get importPickDateHelp => 'इस तारीख से संदेश आयात करें';

  @override
  String get importScanning => 'आपके संदेश स्कैन किए जा रहे हैं…';

  @override
  String get importNothingFound => 'कोई नया लेनदेन नहीं मिला';

  @override
  String get importNothingFoundDesc =>
      'इस अवधि का कोई संदेश ऑटो डिटेक्शन से मेल नहीं खाया, या वह पहले से आपके इतिहास में मौजूद है।';

  @override
  String get importPermissionTitle => 'एसएमएस एक्सेस चाहिए';

  @override
  String get importPermissionDesc =>
      'एसएमएस एक्सेस की अनुमति दें ताकि Aspends आपके बैंक और भुगतान संदेश ढूंढ सके।';

  @override
  String importFoundCount(int count) {
    return '$count मिले';
  }

  @override
  String get importSelectAll => 'सभी चुनें';

  @override
  String get importDeselectAll => 'सभी का चयन हटाएं';

  @override
  String importConfirmButton(int count) {
    return 'चयनित $count आयात करें';
  }

  @override
  String importDone(int count) {
    return 'आयात पूर्ण: $count जोड़े गए';
  }

  @override
  String get tourWalletsTitle => 'आपके खाते';

  @override
  String get tourWalletsDesc =>
      'हर खाते का बैलेंस देखने के लिए स्वाइप करें; नीचे की सूची उसी खाते की हो जाती है। नाम बदलने या हटाने के लिए कार्ड को देर तक दबाएँ। आख़िरी कार्ड नया खाता जोड़ता है।';

  @override
  String get tourDetectionTitle => 'ऑटो डिटेक्शन';

  @override
  String get tourDetectionDesc =>
      'बैंक एसएमएस और भुगतान नोटिफ़िकेशन अपने आप दर्ज होते हैं। जो मिला उसे देखने के लिए टैप करें।';

  @override
  String get tourSearchTitle => 'खोजें और फ़िल्टर करें';

  @override
  String get tourSearchDesc =>
      'अपने लेनदेन खोजें, या फ़िल्टर बटन दबाकर श्रेणी या खाते के अनुसार क्रमबद्ध और फ़िल्टर करें।';

  @override
  String get tourHomeTxTitle => 'लेनदेन का विवरण';

  @override
  String get tourHomeTxDesc =>
      'विवरण देखने के लिए लेनदेन पर टैप करें, फिर उसे संपादित या हटाएँ।';

  @override
  String get tourPeopleSearchTitle => 'खोजें और क्रमबद्ध करें';

  @override
  String get tourPeopleSearchDesc =>
      'नाम से किसी को खोजें, या फ़िल्टर बटन दबाकर नाम या बैलेंस के अनुसार क्रमबद्ध करें।';

  @override
  String get tourPersonSummaryTitle => 'किसे कितना देना है';

  @override
  String get tourPersonSummaryDesc =>
      'दिखाता है कि उन्हें आपको देना है या आपको उन्हें, और कुल रकम।';

  @override
  String get tourRequestMoneyTitle => 'पैसे माँगें';

  @override
  String get tourRequestMoneyDesc =>
      'UPI QR कोड दिखाएँ ताकि वे तुरंत भुगतान कर सकें।';

  @override
  String get tourPersonSortTitle => 'इतिहास क्रमबद्ध करें';

  @override
  String get tourPersonSortDesc =>
      'लेनदेन को सबसे नए, सबसे पुराने, सबसे ज़्यादा या सबसे कम रकम के अनुसार लगाएँ।';

  @override
  String get tourPersonActionsTitle => 'जोड़ें और हिसाब चुकाएँ';

  @override
  String get tourPersonActionsDesc =>
      'जब उन्हें आपको ज़्यादा देना हो तो + दबाएँ, और जब आपको ज़्यादा देना हो तो −। “संतुलन व्यवस्थित करें” कुल रकम बराबर कर देता है।';

  @override
  String get tourChartsRangeTitle => 'अवधि चुनें';

  @override
  String get tourChartsRangeDesc =>
      'सभी, दिन, सप्ताह, माह और वर्ष के बीच बदलें — नीचे सब कुछ उसी के अनुसार बदल जाता है।';

  @override
  String get tourChartsStatsTitle => 'आय और व्यय';

  @override
  String get tourChartsStatsDesc =>
      'कुल रकम के पीछे के लेनदेन देखने के लिए किसी भी कार्ड पर टैप करें।';

  @override
  String get tourChartsTabsTitle => 'चार्ट देखें';

  @override
  String get tourChartsTabsDesc =>
      'आँकड़े देखने के लिए किसी बार को छुएँ, और इतिहास फ़िल्टर करने के लिए नीचे किसी श्रेणी पर टैप करें।';

  @override
  String get tourSettingsSearchTitle => 'सेटिंग खोजें';

  @override
  String get tourSettingsSearchDesc =>
      'किसी भी सेटिंग तक सीधे पहुँचने के लिए टाइप करें।';

  @override
  String get tourSettingsDetectionTitle => 'ऑटो डिटेक्शन';

  @override
  String get tourSettingsDetectionDesc =>
      'बैंक एसएमएस और नोटिफ़िकेशन से अपने आप पहचान चालू करें। सब कुछ आपके फ़ोन में ही रहता है।';

  @override
  String get tourSettingsBackupTitle => 'अपना डेटा बैकअप करें';

  @override
  String get tourSettingsBackupDesc =>
      'यहाँ कोई खाता या सर्वर नहीं है, इसलिए डेटा सुरक्षित रखने के लिए यहाँ पूरा बैकअप बनाएँ।';

  @override
  String get tourSettingsReplayTitle => 'ये सुझाव फिर देखें';

  @override
  String get tourSettingsReplayDesc =>
      'सभी टूर फिर से देखने के लिए कभी भी यहाँ टैप करें।';

  @override
  String get budgets => 'बजट';

  @override
  String get categoryBudgets => 'श्रेणी बजट';

  @override
  String get categoryBudgetsDesc => 'हर श्रेणी के लिए खर्च सीमा तय करें';

  @override
  String categoryBudgetsCount(int count) {
    return 'सक्रिय बजट: $count';
  }

  @override
  String get addBudget => 'बजट जोड़ें';

  @override
  String get editBudget => 'बजट संपादित करें';

  @override
  String get periodWeekly => 'साप्ताहिक';

  @override
  String get periodMonthly => 'मासिक';

  @override
  String get periodYearly => 'वार्षिक';

  @override
  String budgetSpentOf(String spent, String limit) {
    return '$limit में से $spent';
  }

  @override
  String budgetLeft(String amount) {
    return '$amount शेष';
  }

  @override
  String budgetDaysLeft(int count) {
    return 'इस अवधि में शेष दिन: $count';
  }

  @override
  String budgetDailyAllowance(String amount) {
    return 'आप प्रतिदिन $amount खर्च कर सकते हैं';
  }

  @override
  String get budgetNoBudgetsTitle => 'अभी कोई श्रेणी बजट नहीं';

  @override
  String get budgetNoBudgetsDesc =>
      'किसी श्रेणी के लिए सीमा जोड़ें और खर्च के साथ शेष राशि देखें।';

  @override
  String get budgetDuplicate =>
      'इस अवधि के लिए इस श्रेणी का बजट पहले से मौजूद है';

  @override
  String get budgetSaved => 'बजट सहेजा गया';

  @override
  String get deleteBudgetTitle => 'यह बजट हटाएँ?';

  @override
  String get deleteBudgetDesc => 'आपके लेन-देन प्रभावित नहीं होंगे।';

  @override
  String get selectCategoryPrompt => 'एक श्रेणी चुनें';

  @override
  String get budgetBiggestExpenses => 'सबसे बड़े खर्च';

  @override
  String get budgetNoSpendingYet => 'इस अवधि में अभी कोई खर्च नहीं';

  @override
  String get backupProtectTitle => 'इस बैकअप को सुरक्षित करें?';

  @override
  String get backupProtectDesc =>
      'बैकअप फ़ाइल को एन्क्रिप्ट करने के लिए पासवर्ड जोड़ें, या बिना पासवर्ड सहेजने के लिए खाली छोड़ दें। भूला हुआ पासवर्ड वापस नहीं पाया जा सकता।';

  @override
  String get backupPasswordOptionalLabel => 'पासवर्ड (वैकल्पिक)';

  @override
  String get backupPasswordRepeatLabel => 'पासवर्ड दोहराएँ';

  @override
  String get backupPasswordMismatch => 'पासवर्ड मेल नहीं खाते';

  @override
  String get backupPasswordTooShort => 'कम से कम 8 अक्षर उपयोग करें';

  @override
  String get backupCreateAction => 'बैकअप बनाएँ';

  @override
  String get backupPasswordNeededTitle => 'बैकअप पासवर्ड';

  @override
  String get backupPasswordNeededDesc => 'यह बैकअप पासवर्ड से सुरक्षित है।';

  @override
  String get backupPasswordWrong => 'इस पासवर्ड से बैकअप नहीं खुला';

  @override
  String get passwordLabel => 'पासवर्ड';

  @override
  String get restoreAction => 'पुनर्स्थापित करें';

  @override
  String get goals => 'लक्ष्य';

  @override
  String get goalsDesc =>
      'किसी चीज़ के लिए बचत करें और खरीदी गई चीज़ें टिक करें';

  @override
  String goalsCount(int count) {
    return 'लक्ष्य: $count';
  }

  @override
  String get addGoal => 'लक्ष्य जोड़ें';

  @override
  String get editGoal => 'लक्ष्य संपादित करें';

  @override
  String get goalTitleLabel => 'यह किसके लिए है?';

  @override
  String get goalTargetLabel => 'लक्ष्य राशि (वैकल्पिक)';

  @override
  String get goalTargetHelp =>
      'चेकलिस्ट के कुल योग का उपयोग करने के लिए खाली छोड़ें';

  @override
  String get goalDeadlineLabel => 'लक्ष्य तिथि';

  @override
  String get goalNoDeadline => 'कोई लक्ष्य तिथि नहीं';

  @override
  String get goalNoGoalsTitle => 'अभी कोई लक्ष्य नहीं';

  @override
  String get goalNoGoalsDesc =>
      'यात्रा, गैजेट या शादी के लिए लक्ष्य बनाएँ, ज़रूरी चीज़ों की सूची बनाएँ और उसे पूरा होते देखें।';

  @override
  String get goalSaved => 'लक्ष्य सहेजा गया';

  @override
  String get deleteGoalTitle => 'यह लक्ष्य हटाएँ?';

  @override
  String get deleteGoalDesc => 'इसकी चेकलिस्ट भी हटा दी जाएगी।';

  @override
  String goalFundedOf(String funded, String target) {
    return '$target में से $funded';
  }

  @override
  String get goalSavedLabel => 'अलग रखा';

  @override
  String get goalBoughtLabel => 'खरीदा';

  @override
  String get goalRemainingLabel => 'अभी चाहिए';

  @override
  String goalPerMonth(String amount) {
    return 'समय पर पहुँचने के लिए हर महीने $amount अलग रखें';
  }

  @override
  String goalDaysLeft(int count) {
    return 'शेष दिन: $count';
  }

  @override
  String get goalOverdue => 'लक्ष्य तिथि निकल चुकी है';

  @override
  String get goalReached => 'लक्ष्य पूरा हुआ';

  @override
  String get goalUpdateSavings => 'बचत अपडेट करें';

  @override
  String get goalSavingsLabel => 'अलग रखी गई राशि';

  @override
  String get goalChecklist => 'चेकलिस्ट';

  @override
  String goalChecklistProgress(int done, int total) {
    return '$total में से $done पूरे';
  }

  @override
  String get addItem => 'आइटम जोड़ें';

  @override
  String get editItem => 'आइटम संपादित करें';

  @override
  String get goalItemTitleLabel => 'आइटम';

  @override
  String get goalItemPriceLabel => 'कीमत (वैकल्पिक)';

  @override
  String get goalItemLinkLabel => 'दुकान या लिंक (वैकल्पिक)';

  @override
  String get goalNoItems => 'चेकलिस्ट में अभी कुछ नहीं है';

  @override
  String get goalItemRequired => 'नाम दर्ज करें';

  @override
  String get sortAdded => 'जोड़े जाने का क्रम';

  @override
  String get sortPendingFirst => 'पहले बिना खरीदे';

  @override
  String get sortCheapest => 'सबसे सस्ता';

  @override
  String get sortMostExpensive => 'सबसे महँगा';

  @override
  String get goalLogExpense => 'खर्च के रूप में जोड़ें';

  @override
  String goalItemBought(String title) {
    return '“$title” को खरीदा हुआ चिह्नित किया';
  }

  @override
  String get pinGoal => 'होम पर पिन करें';

  @override
  String get unpinGoal => 'होम से अनपिन करें';

  @override
  String get openLink => 'लिंक खोलें';

  @override
  String get paste => 'पेस्ट करें';

  @override
  String get netFlowTitle => 'शुद्ध प्रवाह';

  @override
  String get netFlowDesc => 'आय में से खर्च घटाकर चलता कुल';

  @override
  String get netFlowNeedsMoreDays =>
      'रुझान देखने के लिए एक से अधिक दिनों के लेन-देन जोड़ें';

  @override
  String get savingsRate => 'बचत दर';

  @override
  String get spendingVsPrevious => 'पिछली अवधि की तुलना में खर्च';

  @override
  String get recurringTitle => 'आवर्ती लेन-देन';

  @override
  String get recurringDesc =>
      'किराया, वेतन, सब्सक्रिप्शन — समय पर अपने आप दर्ज';

  @override
  String recurringCount(int count) {
    return 'सक्रिय: $count';
  }

  @override
  String get addRecurring => 'आवर्ती जोड़ें';

  @override
  String get editRecurring => 'आवर्ती संपादित करें';

  @override
  String get recurringNameLabel => 'नाम (जैसे किराया)';

  @override
  String get recurringNextDateLabel => 'अगली तिथि';

  @override
  String get recurringEndDateLabel => 'समाप्ति';

  @override
  String get recurringNoEnd => 'कभी नहीं';

  @override
  String get recurringAutoPostTitle => 'अपने आप जोड़ें';

  @override
  String get recurringAutoPostOnDesc =>
      'तिथि आने पर आपके लेन-देन में दर्ज हो जाएगा';

  @override
  String get recurringAutoPostOffDesc =>
      'आपको याद दिलाया जाएगा और आप इसे दर्ज या छोड़ सकते हैं';

  @override
  String get recurringSaved => 'आवर्ती लेन-देन सहेजा गया';

  @override
  String get deleteRecurringTitle => 'यह आवर्ती लेन-देन हटाएँ?';

  @override
  String get deleteRecurringDesc =>
      'इसके द्वारा पहले से जोड़े गए लेन-देन बने रहेंगे।';

  @override
  String get recurringEmptyTitle => 'अभी कुछ आवर्ती नहीं';

  @override
  String get recurringEmptyDesc =>
      'किराया, वेतन या सब्सक्रिप्शन एक बार जोड़ें और यह समय पर दर्ज होता रहेगा।';

  @override
  String get recurringDueNow => 'अभी देय';

  @override
  String get recurringAllRules => 'सभी आवर्ती';

  @override
  String recurringWaitingCount(int count) {
    return 'प्रतीक्षारत बार: $count';
  }

  @override
  String get recurringRecordNow => 'दर्ज करें';

  @override
  String get recurringRecorded => 'लेन-देन दर्ज किया गया';

  @override
  String recurringNextOn(String date) {
    return 'अगला: $date';
  }

  @override
  String get recurringPaused => 'रुका हुआ';

  @override
  String recurringDueTitle(String name) {
    return 'आज देय: $name';
  }

  @override
  String recurringPostedCount(int count) {
    return 'दर्ज किए गए आवर्ती लेन-देन: $count';
  }

  @override
  String get periodDaily => 'दैनिक';

  @override
  String get selectAccountPrompt => 'एक खाता चुनें';

  @override
  String get remindersSection => 'रिमाइंडर और आवर्ती';

  @override
  String get dailyReminderSettingTitle => 'दैनिक रिमाइंडर';

  @override
  String dailyReminderSettingDesc(String time) {
    return 'हर दिन $time बजे';
  }

  @override
  String get dailyReminderOffDesc => 'अपना खर्च दर्ज करने के लिए याद दिलाएँ';

  @override
  String get dailyReminderTitle => 'आज का खर्च दर्ज करें';

  @override
  String get dailyReminderBody => 'आज के लेन-देन जोड़ने के लिए एक पल निकालें।';

  @override
  String get remindersChannelName => 'रिमाइंडर';

  @override
  String get notificationsDenied =>
      'Aspends के लिए नोटिफ़िकेशन बंद हैं। रिमाइंडर पाने के लिए सिस्टम सेटिंग्स में अनुमति दें।';

  @override
  String get subcategoryOfLabel => 'किसकी उप-श्रेणी';

  @override
  String get subcategoryNone => 'कोई नहीं (मुख्य स्तर)';

  @override
  String budgetIncludes(String names) {
    return 'शामिल: $names';
  }

  @override
  String walletCurrencyTitle(String wallet) {
    return '$wallet की मुद्रा';
  }

  @override
  String get walletCurrencyDesc =>
      'इस वॉलेट की राशियाँ इसी मुद्रा में दर्ज और दिखाई जाती हैं।';

  @override
  String exchangeRateLabel(String code, String base) {
    return '1 $code = कितने $base';
  }

  @override
  String get exchangeRateHelp =>
      'इस वॉलेट को कुल योग, बजट और चार्ट में शामिल करने के लिए उपयोग होता है। कुछ भी ऑनलाइन नहीं लिया जाता — जब चाहें इसे बदलें।';

  @override
  String get exchangeRateInvalid => 'शून्य से बड़ी दर दर्ज करें';

  @override
  String get walletCurrencySaved => 'वॉलेट की मुद्रा अपडेट की गई';

  @override
  String get appColorDefault => 'डिफ़ॉल्ट';

  @override
  String get adaptiveColorDesc =>
      'आपके सिस्टम के रंगों का उपयोग करता है। Android 12 और बाद के संस्करणों में ये आपके वॉलपेपर के अनुसार होते हैं।';

  @override
  String get netLabel => 'शुद्ध';

  @override
  String get incomeVsSpendingTitle => 'आय बनाम खर्च';

  @override
  String get spendingByCategoryTitle => 'श्रेणी के अनुसार खर्च';

  @override
  String get spendingByCategoryDesc =>
      'नीचे का इतिहास फ़िल्टर करने के लिए श्रेणी पर टैप करें';

  @override
  String get weekdayTitle => 'आप कब खर्च करते हैं';

  @override
  String get weekdayDesc => 'सप्ताह के दिन के अनुसार कुल खर्च';

  @override
  String showAll(int count) {
    return 'सभी $count दिखाएँ';
  }

  @override
  String get showLess => 'कम दिखाएँ';

  @override
  String get vsPreviousPeriod => 'पिछली अवधि से';

  @override
  String get previousPeriod => 'पिछली अवधि';

  @override
  String get nextPeriod => 'अगली अवधि';

  @override
  String get jumpToCurrent => 'वर्तमान अवधि पर जाएँ';

  @override
  String get aboutRate => 'रेट करें';

  @override
  String get aboutShare => 'साझा करें';

  @override
  String get aboutSource => 'सोर्स';

  @override
  String get aboutSupport => 'सहायता';

  @override
  String aboutShareText(String url) {
    return 'मैं Aspends से अपना खर्च ट्रैक करता हूँ — निजी, ऑफ़लाइन और मुफ़्त: $url';
  }

  @override
  String get aboutVersion => 'संस्करण';

  @override
  String get aboutVersionCopied => 'संस्करण कॉपी किया गया';

  @override
  String navTabSemantic(String label) {
    return '$label टैब';
  }

  @override
  String get pressBackAgainToExit => 'बाहर निकलने के लिए फिर से वापस दबाएँ';
}
