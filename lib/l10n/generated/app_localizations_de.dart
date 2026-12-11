// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for German (`de`).
class AppLocalizationsDe extends AppLocalizations {
  AppLocalizationsDe([String locale = 'de']) : super(locale);

  @override
  String get appName => 'Aspends';

  @override
  String get appTagline => 'Intelligente Ausgaben, vereinfacht.';

  @override
  String get totalBalance => 'Gesamtsaldo';

  @override
  String get income => 'Einkommen';

  @override
  String get expense => 'Kosten';

  @override
  String get monthlyBudget => 'Monatsbudget';

  @override
  String get transactions => 'Transaktionen';

  @override
  String get recentTransactions => 'Letzte Transaktionen';

  @override
  String get seeAll => 'Alle anzeigen';

  @override
  String get settings => 'Einstellungen';

  @override
  String get language => 'Sprache';

  @override
  String get theme => 'Thema';

  @override
  String get darkMode => 'Dunkler Modus';

  @override
  String get lightMode => 'Lichtmodus';

  @override
  String get systemDefault => 'Systemstandard';

  @override
  String get adaptiveColor => 'Adaptive Farbe';

  @override
  String get customColor => 'Benutzerdefinierte Farbe';

  @override
  String get backup => 'Sichern und Wiederherstellen';

  @override
  String get export => 'Daten exportieren';

  @override
  String get import => 'Daten importieren';

  @override
  String get privacyPolicy => 'Datenschutzrichtlinie';

  @override
  String get telegramSupport => 'Telegram-Unterstützung';

  @override
  String get addTransaction => 'Transaktion hinzufügen';

  @override
  String get editTransaction => 'Transaktion bearbeiten';

  @override
  String get deleteTransaction => 'Transaktion löschen';

  @override
  String get amount => 'Menge';

  @override
  String get category => 'Kategorie';

  @override
  String get account => 'Konto';

  @override
  String get date => 'Datum';

  @override
  String get note => 'Hinweis (optional)';

  @override
  String get save => 'Speichern';

  @override
  String get cancel => 'Stornieren';

  @override
  String get delete => 'Löschen';

  @override
  String get search => 'Transaktionen suchen...';

  @override
  String get noTransactions => 'Keine Transaktionen gefunden';

  @override
  String get voiceInput => 'Spracheingabe';

  @override
  String get speechUnavailable => 'Spracherkennung nicht verfügbar';

  @override
  String get microPermissionDenied => 'Mikrofonberechtigung verweigert';

  @override
  String get microPermissionTitle => 'Mikrofonzugriff erforderlich';

  @override
  String get microPermissionDesc =>
      'Aspends benötigt Mikrofonzugriff, damit Sie Transaktionsdetails per Sprachbefehl eingeben können. Ihre Spracheingaben werden vollständig offline auf Ihrem Gerät verarbeitet und niemals hochgeladen oder geteilt.';

  @override
  String get microPermissionGrant => 'Sprache aktivieren';

  @override
  String get appearance => 'Aussehen';

  @override
  String get security => 'Sicherheit';

  @override
  String get autoDetection => 'Automatische Transaktionserkennung';

  @override
  String get backupExport => 'Sichern und Exportieren';

  @override
  String get dataManagement => 'Datenmanagement';

  @override
  String get budgetingBalance => 'Budgetierung und Bilanz';

  @override
  String get customDropdowns => 'Benutzerdefinierte Dropdown-Elemente';

  @override
  String get appInformation => 'App-Informationen';

  @override
  String get developedBy => 'Entwickelt mit ❤️ von Sthrnilshaa';

  @override
  String get chooseTheme => 'Wählen Sie Ihr bevorzugtes Thema';

  @override
  String get appLock => 'App-Sperre';

  @override
  String get appLockDesc =>
      'Zum Öffnen der App ist eine Geräteauthentifizierung erforderlich';

  @override
  String get upiId => 'UPI-ID';

  @override
  String get upiIdDesc => 'Legen Sie Ihre UPI-ID für Geldanfragen fest';

  @override
  String get upiName => 'Anzeigename';

  @override
  String get upiNameDesc =>
      'Optional: Name, der in der UPI-Anfrage angezeigt wird';

  @override
  String get personUpiIdHelp =>
      'UPI ist Indiens Sofortzahlungsnetzwerk (Format: name@bank). Dieses Feld erscheint nur, wenn die App-Währung auf Indische Rupie (₹) eingestellt ist.';

  @override
  String get analytics => 'Analytik';

  @override
  String get people => 'Menschen';

  @override
  String get charts => 'Diagramme';

  @override
  String get sortBy => 'Sortieren nach';

  @override
  String get holdToRecord =>
      'Halten Sie gedrückt, um die Transaktion aufzuzeichnen';

  @override
  String get couldNotFindAmount =>
      'Betrag konnte nicht gefunden werden. Versuchen Sie: „500 für Essen ausgegeben“';

  @override
  String savedAmount(String amount, String category) {
    return '$amount für $category gespart';
  }

  @override
  String logsDeleted(int count) {
    return '$count Protokolle wurden gelöscht';
  }

  @override
  String patternsIgnored(int count) {
    return 'Dauerhaft ignorierte $count Muster';
  }

  @override
  String transactionsCount(int count) {
    return '$count Transaktionen';
  }

  @override
  String get recheckComplete => 'Nachprüfung abgeschlossen';

  @override
  String get aboutApp => 'Über Aspends';

  @override
  String get developerDesigner => 'Entwickler & Designer';

  @override
  String get leadDesigner => 'Leitender Designer';

  @override
  String get developer => 'Entwickler';

  @override
  String get supportLegal => 'Support & Recht';

  @override
  String get privacyPolicyDesc =>
      'Lesen Sie unser Dokument mit den Datenschutzbestimmungen';

  @override
  String get helpSupport => 'Hilfe und Support';

  @override
  String get telegramSupportDesc =>
      'Nehmen Sie an unserem Telegram teil, um Unterstützung zu erhalten';

  @override
  String get projectInfo => 'Projektinformationen';

  @override
  String get openSource => 'Open Source';

  @override
  String get openSourceDesc => 'Stolz Open Source auf GitHub';

  @override
  String get licenses => 'Open-Source-Lizenzen';

  @override
  String get licensesDesc =>
      'Lizenzen von Drittanbietern in dieser App anzeigen';

  @override
  String get rateApp => 'Bewerten Sie Aspends';

  @override
  String get rateAppDesc => 'Unterstützen Sie uns mit einer 5-Sterne-Bewertung';

  @override
  String get couldNotLaunchUrl => 'Link konnte nicht geöffnet werden';

  @override
  String errorWithDetails(String error) {
    return 'Fehler: $error';
  }

  @override
  String get madeWithLove => 'Mit ❤️ für bessere Finanzen gemacht';

  @override
  String get howAspendWorks => 'WIE ASPEND FUNKTIONIERT';

  @override
  String get howItWorksTitle1 => '1. Intelligentes Abfangen';

  @override
  String get howItWorksDesc1 =>
      'Ein sicherer, batterieoptimierter Hintergrunddienst wartet auf eingehende SMS- und Bankbenachrichtigungen.';

  @override
  String get howItWorksTitle2 => '2. Lokales Zero-Cloud-Parsing';

  @override
  String get howItWorksDesc2 =>
      'Intelligente Offline-Algorithmen extrahieren sofort Beträge, Kategorien und Händler – 100 % auf Ihrem Gerät.';

  @override
  String get howItWorksTitle3 => '3. Automatische Offline-Wiederherstellung';

  @override
  String get howItWorksDesc3 =>
      'Jedes Mal, wenn Sie Aspend öffnen oder fortsetzen, durchsucht es den Verlauf automatisch nach verpassten Transaktionen während Ihrer Abwesenheit.';

  @override
  String get howItWorksTitle4 => '4. Ultimative Privatsphärensperre';

  @override
  String get howItWorksDesc4 =>
      'Keine Server, keine Webanfragen. Ihre Finanzdaten werden lokal im verschlüsselten Hive-Speicher geschützt.';

  @override
  String get autoDetectionSetup => 'Einrichtung der automatischen Erkennung';

  @override
  String get autoDetectionSetupDesc =>
      'Um Transaktionen automatisch zu erkennen, benötigt Aspends die SMS-Berechtigung. Der Benachrichtigungszugriff ist optional und erfasst zusätzlich Meldungen von Zahlungs-Apps. Alles wird auf deinem Gerät gelesen, vollständig offline – deine Nachrichten werden nie hochgeladen oder geteilt.';

  @override
  String get notificationAccess => '2. Benachrichtigungszugriff (optional)';

  @override
  String get notificationAccessDesc =>
      'Ermöglicht uns das Lesen von Transaktionswarnungen von Bank- und Zahlungs-Apps.';

  @override
  String get smsPermission => '1. SMS-Erlaubnis';

  @override
  String get smsPermissionDesc =>
      'Ermöglicht das Lesen von Transaktions-SMS Ihrer Bank.';

  @override
  String get finishSetup => 'Beenden Sie die Einrichtung';

  @override
  String get grant => 'Gewähren';

  @override
  String get appNameShort => 'Aspends';

  @override
  String get splashTagline => 'Intelligentes Geldmanagement';

  @override
  String get budget => 'Budget';

  @override
  String overBudgetBy(String amount) {
    return '⚠️ Um $amount überschritten';
  }

  @override
  String get balanceDetailsTitle => 'Kontostanddetails';

  @override
  String get editBalanceTitle => 'Kontostand bearbeiten';

  @override
  String get tapHoldToEditBalance => 'Zum Bearbeiten des Kontostands halten';

  @override
  String get longPressBalanceCardHint =>
      'Halten Sie die Kontostandkarte auf dem Startbildschirm gedrückt';

  @override
  String get newBalanceLabel => 'Neue Balance';

  @override
  String get viewAll => 'Alle anzeigen';

  @override
  String get searchHint => 'Kategorien oder Notizen durchsuchen...';

  @override
  String get emptyWalletTitle => 'Ihr Geldbeutel ist ruhig';

  @override
  String get emptyWalletDesc =>
      'Fügen Sie zunächst manuell eine Transaktion hinzu oder aktivieren Sie die automatische Erkennung, um Ihre Ausgaben mühelos zu verfolgen.';

  @override
  String get addPerson => 'Person hinzufügen';

  @override
  String get addNewPerson => 'Neue Person hinzufügen';

  @override
  String get editPerson => 'Person bearbeiten';

  @override
  String get addPhoto => 'Foto hinzufügen';

  @override
  String get personName => 'Personenname';

  @override
  String get youGet => 'Sie besitzen';

  @override
  String get youGive => 'Sie leihen';

  @override
  String get youWillGet => 'Du wirst es besitzen';

  @override
  String get youWillGive => 'Sie werden leihen';

  @override
  String get noPeopleYet => 'Es wurden noch keine Personen hinzugefügt';

  @override
  String get searchPeople => 'Personen suchen...';

  @override
  String get enterNameHint =>
      'Geben Sie den Namen der Person ein, mit der Sie Transaktionen verfolgen möchten';

  @override
  String get updateDetailsHint =>
      'Aktualisieren Sie die Details für diese Person';

  @override
  String get expenses => 'Kosten';

  @override
  String get history => 'Geschichte';

  @override
  String get overview => 'Überblick';

  @override
  String get trends => 'Trends';

  @override
  String get categories => 'Kategorien';

  @override
  String get noDataFound => 'Keine Datensätze gefunden';

  @override
  String get appColor => 'App-Farbe';

  @override
  String get selectColor => 'Wählen Sie eine benutzerdefinierte App-Farbe aus';

  @override
  String get welcomeTitle => 'Willkommen bei Aspends Tracker';

  @override
  String get welcomeSubtitle => 'Ihr persönlicher Finanzbegleiter';

  @override
  String get welcomeDesc =>
      'Verfolgen Sie Ihre Einnahmen und Ausgaben und verwalten Sie Ihr Geld ganz einfach. Behalten Sie den Überblick über Ihre finanziellen Ziele.';

  @override
  String get smartTrackingTitle => 'Intelligente Transaktionsverfolgung';

  @override
  String get smartTrackingSubtitle => 'Organisieren Sie Ihre Finanzen';

  @override
  String get smartTrackingDesc =>
      'Kategorisieren Sie Transaktionen, fügen Sie Notizen hinzu und erhalten Sie detaillierte Einblicke in Ihr Ausgabeverhalten.';

  @override
  String get peopleTrackingTitle => 'Person-zu-Person-Tracking';

  @override
  String get peopleTrackingSubtitle => 'Gemeinsame Ausgaben verwalten';

  @override
  String get peopleTrackingDesc =>
      'Verfolgen Sie Geld, das Sie schulden oder das anderen schuldet. Perfekt für Mitbewohner, Freunde und Familie.';

  @override
  String get analyticsTitle => 'Schöne Analytik';

  @override
  String get analyticsSubtitle => 'Visualisieren Sie Ihre Daten';

  @override
  String get analyticsDesc =>
      'Diagramme und Grafiken helfen Ihnen, Ihre Ausgabegewohnheiten und Finanztrends zu verstehen.';

  @override
  String get offlineTitle => 'Vollständig offline';

  @override
  String get offlineSubtitle => 'Ihre Daten bleiben privat';

  @override
  String get offlineDesc =>
      'Alle Ihre Finanzdaten werden lokal auf Ihrem Gerät gespeichert. Kein Internet erforderlich, absolute Privatsphäre.';

  @override
  String get autoDetectTitle => 'Automatische Transaktionserkennung';

  @override
  String get autoDetectSubtitle => 'Intelligent und automatisiert';

  @override
  String get autoDetectDesc =>
      'Erkennen Sie Transaktionen automatisch anhand von Bankbenachrichtigungen. Keine manuelle Eingabe mehr – Ihre Transaktionen werden sofort erfasst!';

  @override
  String get readyTitle => 'Bereit zum Start?';

  @override
  String get readySubtitle => 'Beginnen wir Ihre Reise';

  @override
  String get readyDesc =>
      'Sie sind bereit! Beginnen Sie noch heute mit der Verfolgung Ihrer Finanzen und übernehmen Sie die Kontrolle über Ihr Geld.';

  @override
  String get introFeaturesLabel => 'Das kannst du tun';

  @override
  String get introCurrencyTitle => 'Wähle deine Währung';

  @override
  String get introCurrencySubtitle => 'Jeder Betrag in deiner Währung';

  @override
  String get introCurrencyDesc =>
      'Wähle die Währung, die du täglich nutzt. Wir formatieren jeden Betrag entsprechend – du kannst dies jederzeit in den Einstellungen ändern.';

  @override
  String get introCurrencyDetectedLabel => 'Vom Gerät erkannt';

  @override
  String get introTrustOffline => '100 % auf dem Gerät';

  @override
  String get introTrustPrivate => 'Nichts wird je hochgeladen';

  @override
  String get introTrustControl => 'Jederzeit abschaltbar';

  @override
  String get introAutoDetectOffLabel => 'Automatische Erkennung aus';

  @override
  String get settingUpApp => 'Richten Sie Ihre App ein...';

  @override
  String get skip => 'Überspringen';

  @override
  String get next => 'Nächste';

  @override
  String get getStarted => 'Legen Sie los';

  @override
  String get requestMoney => 'Geld anfordern';

  @override
  String get requestMoneyTooltip => 'Geld über UPI anfordern';

  @override
  String get generateQr => 'Zahlungs-QR generieren';

  @override
  String get sortByNameAZ => 'Name (A-Z)';

  @override
  String get sortByNameZA => 'Name (Z-A)';

  @override
  String get sortByBalanceHighest => 'Guthaben (höchste)';

  @override
  String get sortByBalanceLowest => 'Saldo (niedrigster Wert)';

  @override
  String get upiIdNotSet =>
      'Für diese Person ist keine UPI-ID festgelegt. Bitte fügen Sie es aus der Bearbeitung hinzu.';

  @override
  String get couldNotFindUpiApp =>
      'Es konnte keine UPI-Zahlungs-App gefunden werden';

  @override
  String get noTransactionsYet => 'Noch keine Transaktionen';

  @override
  String get addFirstTransaction =>
      'Fügen Sie Ihre erste Transaktion mit der Person hinzu';

  @override
  String get settleBalance => 'Saldo ausgleichen';

  @override
  String settleBalanceDesc(String amount) {
    return 'Dadurch wird eine Transaktion von $amount hinzugefügt, um den Saldo auf Null zu bringen. Weitermachen?';
  }

  @override
  String get settle => 'Siedeln';

  @override
  String get deletePerson => 'Person löschen';

  @override
  String deletePersonDesc(String name) {
    return 'Sind Sie sicher, dass Sie $name löschen möchten? Diese Aktion kann nicht rückgängig gemacht werden.';
  }

  @override
  String get deleteTransactionDesc =>
      'Sind Sie sicher, dass Sie diese Transaktion löschen möchten?';

  @override
  String get update => 'Aktualisieren';

  @override
  String get sortTransactionsBy => 'Transaktionen sortieren nach';

  @override
  String get sortByDateRecent => 'Datum (aktuell)';

  @override
  String get sortByDateOldest => 'Datum (ältestes)';

  @override
  String get sortByAmountHighest => 'Betrag (höchster)';

  @override
  String get sortByAmountLowest => 'Betrag (niedrigster)';

  @override
  String get rangeAll => 'Alle';

  @override
  String get rangeDay => 'Tag';

  @override
  String get rangeWeek => 'Woche';

  @override
  String get rangeMonth => 'Monat';

  @override
  String get rangeYear => 'Jahr';

  @override
  String get topCategory => 'Top-Kategorie';

  @override
  String get noSpending => 'Keine Ausgaben';

  @override
  String get avgDailySpend => 'Durchschn. Tägliche Ausgaben';

  @override
  String get perDay => 'Pro Tag';

  @override
  String get monitoredApps => 'Überwachte Apps';

  @override
  String get searchAppsHint => 'Suchen Sie nach Zahlungs- oder Banking-Apps...';

  @override
  String get noEligibleApps => 'Keine geeigneten Apps gefunden';

  @override
  String get noAppsMatchSearch => 'Keine Apps entsprechen Ihrer Suche';

  @override
  String get unknownApp => 'Unbekannte App';

  @override
  String errorLoadingApps(String error) {
    return 'Fehler beim Laden von Apps: $error';
  }

  @override
  String selectedCount(int count) {
    return '$count Ausgewählt';
  }

  @override
  String get ignorePatternsTooltip => 'Muster ignorieren';

  @override
  String get deleteSelectedTooltip => 'Ausgewählte löschen';

  @override
  String get clearHistoryTitle => 'Verlauf löschen?';

  @override
  String get clearHistoryDesc =>
      'Dadurch werden alle gespeicherten Erkennungsprotokolle gelöscht.';

  @override
  String get clear => 'Klar';

  @override
  String get transactionDetected => 'Transaktion erkannt';

  @override
  String get notificationLogged => 'Benachrichtigung protokolliert';

  @override
  String get patternNotMatched => 'Muster nicht übereinstimmend';

  @override
  String get notificationDataTitle => 'Benachrichtigungsdaten';

  @override
  String get copiedToClipboard => 'Nachricht in die Zwischenablage kopiert';

  @override
  String get copy => 'KOPIE';

  @override
  String get smsMessage => 'SMS-Nachricht';

  @override
  String get received => 'Erhalten';

  @override
  String get paid => 'Bezahlt';

  @override
  String get listeningHint => 'Hören...';

  @override
  String get keepSpeaking => 'Sprich weiter...';

  @override
  String get done => 'Erledigt';

  @override
  String get fullBackupTitle => 'Vollständiges Backup';

  @override
  String get fullBackupDesc =>
      'Alle Daten und Belegfotos in einer Datei sichern';

  @override
  String get restoreBackupTitle => 'Backup wiederherstellen';

  @override
  String get restoreBackupDesc =>
      'Daten aus einer Backup-Datei wiederherstellen';

  @override
  String get backupCompleted => 'Sicherung abgeschlossen!';

  @override
  String backupFailed(String error) {
    return 'Sicherung fehlgeschlagen: $error';
  }

  @override
  String get restoreCompleted => 'Daten erfolgreich wiederhergestellt!';

  @override
  String get restoreFailedCancelled =>
      'Wiederherstellung fehlgeschlagen oder abgebrochen';

  @override
  String restoreFailed(String error) {
    return 'Wiederherstellung fehlgeschlagen: $error';
  }

  @override
  String get pdfExported => 'PDF erfolgreich exportiert!';

  @override
  String pdfExportFailed(String error) {
    return 'PDF-Export fehlgeschlagen: $error';
  }

  @override
  String get peopleExported => 'Personendaten exportiert!';

  @override
  String peopleExportFailed(String error) {
    return 'Der Export von Personendaten ist fehlgeschlagen: $error';
  }

  @override
  String get allDataDeleted => 'Alle Daten erfolgreich gelöscht!';

  @override
  String get introReset => 'Intro erfolgreich zurückgesetzt!';

  @override
  String get selectRestoreMode => 'Wählen Sie den Wiederherstellungsmodus';

  @override
  String get restoreModeDesc =>
      'Wählen Sie aus, wie mit vorhandenen Transaktionsdatensätzen während der Datenwiederherstellung umgegangen werden soll.';

  @override
  String get mergeSkipDuplicates => 'Duplikate zusammenführen und überspringen';

  @override
  String get mergeSkipDesc =>
      'Vermeiden Sie doppelte Einträge und behalten Sie gleichzeitig alle einzigartigen neuen Artikel bei.';

  @override
  String get overwriteConflicts => 'Konflikte überschreiben und aktualisieren';

  @override
  String get overwriteConflictsDesc =>
      'Ersetzen Sie bei Konflikten vorhandene Transaktionsdatensätze durch Sicherungsversionen.';

  @override
  String get exportCsvTitle => 'Transaktionen exportieren (CSV)';

  @override
  String get exportCsvDesc => 'Exportieren Sie Ihre Transaktionen in CSV';

  @override
  String get exportCsvSuccess => 'Export erfolgreich abgeschlossen!';

  @override
  String exportCsvFailed(String error) {
    return 'Export fehlgeschlagen: $error';
  }

  @override
  String get exportPeopleTitle => 'Personendaten exportieren';

  @override
  String get exportPeopleDesc => 'Sichern Sie Personentransaktionen';

  @override
  String get exportPdfTitle => 'Als PDF exportieren';

  @override
  String get exportPdfDesc => 'PDF-Berichte erstellen';

  @override
  String get biometricNotSupported =>
      'Biometrische Authentifizierung wird auf diesem Gerät nicht unterstützt';

  @override
  String get noBiometricMethods =>
      'Keine biometrischen Authentifizierungsmethoden verfügbar';

  @override
  String get authenticateReason =>
      'Authentifizieren Sie sich, um die App-Sperre zu aktivieren';

  @override
  String get authFailedAppLockNotEnabled =>
      'Authentifizierung fehlgeschlagen. App-Sperre nicht aktiviert.';

  @override
  String get appLockEnabledSuccess => 'App-Sperre erfolgreich aktiviert';

  @override
  String get appLockDisabledSuccess => 'App-Sperre erfolgreich deaktiviert';

  @override
  String get failedToEnableAppLock =>
      'App-Sperre konnte nicht aktiviert werden';

  @override
  String get failedToDisableAppLock =>
      'App-Sperre konnte nicht deaktiviert werden';

  @override
  String get pickAppColor => 'App-Farbe auswählen';

  @override
  String get reset => 'Zurücksetzen';

  @override
  String get selectAction => 'Auswählen';

  @override
  String get appColorResetDefault => 'App-Farbe auf Standard zurückgesetzt!';

  @override
  String get deviceNotSupportBiometricsOrAuth =>
      'Gerät unterstützt keine Biometrie oder Geräteauthentifizierung.';

  @override
  String get appLockEnabledDot => 'App-Sperre aktiviert.';

  @override
  String get appLockDisabledDot => 'App-Sperre deaktiviert.';

  @override
  String get cautionToUse => 'Vorsicht bei der Nutzung';

  @override
  String get autoDetectCautionDesc =>
      'Diese Funktion ist nicht zu 100 % perfekt, könnte aber funktionieren. Alle SMS- und Benachrichtigungsdaten werden zu 100 % lokal auf Ihrem Gerät verarbeitet, für absolute Privatsphäre.';

  @override
  String get autoDetectSettingSubtitle =>
      'Transaktionen automatisch aus Benachrichtigungen erkennen';

  @override
  String get permissionsRequiredNoAccess =>
      'Berechtigungen erforderlich: Kein Zugriff auf Benachrichtigungen oder SMS gewährt. Automatische Erkennung kann nicht aktiviert werden.';

  @override
  String get noteNotificationAccessMissing =>
      'Hinweis: Benachrichtigungszugriff fehlt. Nur die SMS-Erkennung funktioniert.';

  @override
  String get noteSmsPermissionMissing =>
      'Hinweis: SMS-Berechtigung fehlt. Nur die Benachrichtigungserkennung funktioniert.';

  @override
  String get autoDetectionEnabledExclaim => 'Automatische Erkennung aktiviert!';

  @override
  String get autoDetectionDisabledExclaim =>
      'Automatische Erkennung deaktiviert!';

  @override
  String get processRecentDataTitle => 'Aktuelle Daten verarbeiten';

  @override
  String get processRecentDataSubtitle =>
      'Aktuelle Benachrichtigungen nach Transaktionen durchsuchen';

  @override
  String get recentDataProcessed => 'Aktuelle Daten erfolgreich verarbeitet!';

  @override
  String get errorProcessingData => 'Fehler bei der Datenverarbeitung';

  @override
  String get testDetectionLogicTitle => 'Erkennungslogik testen';

  @override
  String get testDetectionLogicSubtitle =>
      'Eine Benachrichtigung simulieren, um das Parsing zu überprüfen';

  @override
  String get showDetectionHistoryTitle => 'Erkennungsverlauf anzeigen';

  @override
  String get showDetectionHistorySubtitle =>
      'Detaillierte Protokolle erkannter Transaktionen anzeigen';

  @override
  String get autoDeleteUndetectedTitle =>
      'Nicht erkannten Verlauf automatisch löschen';

  @override
  String get autoDeleteUndetectedSubtitle =>
      'Nicht erkannte Einträge nach 12 Stunden löschen';

  @override
  String get detectionKeywordsTitle => 'Erkennungs-Schlüsselwörter';

  @override
  String get detectionKeywordsSubtitle =>
      'Wörter, die die automatische Erkennung auslösen';

  @override
  String get detectionKeywordsSheetDesc =>
      'Diese Wörter oder kurzen Phrasen werden mit eingehenden Bank-Nachrichten abgeglichen, um Einnahmen (grün) und Ausgaben (rot) automatisch zu erkennen. Tippe auf ein Schlüsselwort, um es zu bearbeiten oder zu entfernen.';

  @override
  String get keywordsInYourLanguage => 'In deiner Sprache';

  @override
  String get keywordsEnglishSection => 'Englisch';

  @override
  String get keywordsOtherSection => 'Andere';

  @override
  String get noKeywordsYet => 'Noch keine Schlüsselwörter';

  @override
  String get addKeywordTitle => 'Schlüsselwort hinzufügen';

  @override
  String get keywordHint =>
      'z. B. gutgeschrieben oder eine kurze Phrase wie „Geld erhalten“';

  @override
  String get editKeywordTitle => 'Schlüsselwort bearbeiten';

  @override
  String get removeKeyword => 'Schlüsselwort entfernen';

  @override
  String get testParserDiagnosticTitle => 'Parser-Diagnosetest';

  @override
  String get testParserDiagnosticDesc =>
      'Geben Sie eine Beispielbenachrichtigung ein, um zu sehen, wie unser Parser sie verarbeitet.';

  @override
  String get pasteNotificationHint => 'Benachrichtigungstext hier einfügen...';

  @override
  String get statusBalanceSync => 'Kontostandabgleich';

  @override
  String get statusNoActionDetected => 'Keine Aktion erkannt';

  @override
  String get transactionType => 'Typ';

  @override
  String get resultLabelMerchant => 'Händler';

  @override
  String get resultLabelBank => 'Bank';

  @override
  String get balanceLabel => 'Kontostand';

  @override
  String get resultLabelConfidence => 'Konfidenz';

  @override
  String get unknown => 'Unbekannt';

  @override
  String get general => 'Allgemein';

  @override
  String get notAvailable => 'N/V';

  @override
  String get close => 'Schließen';

  @override
  String get parseText => 'Text analysieren';

  @override
  String get deleteAllDataTitle => 'Alle Daten löschen';

  @override
  String get deleteAllDataWarningSubtitle =>
      '⚠️ Diese Aktion kann nicht rückgängig gemacht werden';

  @override
  String get resetIntroTitle => 'Einführung zurücksetzen';

  @override
  String get resetIntroSubtitle => 'Einführungsbildschirme erneut anzeigen';

  @override
  String get incomeCategories => 'Einnahmekategorien';

  @override
  String get incomeCategoriesDesc => 'Kategorien für Einnahmen verwalten';

  @override
  String get expenseCategories => 'Ausgabenkategorien';

  @override
  String get expenseCategoriesDesc => 'Kategorien für Ausgaben verwalten';

  @override
  String get accountsTitle => 'Konten';

  @override
  String get accountsDesc => 'Verwalten Sie Ihre Konten';

  @override
  String get enterNamePlaceholder => 'Namen eingeben...';

  @override
  String get aboutAppSubtitle => 'Entwickler, Datenschutz, Support & mehr';

  @override
  String get setMonthlySpendingLimit =>
      'Ein monatliches Ausgabenlimit festlegen';

  @override
  String get joinPreviousMonthBalanceTitle => 'Saldo des Vormonats einbeziehen';

  @override
  String get joinPreviousMonthBalanceDesc =>
      'Saldo des Vormonats in die aktuelle Summe einbeziehen';

  @override
  String get setMonthlyBudgetTitle => 'Monatsbudget festlegen';

  @override
  String get budgetAmountLabel => 'Budgetbetrag';

  @override
  String get budgetUpdated => 'Budget aktualisiert!';

  @override
  String get confirmDeleteTitle => 'Löschen bestätigen';

  @override
  String get confirmDeleteAllDesc =>
      'Sind Sie sicher, dass Sie alle Transaktionen löschen und Ihren Kontostand zurücksetzen möchten? Diese Aktion kann nicht rückgängig gemacht werden.';

  @override
  String get deleteAllButton => 'Alles löschen';

  @override
  String get failedDeleteAllData =>
      'Alle Daten konnten nicht gelöscht werden. Bitte versuchen Sie es erneut.';

  @override
  String get resetIntroConfirmDesc =>
      'Dadurch werden die Einführungsbildschirme beim nächsten Öffnen der App erneut angezeigt. Ihre Daten bleiben unverändert.';

  @override
  String editFieldTitle(String field) {
    return '$field bearbeiten';
  }

  @override
  String enterFieldHint(String field) {
    return '$field eingeben';
  }

  @override
  String statusLabel(String status) {
    return 'Status: $status';
  }

  @override
  String manageItemsTitle(String type) {
    return '$type verwalten';
  }

  @override
  String noItemsFound(String type) {
    return 'Keine $type gefunden.';
  }

  @override
  String addItemButton(String type) {
    return '$type hinzufügen';
  }

  @override
  String editItemTitle(String type) {
    return '$type bearbeiten';
  }

  @override
  String itemNameLabel(String type) {
    return '$type-Name';
  }

  @override
  String get chooseIconLabel => 'Symbol auswählen';

  @override
  String monthlyLimitSubtitle(String budget) {
    return 'Monatslimit: $budget';
  }

  @override
  String failedResetIntro(String error) {
    return 'Einführung konnte nicht zurückgesetzt werden. Bitte versuchen Sie es erneut.\\n$error';
  }

  @override
  String get failedUpdateAutoDetection =>
      'Automatische Erkennung konnte nicht aktualisiert werden';

  @override
  String get actionCannotBeUndone =>
      'Diese Aktion kann nicht rückgängig gemacht werden.';

  @override
  String deleteTransactionsCountTitle(int count) {
    return '$count Transaktionen löschen?';
  }

  @override
  String deletedTransactionsCount(int count) {
    return '$count Transaktionen gelöscht';
  }

  @override
  String get transactionHistoryTitle => 'Transaktionsverlauf';

  @override
  String get upiIdMissingTitle => 'UPI-ID fehlt';

  @override
  String get upiIdMissingDesc =>
      'Bitte legen Sie Ihre UPI-ID in den Einstellungen fest, um Geld per QR-Code anzufordern.';

  @override
  String get openSettings => 'Einstellungen öffnen';

  @override
  String get recipientFallback => 'Empfänger';

  @override
  String get paymentLinkCopied => 'Zahlungslink kopiert!';

  @override
  String get linkButton => 'Link';

  @override
  String get shareQr => 'QR-Code teilen';

  @override
  String get upiPaymentLinkSubject => 'UPI-Zahlungslink';

  @override
  String requestingFrom(String name) {
    return 'Anfrage an $name';
  }

  @override
  String upiIdColonValue(String id) {
    return 'UPI-ID: $id';
  }

  @override
  String failedShareQr(String error) {
    return 'QR-Bild konnte nicht geteilt werden: $error';
  }

  @override
  String payViaUpiQrFor(String name) {
    return 'Über UPI-QR-Code bezahlen für $name';
  }

  @override
  String get pleaseSelectPerson => 'Bitte wählen Sie eine Person aus';

  @override
  String get amountInInr => 'Betrag in INR';

  @override
  String get currency => 'Währung';

  @override
  String get selectCurrency => 'Währung auswählen';

  @override
  String get searchCurrency => 'Währung suchen';

  @override
  String get autoDetectCurrency => 'Währung automatisch erkennen';

  @override
  String get autoDetectCurrencyDesc =>
      'Automatisch an die Region deines Geräts anpassen';

  @override
  String get popularCurrencies => 'Beliebt';

  @override
  String get allCurrencies => 'Alle Währungen';

  @override
  String get noCurrencyFound => 'Keine Währung gefunden';

  @override
  String get requiredField => 'Erforderlich';

  @override
  String get quickCategories => 'Schnellkategorien';

  @override
  String get saveToPerson => 'Bei Person speichern';

  @override
  String get noPeopleCreateHint =>
      'Es wurden noch keine Personen hinzugefügt. Erstellen Sie Personen im Bereich „Personen“.';

  @override
  String get selectPersonLabel => 'Person auswählen';

  @override
  String get selectCategoryTitle => 'Kategorie auswählen';

  @override
  String get updateTransactionButton => 'Transaktion aktualisieren';

  @override
  String get saveTransactionButton => 'Transaktion speichern';

  @override
  String linkedToRecord(String name) {
    return 'Mit dem Eintrag von $name verknüpft';
  }

  @override
  String selectItemTitle(String type) {
    return '$type auswählen';
  }

  @override
  String get personSingular => 'Person';

  @override
  String get error => 'Fehler';

  @override
  String get retry => 'Erneut versuchen';

  @override
  String get setupFailedRetry =>
      'Einrichtung konnte nicht abgeschlossen werden. Bitte versuchen Sie es erneut.';

  @override
  String get backButton => 'Zurück';

  @override
  String get voiceInputExampleHint =>
      'Sagen Sie zum Beispiel „500 für Abendessen ausgegeben“';

  @override
  String get autoDetectionEnabledSuccess =>
      'Automatische Erkennung erfolgreich aktiviert!';

  @override
  String openingRequestQrFor(String name) {
    return 'Öffne Anfrage-QR für $name';
  }

  @override
  String get add => 'Hinzufügen';

  @override
  String get uncategorized => 'Nicht kategorisiert';

  @override
  String get timeLabel => 'Uhrzeit';

  @override
  String get statusColumnLabel => 'Status';

  @override
  String get completedLabel => 'Abgeschlossen';

  @override
  String get notes => 'Notizen';

  @override
  String get serviceLabel => 'Dienst';

  @override
  String get refIdLabel => 'Referenz-ID';

  @override
  String get detectedViaLabel => 'Erkannt über';

  @override
  String get attachmentsLabel => 'Anhänge';

  @override
  String get originalLogLabel => 'Originalprotokoll';

  @override
  String get noNoteProvided => 'Keine Notiz angegeben';

  @override
  String get tapToUnlock => 'Zum Entsperren tippen';

  @override
  String get addPeopleEmptyDesc =>
      'Fügen Sie Personen hinzu, um Transaktionen mit ihnen zu verfolgen';

  @override
  String get noPeopleMatchSearch => 'Keine Personen entsprechen Ihrer Suche';

  @override
  String get okay => 'Okay';

  @override
  String get confirm => 'Bestätigen';

  @override
  String get ok => 'OK';

  @override
  String get unexpectedErrorOccurred =>
      'Ein unerwarteter Fehler ist aufgetreten';

  @override
  String get autoDetectionActive => 'Automatische Erkennung aktiv';

  @override
  String get unknownSource => 'Unbekannte Quelle';

  @override
  String get noMessageContentAvailable => 'Kein Nachrichteninhalt verfügbar';

  @override
  String get addManually => 'Manuell hinzufügen';

  @override
  String get detectedAsIncome => 'Als Einnahme erkannt';

  @override
  String get detectedAsExpense => 'Als Ausgabe erkannt';

  @override
  String sourceColonValue(String source) {
    return 'Quelle: $source';
  }

  @override
  String get sourceNotification => 'Benachrichtigung';

  @override
  String get sourceSms => 'SMS';

  @override
  String get sourceRecheckHistory => 'Verlauf erneut geprüft';

  @override
  String get sourceManualAddHistory => 'Manuell hinzugefügt (Verlauf)';

  @override
  String get recentLabel => 'Neueste';

  @override
  String get oldestLabel => 'Älteste';

  @override
  String get highestLabel => 'Höchste';

  @override
  String get lowestLabel => 'Niedrigste';

  @override
  String get glassBlurEffectsTitle => 'Glas-Weichzeichner-Effekte';

  @override
  String get glassBlurEffectsSubtitle =>
      'Sanfter Weichzeichner auf Glaspanelen und Dialogen – verbraucht mehr Rechenleistung. Auf älteren Geräten für flüssigere Leistung deaktivieren.';

  @override
  String get tourBalanceCardTitle => 'Ihr Kontostand';

  @override
  String get tourBalanceCardDesc =>
      'Tippen für Einnahmen- und Ausgabendetails. Lange drücken, um den Anfangssaldo zu ändern.';

  @override
  String get tourAddIncomeTitle => 'Einnahme hinzufügen';

  @override
  String get tourAddIncomeDesc => 'Erfassen Sie Geld, das Sie erhalten haben.';

  @override
  String get tourMicTitle => 'Per Sprache erfassen';

  @override
  String get tourMicDesc =>
      'Taste gedrückt halten, Betrag und Zweck nennen und loslassen – es wird automatisch gespeichert.';

  @override
  String get tourAddExpenseTitle => 'Ausgabe hinzufügen';

  @override
  String get tourAddExpenseDesc =>
      'Erfassen Sie Geld, das Sie ausgegeben haben.';

  @override
  String get tourAddPersonTitle => 'Person hinzufügen';

  @override
  String get tourAddPersonDesc =>
      'Behalten Sie im Blick, was Sie einander schulden.';

  @override
  String get tourPersonCardTitle => 'Kontobuch öffnen';

  @override
  String get tourPersonCardDesc =>
      'Tippen Sie auf eine Karte, um den gesamten Verlauf mit dieser Person zu sehen und abzurechnen.';

  @override
  String get tourPayNowTitle => 'Begleichen';

  @override
  String get tourPayNowDesc => 'Zahlen Sie Ihre Schulden direkt per UPI.';

  @override
  String get tourEditPersonTitle => 'Person bearbeiten';

  @override
  String get tourEditPersonDesc => 'Ändern Sie Name oder Foto.';

  @override
  String get tourDeletePersonTitle => 'Vorsicht – langes Drücken löscht';

  @override
  String get tourDeletePersonDesc =>
      'Wenn Sie diesen Kopfbereich lange drücken, werden die Person und ihr Verlauf dauerhaft gelöscht. Vorher werden Sie um Bestätigung gebeten.';

  @override
  String get tourDeleteTxTitle => 'Lange drücken zum Löschen';

  @override
  String get tourDeleteTxDesc =>
      'Tippen Sie auf eine Transaktion, um sie zu bearbeiten, oder drücken Sie lange, um sie zu löschen.';

  @override
  String get replayTipsTitle => 'Tipps erneut anzeigen';

  @override
  String get replayTipsSubtitle =>
      'Spielt die Hinweis-Touren auf jedem Bildschirm erneut ab.';

  @override
  String get replayTipsDone =>
      'Die Tipps erscheinen beim nächsten Öffnen dieser Bildschirme erneut.';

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
  String get importSmsTitle => 'Aus SMS importieren';

  @override
  String get importSmsSubtitle =>
      'Frühere Transaktionen im SMS-Posteingang finden';

  @override
  String get importRangeAllTitle => 'Alle Nachrichten';

  @override
  String get importRangeAllDesc => 'Gesamten SMS-Posteingang durchsuchen';

  @override
  String get importRangeDateTitle => 'Ab einem Datum';

  @override
  String get importRangeDateDesc => 'Ab einem Datum bis heute durchsuchen';

  @override
  String get importPickDateHelp => 'Nachrichten importieren ab';

  @override
  String get importScanning => 'Nachrichten werden durchsucht…';

  @override
  String get importNothingFound => 'Keine neuen Transaktionen gefunden';

  @override
  String get importNothingFoundDesc =>
      'Keine Nachricht in diesem Zeitraum wurde von der automatischen Erkennung erfasst oder sie ist bereits in Ihrem Verlauf.';

  @override
  String get importPermissionTitle => 'SMS-Zugriff erforderlich';

  @override
  String get importPermissionDesc =>
      'Erlauben Sie den SMS-Zugriff, damit Aspends Ihre Bank- und Zahlungsnachrichten finden kann.';

  @override
  String importFoundCount(int count) {
    return '$count gefunden';
  }

  @override
  String get importSelectAll => 'Alle auswählen';

  @override
  String get importDeselectAll => 'Alle abwählen';

  @override
  String importConfirmButton(int count) {
    return '$count Ausgewählte importieren';
  }

  @override
  String importDone(int count) {
    return 'Import abgeschlossen: $count hinzugefügt';
  }

  @override
  String get tourWalletsTitle => 'Ihre Konten';

  @override
  String get tourWalletsDesc =>
      'Wischen Sie, um den Saldo jedes Kontos zu sehen; die Liste darunter wird gefiltert. Lange drücken zum Umbenennen oder Löschen. Die letzte Karte fügt ein Konto hinzu.';

  @override
  String get tourDetectionTitle => 'Automatische Erkennung';

  @override
  String get tourDetectionDesc =>
      'Bank-SMS und Zahlungsbenachrichtigungen werden automatisch erfasst. Tippen Sie, um das Protokoll zu prüfen.';

  @override
  String get tourSearchTitle => 'Suchen & Filtern';

  @override
  String get tourSearchDesc =>
      'Durchsuchen Sie Ihre Transaktionen oder sortieren und filtern Sie mit der Filtertaste nach Kategorie oder Konto.';

  @override
  String get tourHomeTxTitle => 'Transaktionsdetails';

  @override
  String get tourHomeTxDesc =>
      'Tippen Sie auf eine Transaktion, um Details zu sehen und sie zu bearbeiten oder zu löschen.';

  @override
  String get tourPeopleSearchTitle => 'Suchen & Sortieren';

  @override
  String get tourPeopleSearchDesc =>
      'Suchen Sie eine Person nach Namen oder sortieren Sie mit der Filtertaste nach Name oder Saldo.';

  @override
  String get tourPersonSummaryTitle => 'Wer schuldet wem';

  @override
  String get tourPersonSummaryDesc =>
      'Zeigt, ob die Person Ihnen etwas schuldet oder Sie ihr, sowie die laufende Summe.';

  @override
  String get tourRequestMoneyTitle => 'Geld anfordern';

  @override
  String get tourRequestMoneyDesc =>
      'Zeigen Sie einen UPI-QR-Code, damit die Person sofort zahlen kann.';

  @override
  String get tourPersonSortTitle => 'Verlauf sortieren';

  @override
  String get tourPersonSortDesc =>
      'Sortieren Sie nach neuesten, ältesten, höchsten oder niedrigsten Beträgen.';

  @override
  String get tourPersonActionsTitle => 'Hinzufügen & Ausgleichen';

  @override
  String get tourPersonActionsDesc =>
      'Tippen Sie auf +, wenn die Person Ihnen mehr schuldet, oder auf −, wenn Sie ihr mehr schulden. „Saldo ausgleichen“ gleicht die Summe aus.';

  @override
  String get tourChartsRangeTitle => 'Zeitraum wählen';

  @override
  String get tourChartsRangeDesc =>
      'Wechseln Sie zwischen Alle, Tag, Woche, Monat und Jahr – alles darunter passt sich an.';

  @override
  String get tourChartsStatsTitle => 'Einnahmen & Ausgaben';

  @override
  String get tourChartsStatsDesc =>
      'Tippen Sie auf eine Karte, um die Transaktionen hinter der Summe zu sehen.';

  @override
  String get tourChartsTabsTitle => 'Diagramme erkunden';

  @override
  String get tourChartsTabsDesc =>
      'Tippe auf einen Balken für die Zahlen und weiter unten auf eine Kategorie, um den Verlauf zu filtern.';

  @override
  String get tourSettingsSearchTitle => 'Einstellungen durchsuchen';

  @override
  String get tourSettingsSearchDesc =>
      'Tippen Sie, um direkt zu einer Einstellung zu springen.';

  @override
  String get tourSettingsDetectionTitle => 'Automatische Erkennung';

  @override
  String get tourSettingsDetectionDesc =>
      'Aktivieren Sie die automatische Erkennung per Bank-SMS und Benachrichtigungen. Alles bleibt auf Ihrem Telefon.';

  @override
  String get tourSettingsBackupTitle => 'Daten sichern';

  @override
  String get tourSettingsBackupDesc =>
      'Es gibt kein Konto und keinen Server – erstellen Sie hier eine vollständige Sicherung, um Ihre Daten zu schützen.';

  @override
  String get tourSettingsReplayTitle => 'Tipps erneut ansehen';

  @override
  String get tourSettingsReplayDesc =>
      'Tippen Sie hier jederzeit, um alle Touren erneut zu sehen.';

  @override
  String get budgets => 'Budgets';

  @override
  String get categoryBudgets => 'Kategorie-Budgets';

  @override
  String get categoryBudgetsDesc =>
      'Ausgabenlimit für jede Kategorie festlegen';

  @override
  String categoryBudgetsCount(int count) {
    return 'Aktive Budgets: $count';
  }

  @override
  String get addBudget => 'Budget hinzufügen';

  @override
  String get editBudget => 'Budget bearbeiten';

  @override
  String get periodWeekly => 'Wöchentlich';

  @override
  String get periodMonthly => 'Monatlich';

  @override
  String get periodYearly => 'Jährlich';

  @override
  String budgetSpentOf(String spent, String limit) {
    return '$spent von $limit';
  }

  @override
  String budgetLeft(String amount) {
    return '$amount übrig';
  }

  @override
  String budgetDaysLeft(int count) {
    return 'Verbleibende Tage in diesem Zeitraum: $count';
  }

  @override
  String budgetDailyAllowance(String amount) {
    return 'Du kannst $amount pro Tag ausgeben';
  }

  @override
  String get budgetNoBudgetsTitle => 'Noch keine Kategorie-Budgets';

  @override
  String get budgetNoBudgetsDesc =>
      'Lege ein Limit für eine Kategorie fest und sieh, was beim Ausgeben übrig bleibt.';

  @override
  String get budgetDuplicate =>
      'Für diese Kategorie gibt es in diesem Zeitraum bereits ein Budget';

  @override
  String get budgetSaved => 'Budget gespeichert';

  @override
  String get deleteBudgetTitle => 'Dieses Budget löschen?';

  @override
  String get deleteBudgetDesc => 'Deine Transaktionen bleiben unverändert.';

  @override
  String get selectCategoryPrompt => 'Kategorie auswählen';

  @override
  String get budgetBiggestExpenses => 'Größte Ausgaben';

  @override
  String get budgetNoSpendingYet => 'In diesem Zeitraum noch keine Ausgaben';

  @override
  String get backupProtectTitle => 'Dieses Backup schützen?';

  @override
  String get backupProtectDesc =>
      'Füge ein Passwort hinzu, um die Datei zu verschlüsseln, oder lass es leer, um ohne zu speichern. Ein vergessenes Passwort kann nicht wiederhergestellt werden.';

  @override
  String get backupPasswordOptionalLabel => 'Passwort (optional)';

  @override
  String get backupPasswordRepeatLabel => 'Passwort wiederholen';

  @override
  String get backupPasswordMismatch => 'Die Passwörter stimmen nicht überein';

  @override
  String get backupPasswordTooShort => 'Mindestens 8 Zeichen verwenden';

  @override
  String get backupCreateAction => 'Backup erstellen';

  @override
  String get backupPasswordNeededTitle => 'Backup-Passwort';

  @override
  String get backupPasswordNeededDesc => 'Dieses Backup ist passwortgeschützt.';

  @override
  String get backupPasswordWrong =>
      'Mit diesem Passwort ließ sich das Backup nicht öffnen';

  @override
  String get passwordLabel => 'Passwort';

  @override
  String get restoreAction => 'Wiederherstellen';

  @override
  String get goals => 'Ziele';

  @override
  String get goalsDesc => 'Für etwas sparen und Gekauftes abhaken';

  @override
  String goalsCount(int count) {
    return 'Ziele: $count';
  }

  @override
  String get addGoal => 'Ziel hinzufügen';

  @override
  String get editGoal => 'Ziel bearbeiten';

  @override
  String get goalTitleLabel => 'Wofür ist es?';

  @override
  String get goalTargetLabel => 'Zielbetrag (optional)';

  @override
  String get goalTargetHelp =>
      'Leer lassen, um die Summe der Checkliste zu verwenden';

  @override
  String get goalDeadlineLabel => 'Zieldatum';

  @override
  String get goalNoDeadline => 'Kein Zieldatum';

  @override
  String get goalNoGoalsTitle => 'Noch keine Ziele';

  @override
  String get goalNoGoalsDesc =>
      'Erstelle ein Ziel für eine Reise, ein Gadget oder eine Hochzeit, liste auf, was du brauchst, und sieh zu, wie es sich füllt.';

  @override
  String get goalSaved => 'Ziel gespeichert';

  @override
  String get deleteGoalTitle => 'Dieses Ziel löschen?';

  @override
  String get deleteGoalDesc =>
      'Die zugehörige Checkliste wird ebenfalls gelöscht.';

  @override
  String goalFundedOf(String funded, String target) {
    return '$funded von $target';
  }

  @override
  String get goalSavedLabel => 'Zurückgelegt';

  @override
  String get goalBoughtLabel => 'Gekauft';

  @override
  String get goalRemainingLabel => 'Noch nötig';

  @override
  String goalPerMonth(String amount) {
    return 'Lege $amount pro Monat zurück, um es rechtzeitig zu schaffen';
  }

  @override
  String goalDaysLeft(int count) {
    return 'Verbleibende Tage: $count';
  }

  @override
  String get goalOverdue => 'Zieldatum überschritten';

  @override
  String get goalReached => 'Ziel erreicht';

  @override
  String get goalUpdateSavings => 'Erspartes aktualisieren';

  @override
  String get goalSavingsLabel => 'Zurückgelegter Betrag';

  @override
  String get goalChecklist => 'Checkliste';

  @override
  String goalChecklistProgress(int done, int total) {
    return '$done von $total erledigt';
  }

  @override
  String get addItem => 'Eintrag hinzufügen';

  @override
  String get editItem => 'Eintrag bearbeiten';

  @override
  String get goalItemTitleLabel => 'Eintrag';

  @override
  String get goalItemPriceLabel => 'Preis (optional)';

  @override
  String get goalItemLinkLabel => 'Geschäft oder Link (optional)';

  @override
  String get goalNoItems => 'Noch nichts auf der Checkliste';

  @override
  String get goalItemRequired => 'Namen eingeben';

  @override
  String get sortAdded => 'Reihenfolge des Hinzufügens';

  @override
  String get sortPendingFirst => 'Offene zuerst';

  @override
  String get sortCheapest => 'Günstigste';

  @override
  String get sortMostExpensive => 'Teuerste';

  @override
  String get goalLogExpense => 'Als Ausgabe erfassen';

  @override
  String goalItemBought(String title) {
    return '„$title“ als gekauft markiert';
  }

  @override
  String get pinGoal => 'Auf Startseite anheften';

  @override
  String get unpinGoal => 'Von Startseite lösen';

  @override
  String get openLink => 'Link öffnen';

  @override
  String get paste => 'Einfügen';

  @override
  String get netFlowTitle => 'Nettofluss';

  @override
  String get netFlowDesc => 'Laufende Summe aus Einnahmen minus Ausgaben';

  @override
  String get netFlowNeedsMoreDays =>
      'Füge Transaktionen an mehr als einem Tag hinzu, um den Trend zu sehen';

  @override
  String get savingsRate => 'Sparquote';

  @override
  String get spendingVsPrevious => 'Ausgaben ggü. Vorperiode';

  @override
  String get recurringTitle => 'Wiederkehrende Buchungen';

  @override
  String get recurringDesc =>
      'Miete, Gehalt, Abos – automatisch zum Termin erfasst';

  @override
  String recurringCount(int count) {
    return 'Aktiv: $count';
  }

  @override
  String get addRecurring => 'Wiederkehrend hinzufügen';

  @override
  String get editRecurring => 'Wiederkehrend bearbeiten';

  @override
  String get recurringNameLabel => 'Name (z. B. Miete)';

  @override
  String get recurringNextDateLabel => 'Nächster Termin';

  @override
  String get recurringEndDateLabel => 'Endet';

  @override
  String get recurringNoEnd => 'Nie';

  @override
  String get recurringAutoPostTitle => 'Automatisch hinzufügen';

  @override
  String get recurringAutoPostOnDesc =>
      'Wird am Termin in deinen Transaktionen erfasst';

  @override
  String get recurringAutoPostOffDesc =>
      'Du wirst erinnert und kannst sie erfassen oder überspringen';

  @override
  String get recurringSaved => 'Wiederkehrende Buchung gespeichert';

  @override
  String get deleteRecurringTitle => 'Diese wiederkehrende Buchung löschen?';

  @override
  String get deleteRecurringDesc =>
      'Bereits hinzugefügte Transaktionen bleiben erhalten.';

  @override
  String get recurringEmptyTitle => 'Noch nichts Wiederkehrendes';

  @override
  String get recurringEmptyDesc =>
      'Füge Miete, Gehalt oder ein Abo einmal hinzu, und es wird immer zum Termin erfasst.';

  @override
  String get recurringDueNow => 'Jetzt fällig';

  @override
  String get recurringAllRules => 'Alle wiederkehrenden';

  @override
  String recurringWaitingCount(int count) {
    return 'Offene Termine: $count';
  }

  @override
  String get recurringRecordNow => 'Erfassen';

  @override
  String get recurringRecorded => 'Transaktion erfasst';

  @override
  String recurringNextOn(String date) {
    return 'Nächste: $date';
  }

  @override
  String get recurringPaused => 'Pausiert';

  @override
  String recurringDueTitle(String name) {
    return 'Heute fällig: $name';
  }

  @override
  String recurringPostedCount(int count) {
    return 'Erfasste wiederkehrende Buchungen: $count';
  }

  @override
  String get periodDaily => 'Täglich';

  @override
  String get selectAccountPrompt => 'Konto auswählen';

  @override
  String get remindersSection => 'Erinnerungen & Wiederkehrendes';

  @override
  String get dailyReminderSettingTitle => 'Tägliche Erinnerung';

  @override
  String dailyReminderSettingDesc(String time) {
    return 'Jeden Tag um $time';
  }

  @override
  String get dailyReminderOffDesc =>
      'Lass dich ans Erfassen deiner Ausgaben erinnern';

  @override
  String get dailyReminderTitle => 'Heutige Ausgaben erfassen';

  @override
  String get dailyReminderBody =>
      'Nimm dir einen Moment, um die heutigen Transaktionen hinzuzufügen.';

  @override
  String get remindersChannelName => 'Erinnerungen';

  @override
  String get notificationsDenied =>
      'Benachrichtigungen für Aspends sind deaktiviert. Erlaube sie in den Systemeinstellungen, um Erinnerungen zu erhalten.';

  @override
  String get subcategoryOfLabel => 'Unterkategorie von';

  @override
  String get subcategoryNone => 'Keine (oberste Ebene)';

  @override
  String budgetIncludes(String names) {
    return 'Enthält: $names';
  }

  @override
  String walletCurrencyTitle(String wallet) {
    return 'Währung für $wallet';
  }

  @override
  String get walletCurrencyDesc =>
      'Beträge in diesem Wallet werden in dieser Währung eingegeben und angezeigt.';

  @override
  String exchangeRateLabel(String code, String base) {
    return '1 $code in $base';
  }

  @override
  String get exchangeRateHelp =>
      'Wird genutzt, um dieses Wallet in Summen, Budgets und Diagramme einzubeziehen. Es wird nichts online abgerufen – aktualisiere ihn jederzeit.';

  @override
  String get exchangeRateInvalid => 'Kurs größer als null eingeben';

  @override
  String get walletCurrencySaved => 'Wallet-Währung aktualisiert';

  @override
  String get appColorDefault => 'Standard';

  @override
  String get adaptiveColorDesc =>
      'Verwendet deine Systemfarben. Ab Android 12 richten sie sich nach deinem Hintergrundbild.';

  @override
  String get netLabel => 'Netto';

  @override
  String get incomeVsSpendingTitle => 'Einnahmen und Ausgaben';

  @override
  String get spendingByCategoryTitle => 'Ausgaben nach Kategorie';

  @override
  String get spendingByCategoryDesc =>
      'Tippe auf eine Kategorie, um den Verlauf zu filtern';

  @override
  String get weekdayTitle => 'Wann du ausgibst';

  @override
  String get weekdayDesc => 'Gesamtausgaben nach Wochentag';

  @override
  String showAll(int count) {
    return 'Alle $count anzeigen';
  }

  @override
  String get showLess => 'Weniger anzeigen';

  @override
  String get vsPreviousPeriod => 'ggü. Vorperiode';

  @override
  String get previousPeriod => 'Vorheriger Zeitraum';

  @override
  String get nextPeriod => 'Nächster Zeitraum';

  @override
  String get jumpToCurrent => 'Zum aktuellen Zeitraum';

  @override
  String get aboutRate => 'Bewerten';

  @override
  String get aboutShare => 'Teilen';

  @override
  String get aboutSource => 'Quellcode';

  @override
  String get aboutSupport => 'Hilfe';

  @override
  String aboutShareText(String url) {
    return 'Ich behalte meine Ausgaben mit Aspends im Blick – privat, offline und kostenlos: $url';
  }

  @override
  String get aboutVersion => 'Version';

  @override
  String get aboutVersionCopied => 'Version kopiert';

  @override
  String navTabSemantic(String label) {
    return 'Tab $label';
  }

  @override
  String get pressBackAgainToExit => 'Zum Beenden erneut auf Zurück tippen';
}
