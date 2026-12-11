// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for French (`fr`).
class AppLocalizationsFr extends AppLocalizations {
  AppLocalizationsFr([String locale = 'fr']) : super(locale);

  @override
  String get appName => 'Aspends';

  @override
  String get appTagline => 'Dépenses intelligentes, simplifiées.';

  @override
  String get totalBalance => 'Solde total';

  @override
  String get income => 'Revenu';

  @override
  String get expense => 'Frais';

  @override
  String get monthlyBudget => 'Budget mensuel';

  @override
  String get transactions => 'Transactions';

  @override
  String get recentTransactions => 'Transactions récentes';

  @override
  String get seeAll => 'Tout voir';

  @override
  String get settings => 'Paramètres';

  @override
  String get language => 'Langue';

  @override
  String get theme => 'Thème';

  @override
  String get darkMode => 'Mode sombre';

  @override
  String get lightMode => 'Mode lumière';

  @override
  String get systemDefault => 'Système par défaut';

  @override
  String get adaptiveColor => 'Couleur adaptative';

  @override
  String get customColor => 'Couleur personnalisée';

  @override
  String get backup => 'Sauvegarde et restauration';

  @override
  String get export => 'Exporter des données';

  @override
  String get import => 'Importer des données';

  @override
  String get privacyPolicy => 'politique de confidentialité';

  @override
  String get telegramSupport => 'Prise en charge des télégrammes';

  @override
  String get addTransaction => 'Ajouter une transaction';

  @override
  String get editTransaction => 'Modifier la transaction';

  @override
  String get deleteTransaction => 'Supprimer la transaction';

  @override
  String get amount => 'Montant';

  @override
  String get category => 'Catégorie';

  @override
  String get account => 'Compte';

  @override
  String get date => 'Date';

  @override
  String get note => 'Remarque (facultatif)';

  @override
  String get save => 'Sauvegarder';

  @override
  String get cancel => 'Annuler';

  @override
  String get delete => 'Supprimer';

  @override
  String get search => 'Rechercher des opérations...';

  @override
  String get noTransactions => 'Aucune transaction trouvée';

  @override
  String get voiceInput => 'Entrée vocale';

  @override
  String get speechUnavailable => 'Reconnaissance vocale indisponible';

  @override
  String get microPermissionDenied => 'Autorisation du microphone refusée';

  @override
  String get microPermissionTitle => 'Accès au microphone requis';

  @override
  String get microPermissionDesc =>
      'Aspends a besoin d\'accéder au microphone pour vous permettre de saisir les détails des transactions par commandes vocales. Vos entrées vocales sont traitées entièrement hors ligne sur votre appareil et ne sont jamais téléchargées ni partagées.';

  @override
  String get microPermissionGrant => 'Activer la voix';

  @override
  String get appearance => 'Apparence';

  @override
  String get security => 'Sécurité';

  @override
  String get autoDetection => 'Détection automatique des transactions';

  @override
  String get backupExport => 'Sauvegarde et exportation';

  @override
  String get dataManagement => 'Gestion des données';

  @override
  String get budgetingBalance => 'Budgétisation et équilibre';

  @override
  String get customDropdowns => 'Éléments déroulants personnalisés';

  @override
  String get appInformation => 'Informations sur l\'application';

  @override
  String get developedBy => 'Développé avec ❤️ par Sthrnilshaa';

  @override
  String get chooseTheme => 'Choisissez votre thème préféré';

  @override
  String get appLock => 'Verrouillage d\'application';

  @override
  String get appLockDesc =>
      'Exiger l\'authentification de l\'appareil pour ouvrir l\'application';

  @override
  String get upiId => 'Identifiant UPI';

  @override
  String get upiIdDesc =>
      'Définissez votre identifiant UPI pour les demandes d\'argent';

  @override
  String get upiName => 'Nom d\'affichage';

  @override
  String get upiNameDesc => 'Facultatif : Nom affiché dans la demande UPI';

  @override
  String get personUpiIdHelp =>
      'UPI est le réseau de paiement instantané de l\'Inde (format : name@bank). Ce champ n\'apparaît que lorsque la devise de l\'application est la roupie indienne (₹).';

  @override
  String get analytics => 'Analytique';

  @override
  String get people => 'Personnes';

  @override
  String get charts => 'Graphiques';

  @override
  String get sortBy => 'Trier par';

  @override
  String get holdToRecord => 'Conserver pour enregistrer la transaction';

  @override
  String get couldNotFindAmount =>
      'Impossible de trouver le montant. Essayez : « J’ai dépensé 500 en nourriture »';

  @override
  String savedAmount(String amount, String category) {
    return '$amount enregistré pour $category';
  }

  @override
  String logsDeleted(int count) {
    return '$count journaux supprimés';
  }

  @override
  String patternsIgnored(int count) {
    return 'Modèles $count ignorés de manière permanente';
  }

  @override
  String transactionsCount(int count) {
    return '$count transactions';
  }

  @override
  String get recheckComplete => 'Revérification terminée';

  @override
  String get aboutApp => 'À propos d\'Aspends';

  @override
  String get developerDesigner => 'Développeur et concepteur';

  @override
  String get leadDesigner => 'Concepteur principal';

  @override
  String get developer => 'Promoteur';

  @override
  String get supportLegal => 'Assistance et informations juridiques';

  @override
  String get privacyPolicyDesc =>
      'Lire notre document de politique de confidentialité';

  @override
  String get helpSupport => 'Aide et assistance';

  @override
  String get telegramSupportDesc =>
      'Rejoignez notre télégramme pour obtenir de l\'aide';

  @override
  String get projectInfo => 'Informations sur le projet';

  @override
  String get openSource => 'Source ouverte';

  @override
  String get openSourceDesc => 'Fièrement open source sur GitHub';

  @override
  String get licenses => 'Licences open source';

  @override
  String get licensesDesc =>
      'Afficher les licences tierces utilisées dans cette application';

  @override
  String get rateApp => 'Taux Aspend';

  @override
  String get rateAppDesc => 'Soutenez-nous avec une note de 5 étoiles';

  @override
  String get couldNotLaunchUrl => 'Impossible d\'ouvrir le lien';

  @override
  String errorWithDetails(String error) {
    return 'Erreur : $error';
  }

  @override
  String get madeWithLove => 'Fait avec ❤️ pour de meilleures finances';

  @override
  String get howAspendWorks => 'COMMENT FONCTIONNE ASPEND';

  @override
  String get howItWorksTitle1 => '1. Interception intelligente';

  @override
  String get howItWorksDesc1 =>
      'Un service d\'arrière-plan sécurisé et optimisé pour la batterie écoute les SMS entrants et les notifications bancaires.';

  @override
  String get howItWorksTitle2 => '2. Analyse locale sans cloud';

  @override
  String get howItWorksDesc2 =>
      'Des algorithmes intelligents hors ligne extraient instantanément les montants, les catégories et les commerçants, à 100 % sur votre appareil.';

  @override
  String get howItWorksTitle3 => '3. Récupération automatique hors ligne';

  @override
  String get howItWorksDesc3 =>
      'Chaque fois que vous ouvrez ou reprenez Aspend, il analyse automatiquement l\'historique des transactions manquées pendant votre absence.';

  @override
  String get howItWorksTitle4 => '4. Verrouillage de confidentialité ultime';

  @override
  String get howItWorksDesc4 =>
      'Pas de serveurs, pas de requêtes Web. Vos données financières sont protégées localement dans le stockage Hive crypté.';

  @override
  String get autoDetectionSetup => 'Configuration de la détection automatique';

  @override
  String get autoDetectionSetupDesc =>
      'Pour détecter automatiquement les transactions, Aspends a besoin de l\'autorisation SMS. L\'accès aux notifications est facultatif et capte aussi les alertes des applis de paiement. Tout est lu sur votre appareil, entièrement hors ligne : vos messages ne sont jamais envoyés ni partagés.';

  @override
  String get notificationAccess => '2. Accès aux notifications (facultatif)';

  @override
  String get notificationAccessDesc =>
      'Nous permet de lire les alertes de transaction des applications bancaires et de paiement.';

  @override
  String get smsPermission => '1. Autorisation SMS';

  @override
  String get smsPermissionDesc =>
      'Permet de lire les SMS de transaction de votre banque.';

  @override
  String get finishSetup => 'Terminer la configuration';

  @override
  String get grant => 'Accorder';

  @override
  String get appNameShort => 'Aspends';

  @override
  String get splashTagline => 'Gestion intelligente de l\'argent';

  @override
  String get budget => 'Budget';

  @override
  String overBudgetBy(String amount) {
    return '⚠️ Dépassé de $amount';
  }

  @override
  String get balanceDetailsTitle => 'Détails du solde';

  @override
  String get editBalanceTitle => 'Modifier le solde';

  @override
  String get tapHoldToEditBalance =>
      'Appuyez de manière prolongée pour modifier le solde';

  @override
  String get longPressBalanceCardHint =>
      'Appuyez longuement sur la carte de solde sur l\'écran d\'accueil';

  @override
  String get newBalanceLabel => 'Nouvel équilibre';

  @override
  String get viewAll => 'Voir tout';

  @override
  String get searchHint => 'Rechercher des catégories ou des notes...';

  @override
  String get emptyWalletTitle => 'Votre portefeuille est silencieux';

  @override
  String get emptyWalletDesc =>
      'Commencez par ajouter une transaction manuellement ou activez la détection automatique pour suivre vos dépenses sans effort.';

  @override
  String get addPerson => 'Ajouter une personne';

  @override
  String get addNewPerson => 'Ajouter une nouvelle personne';

  @override
  String get editPerson => 'Modifier une personne';

  @override
  String get addPhoto => 'Ajouter une photo';

  @override
  String get personName => 'Nom de la personne';

  @override
  String get youGet => 'Vous possédez';

  @override
  String get youGive => 'Vous empruntez';

  @override
  String get youWillGet => 'Vous deviendrez propriétaire';

  @override
  String get youWillGive => 'Vous emprunterez';

  @override
  String get noPeopleYet => 'Aucune personne ajoutée pour l\'instant';

  @override
  String get searchPeople => 'Rechercher des personnes...';

  @override
  String get enterNameHint =>
      'Entrez le nom de la personne avec laquelle vous souhaitez suivre les transactions';

  @override
  String get updateDetailsHint => 'Mettre à jour les détails de cette personne';

  @override
  String get expenses => 'Dépenses';

  @override
  String get history => 'Histoire';

  @override
  String get overview => 'Aperçu';

  @override
  String get trends => 'Tendances';

  @override
  String get categories => 'Catégories';

  @override
  String get noDataFound => 'Aucun enregistrement de données trouvé';

  @override
  String get appColor => 'Couleur de l\'application';

  @override
  String get selectColor =>
      'Sélectionnez une couleur d\'application personnalisée';

  @override
  String get welcomeTitle => 'Bienvenue sur Aspends Tracker';

  @override
  String get welcomeSubtitle => 'Votre compagnon de finances personnelles';

  @override
  String get welcomeDesc =>
      'Suivez vos revenus, vos dépenses et gérez votre argent en toute simplicité. Restez au top de vos objectifs financiers.';

  @override
  String get smartTrackingTitle => 'Suivi intelligent des transactions';

  @override
  String get smartTrackingSubtitle => 'Organisez vos finances';

  @override
  String get smartTrackingDesc =>
      'Classez les transactions, ajoutez des notes et obtenez des informations détaillées sur vos habitudes de dépenses.';

  @override
  String get peopleTrackingTitle => 'Suivi de personne à personne';

  @override
  String get peopleTrackingSubtitle => 'Gérer les dépenses partagées';

  @override
  String get peopleTrackingDesc =>
      'Suivez l’argent que vous devez ou que d’autres vous doivent. Parfait pour les colocataires, les amis et la famille.';

  @override
  String get analyticsTitle => 'De belles analyses';

  @override
  String get analyticsSubtitle => 'Visualisez vos données';

  @override
  String get analyticsDesc =>
      'Les tableaux et graphiques vous aident à comprendre vos habitudes de dépenses et vos tendances financières.';

  @override
  String get offlineTitle => 'Entièrement hors ligne';

  @override
  String get offlineSubtitle => 'Vos données restent privées';

  @override
  String get offlineDesc =>
      'Toutes vos données financières sont stockées localement sur votre appareil. Pas d\'Internet requis, confidentialité totale.';

  @override
  String get autoDetectTitle => 'Détection automatique des transactions';

  @override
  String get autoDetectSubtitle => 'Intelligent et automatisé';

  @override
  String get autoDetectDesc =>
      'Détectez automatiquement les transactions à partir des notifications bancaires. Plus de saisie manuelle, vos transactions sont capturées instantanément !';

  @override
  String get readyTitle => 'Prêt à commencer ?';

  @override
  String get readySubtitle => 'Commençons votre voyage';

  @override
  String get readyDesc =>
      'Vous êtes prêt ! Commencez à suivre vos finances et prenez le contrôle de votre argent dès aujourd\'hui.';

  @override
  String get introFeaturesLabel => 'Ce que vous pouvez faire';

  @override
  String get introCurrencyTitle => 'Choisissez votre devise';

  @override
  String get introCurrencySubtitle => 'Chaque montant, dans votre devise';

  @override
  String get introCurrencyDesc =>
      'Choisissez la devise que vous utilisez au quotidien. Nous formaterons chaque montant en conséquence — vous pourrez la changer à tout moment dans les Paramètres.';

  @override
  String get introCurrencyDetectedLabel => 'Détectée depuis votre appareil';

  @override
  String get introTrustOffline => '100 % sur l\'appareil';

  @override
  String get introTrustPrivate => 'Rien n\'est jamais envoyé en ligne';

  @override
  String get introTrustControl => 'Désactivable à tout moment';

  @override
  String get introAutoDetectOffLabel => 'Détection automatique désactivée';

  @override
  String get settingUpApp => 'Configuration de votre application...';

  @override
  String get skip => 'Sauter';

  @override
  String get next => 'Suivant';

  @override
  String get getStarted => 'Commencer';

  @override
  String get requestMoney => 'Demander de l\'argent';

  @override
  String get requestMoneyTooltip => 'Demander de l\'argent via UPI';

  @override
  String get generateQr => 'Générer un QR de paiement';

  @override
  String get sortByNameAZ => 'Nom (A-Z)';

  @override
  String get sortByNameZA => 'Nom (Z-A)';

  @override
  String get sortByBalanceHighest => 'Solde (le plus élevé)';

  @override
  String get sortByBalanceLowest => 'Solde (le plus bas)';

  @override
  String get upiIdNotSet =>
      'L\'ID UPI n\'est pas défini pour cette personne. Veuillez l\'ajouter depuis la modification.';

  @override
  String get couldNotFindUpiApp =>
      'Impossible de trouver une application de paiement UPI';

  @override
  String get noTransactionsYet => 'Aucune transaction pour l\'instant';

  @override
  String get addFirstTransaction =>
      'Ajoutez votre première transaction avec la personne';

  @override
  String get settleBalance => 'Régler le solde';

  @override
  String settleBalanceDesc(String amount) {
    return 'Cela ajoutera une transaction de $amount pour ramener le solde à zéro. Continuer?';
  }

  @override
  String get settle => 'Régler';

  @override
  String get deletePerson => 'Supprimer une personne';

  @override
  String deletePersonDesc(String name) {
    return 'Êtes-vous sûr de vouloir supprimer $name ? Cette action ne peut pas être annulée.';
  }

  @override
  String get deleteTransactionDesc =>
      'Êtes-vous sûr de vouloir supprimer cette transaction ?';

  @override
  String get update => 'Mise à jour';

  @override
  String get sortTransactionsBy => 'Trier les transactions par';

  @override
  String get sortByDateRecent => 'Date (récente)';

  @override
  String get sortByDateOldest => 'Date (la plus ancienne)';

  @override
  String get sortByAmountHighest => 'Montant (le plus élevé)';

  @override
  String get sortByAmountLowest => 'Montant (le plus bas)';

  @override
  String get rangeAll => 'Tous';

  @override
  String get rangeDay => 'Jour';

  @override
  String get rangeWeek => 'Semaine';

  @override
  String get rangeMonth => 'Mois';

  @override
  String get rangeYear => 'Année';

  @override
  String get topCategory => 'Catégorie supérieure';

  @override
  String get noSpending => 'Aucune dépense';

  @override
  String get avgDailySpend => 'Moy. Dépense quotidienne';

  @override
  String get perDay => 'Par jour';

  @override
  String get monitoredApps => 'Applications surveillées';

  @override
  String get searchAppsHint =>
      'Rechercher des applications de paiement ou bancaires...';

  @override
  String get noEligibleApps => 'Aucune application éligible trouvée';

  @override
  String get noAppsMatchSearch =>
      'Aucune application ne correspond à votre recherche';

  @override
  String get unknownApp => 'Application inconnue';

  @override
  String errorLoadingApps(String error) {
    return 'Erreur lors du chargement des applications : $error';
  }

  @override
  String selectedCount(int count) {
    return '$count Sélectionné';
  }

  @override
  String get ignorePatternsTooltip => 'Ignorer les modèles';

  @override
  String get deleteSelectedTooltip => 'Supprimer la sélection';

  @override
  String get clearHistoryTitle => 'Effacer l\'historique ?';

  @override
  String get clearHistoryDesc =>
      'Cela supprimera tous les journaux de détection enregistrés.';

  @override
  String get clear => 'Clair';

  @override
  String get transactionDetected => 'Transaction détectée';

  @override
  String get notificationLogged => 'Notification enregistrée';

  @override
  String get patternNotMatched => 'Le motif ne correspond pas';

  @override
  String get notificationDataTitle => 'DONNÉES DE NOTIFICATION';

  @override
  String get copiedToClipboard => 'Message copié dans le presse-papier';

  @override
  String get copy => 'COPIE';

  @override
  String get smsMessage => 'SMS';

  @override
  String get received => 'Reçu';

  @override
  String get paid => 'Payé';

  @override
  String get listeningHint => 'Écoute...';

  @override
  String get keepSpeaking => 'Continuez à parler...';

  @override
  String get done => 'Fait';

  @override
  String get fullBackupTitle => 'Sauvegarde complète';

  @override
  String get fullBackupDesc =>
      'Enregistrez toutes les données et photos de reçus dans un fichier';

  @override
  String get restoreBackupTitle => 'Restaurer une sauvegarde';

  @override
  String get restoreBackupDesc =>
      'Restaurez vos données depuis un fichier de sauvegarde';

  @override
  String get backupCompleted => 'Sauvegarde terminée !';

  @override
  String backupFailed(String error) {
    return 'Échec de la sauvegarde : $error';
  }

  @override
  String get restoreCompleted => 'Données restaurées avec succès !';

  @override
  String get restoreFailedCancelled => 'La restauration a échoué ou annulée';

  @override
  String restoreFailed(String error) {
    return 'Échec de la restauration : $error';
  }

  @override
  String get pdfExported => 'PDF exporté avec succès !';

  @override
  String pdfExportFailed(String error) {
    return 'Échec de l\'exportation PDF : $error';
  }

  @override
  String get peopleExported => 'Données personnelles exportées !';

  @override
  String peopleExportFailed(String error) {
    return 'Échec de l\'exportation des données personnelles : $error';
  }

  @override
  String get allDataDeleted =>
      'Toutes les données ont été supprimées avec succès !';

  @override
  String get introReset => 'Intro réinitialisée avec succès !';

  @override
  String get selectRestoreMode => 'Sélectionnez le mode de restauration';

  @override
  String get restoreModeDesc =>
      'Choisissez comment gérer les enregistrements de transactions existants lors de la restauration des données.';

  @override
  String get mergeSkipDuplicates => 'Fusionner et ignorer les doublons';

  @override
  String get mergeSkipDesc =>
      'Évitez les entrées en double tout en conservant tous les nouveaux éléments uniques.';

  @override
  String get overwriteConflicts => 'Conflits d\'écrasement et de mise à jour';

  @override
  String get overwriteConflictsDesc =>
      'Remplacez les enregistrements de transactions existants par des versions de sauvegarde en cas de conflits.';

  @override
  String get exportCsvTitle => 'Transactions d\'exportation (CSV)';

  @override
  String get exportCsvDesc => 'Exportez vos transactions au format CSV';

  @override
  String get exportCsvSuccess => 'Exportation terminée avec succès !';

  @override
  String exportCsvFailed(String error) {
    return 'Échec de l\'exportation : $error';
  }

  @override
  String get exportPeopleTitle => 'Exporter les données des personnes';

  @override
  String get exportPeopleDesc => 'Sauvegarder les transactions des personnes';

  @override
  String get exportPdfTitle => 'Exporter au format PDF';

  @override
  String get exportPdfDesc => 'Générer des rapports PDF';

  @override
  String get biometricNotSupported =>
      'L\'authentification biométrique n\'est pas prise en charge sur cet appareil';

  @override
  String get noBiometricMethods =>
      'Aucune méthode d\'authentification biométrique disponible';

  @override
  String get authenticateReason =>
      'Authentifiez-vous pour activer le verrouillage de l\'application';

  @override
  String get authFailedAppLockNotEnabled =>
      'Échec de l\'authentification. Verrouillage de l\'application non activé.';

  @override
  String get appLockEnabledSuccess =>
      'Verrouillage de l\'application activé avec succès';

  @override
  String get appLockDisabledSuccess =>
      'Verrouillage de l\'application désactivé avec succès';

  @override
  String get failedToEnableAppLock =>
      'Échec de l\'activation du verrouillage de l\'application';

  @override
  String get failedToDisableAppLock =>
      'Échec de la désactivation du verrouillage de l\'application';

  @override
  String get pickAppColor => 'Choisir la couleur de l\'application';

  @override
  String get reset => 'Réinitialiser';

  @override
  String get selectAction => 'Sélectionner';

  @override
  String get appColorResetDefault =>
      'Couleur de l\'application réinitialisée par défaut !';

  @override
  String get deviceNotSupportBiometricsOrAuth =>
      'L\'appareil ne prend pas en charge la biométrie ou l\'authentification de l\'appareil.';

  @override
  String get appLockEnabledDot => 'Verrouillage de l\'application activé.';

  @override
  String get appLockDisabledDot => 'Verrouillage de l\'application désactivé.';

  @override
  String get cautionToUse => 'Utiliser avec précaution';

  @override
  String get autoDetectCautionDesc =>
      'Cette fonctionnalité n\'est pas parfaite à 100 %, mais elle peut fonctionner. Toutes les données de SMS et de notifications sont traitées à 100 % localement sur votre appareil pour une confidentialité absolue.';

  @override
  String get autoDetectSettingSubtitle =>
      'Détecter automatiquement les transactions à partir des notifications';

  @override
  String get permissionsRequiredNoAccess =>
      'Autorisations requises : aucun accès aux notifications ou aux SMS accordé. La détection automatique ne peut pas être activée.';

  @override
  String get noteNotificationAccessMissing =>
      'Remarque : l\'accès aux notifications est manquant. Seule la détection par SMS fonctionnera.';

  @override
  String get noteSmsPermissionMissing =>
      'Remarque : l\'autorisation SMS est manquante. Seule la détection par notification fonctionnera.';

  @override
  String get autoDetectionEnabledExclaim => 'Détection automatique activée !';

  @override
  String get autoDetectionDisabledExclaim =>
      'Détection automatique désactivée !';

  @override
  String get processRecentDataTitle => 'Traiter les données récentes';

  @override
  String get processRecentDataSubtitle =>
      'Analyser les notifications récentes à la recherche de transactions';

  @override
  String get recentDataProcessed => 'Données récentes traitées avec succès !';

  @override
  String get errorProcessingData => 'Erreur lors du traitement des données';

  @override
  String get testDetectionLogicTitle => 'Tester la logique de détection';

  @override
  String get testDetectionLogicSubtitle =>
      'Simuler une notification pour vérifier l\'analyse';

  @override
  String get showDetectionHistoryTitle => 'Afficher l\'historique de détection';

  @override
  String get showDetectionHistorySubtitle =>
      'Afficher les journaux détaillés des transactions détectées';

  @override
  String get autoDeleteUndetectedTitle =>
      'Supprimer automatiquement l\'historique non détecté';

  @override
  String get autoDeleteUndetectedSubtitle =>
      'Supprimer les éléments non détectés après 12 heures';

  @override
  String get detectionKeywordsTitle => 'Mots-clés de détection';

  @override
  String get detectionKeywordsSubtitle =>
      'Mots qui déclenchent la détection automatique';

  @override
  String get detectionKeywordsSheetDesc =>
      'Ces mots ou courtes phrases sont comparés aux messages bancaires reçus pour détecter automatiquement les revenus (vert) et les dépenses (rouge). Touchez un mot-clé pour le modifier ou le supprimer.';

  @override
  String get keywordsInYourLanguage => 'Dans votre langue';

  @override
  String get keywordsEnglishSection => 'Anglais';

  @override
  String get keywordsOtherSection => 'Autre';

  @override
  String get noKeywordsYet => 'Aucun mot-clé pour l\'instant';

  @override
  String get addKeywordTitle => 'Ajouter un mot-clé';

  @override
  String get keywordHint =>
      'ex. crédité, ou une courte phrase comme « argent reçu »';

  @override
  String get editKeywordTitle => 'Modifier le mot-clé';

  @override
  String get removeKeyword => 'Supprimer le mot-clé';

  @override
  String get testParserDiagnosticTitle => 'Diagnostic de test de l\'analyseur';

  @override
  String get testParserDiagnosticDesc =>
      'Entrez un exemple de message de notification pour voir comment notre analyseur le traite.';

  @override
  String get pasteNotificationHint =>
      'Collez le texte de la notification ici...';

  @override
  String get statusBalanceSync => 'Synchronisation du solde';

  @override
  String get statusNoActionDetected => 'Aucune action détectée';

  @override
  String get transactionType => 'Type';

  @override
  String get resultLabelMerchant => 'Commerçant';

  @override
  String get resultLabelBank => 'Banque';

  @override
  String get balanceLabel => 'Solde';

  @override
  String get resultLabelConfidence => 'Confiance';

  @override
  String get unknown => 'Inconnu';

  @override
  String get general => 'Général';

  @override
  String get notAvailable => 'N/D';

  @override
  String get close => 'Fermer';

  @override
  String get parseText => 'Analyser le texte';

  @override
  String get deleteAllDataTitle => 'Supprimer toutes les données';

  @override
  String get deleteAllDataWarningSubtitle => '⚠️ Cette action est irréversible';

  @override
  String get resetIntroTitle => 'Réinitialiser l\'introduction';

  @override
  String get resetIntroSubtitle => 'Réafficher les écrans d\'introduction';

  @override
  String get incomeCategories => 'Catégories de revenus';

  @override
  String get incomeCategoriesDesc => 'Gérer les catégories de revenus';

  @override
  String get expenseCategories => 'Catégories de dépenses';

  @override
  String get expenseCategoriesDesc => 'Gérer les catégories de dépenses';

  @override
  String get accountsTitle => 'Comptes';

  @override
  String get accountsDesc => 'Gérer vos comptes';

  @override
  String get enterNamePlaceholder => 'Entrez le nom...';

  @override
  String get aboutAppSubtitle =>
      'Développeur, confidentialité, assistance et plus';

  @override
  String get setMonthlySpendingLimit =>
      'Définir une limite de dépenses mensuelle';

  @override
  String get joinPreviousMonthBalanceTitle =>
      'Inclure le solde du mois précédent';

  @override
  String get joinPreviousMonthBalanceDesc =>
      'Inclure le solde du mois précédent dans le total actuel';

  @override
  String get setMonthlyBudgetTitle => 'Définir le budget mensuel';

  @override
  String get budgetAmountLabel => 'Montant du budget';

  @override
  String get budgetUpdated => 'Budget mis à jour !';

  @override
  String get confirmDeleteTitle => 'Confirmer la suppression';

  @override
  String get confirmDeleteAllDesc =>
      'Voulez-vous vraiment supprimer toutes les transactions et réinitialiser votre solde ? Cette action est irréversible.';

  @override
  String get deleteAllButton => 'Tout supprimer';

  @override
  String get failedDeleteAllData =>
      'Impossible de supprimer toutes les données. Veuillez réessayer.';

  @override
  String get resetIntroConfirmDesc =>
      'Cela réaffichera les écrans d\'introduction la prochaine fois que vous ouvrirez l\'application. Vos données resteront inchangées.';

  @override
  String editFieldTitle(String field) {
    return 'Modifier $field';
  }

  @override
  String enterFieldHint(String field) {
    return 'Saisissez $field';
  }

  @override
  String statusLabel(String status) {
    return 'Statut : $status';
  }

  @override
  String manageItemsTitle(String type) {
    return 'Gérer $type';
  }

  @override
  String noItemsFound(String type) {
    return 'Aucun $type trouvé.';
  }

  @override
  String addItemButton(String type) {
    return 'Ajouter $type';
  }

  @override
  String editItemTitle(String type) {
    return 'Modifier $type';
  }

  @override
  String itemNameLabel(String type) {
    return 'Nom du $type';
  }

  @override
  String get chooseIconLabel => 'Choisir une icône';

  @override
  String monthlyLimitSubtitle(String budget) {
    return 'Limite mensuelle : $budget';
  }

  @override
  String failedResetIntro(String error) {
    return 'Échec de la réinitialisation de l\'introduction. Veuillez réessayer.\\n$error';
  }

  @override
  String get failedUpdateAutoDetection =>
      'Échec de la mise à jour de la détection automatique';

  @override
  String get actionCannotBeUndone => 'Cette action est irréversible.';

  @override
  String deleteTransactionsCountTitle(int count) {
    return 'Supprimer $count transactions ?';
  }

  @override
  String deletedTransactionsCount(int count) {
    return '$count transactions supprimées';
  }

  @override
  String get transactionHistoryTitle => 'Historique des transactions';

  @override
  String get upiIdMissingTitle => 'ID UPI manquant';

  @override
  String get upiIdMissingDesc =>
      'Veuillez définir votre ID UPI dans les paramètres pour demander de l\'argent via un code QR.';

  @override
  String get openSettings => 'Ouvrir les paramètres';

  @override
  String get recipientFallback => 'Destinataire';

  @override
  String get paymentLinkCopied => 'Lien de paiement copié !';

  @override
  String get linkButton => 'Lien';

  @override
  String get shareQr => 'Partager le QR';

  @override
  String get upiPaymentLinkSubject => 'Lien de paiement UPI';

  @override
  String requestingFrom(String name) {
    return 'Demande à $name';
  }

  @override
  String upiIdColonValue(String id) {
    return 'ID UPI : $id';
  }

  @override
  String failedShareQr(String error) {
    return 'Échec du partage de l\'image QR : $error';
  }

  @override
  String payViaUpiQrFor(String name) {
    return 'Payer via QR UPI pour $name';
  }

  @override
  String get pleaseSelectPerson => 'Veuillez sélectionner une personne';

  @override
  String get amountInInr => 'Montant en INR';

  @override
  String get currency => 'Devise';

  @override
  String get selectCurrency => 'Choisir la devise';

  @override
  String get searchCurrency => 'Rechercher une devise';

  @override
  String get autoDetectCurrency => 'Détection automatique de la devise';

  @override
  String get autoDetectCurrencyDesc =>
      'Correspond automatiquement à la région de votre appareil';

  @override
  String get popularCurrencies => 'Populaires';

  @override
  String get allCurrencies => 'Toutes les devises';

  @override
  String get noCurrencyFound => 'Aucune devise trouvée';

  @override
  String get requiredField => 'Requis';

  @override
  String get quickCategories => 'Catégories rapides';

  @override
  String get saveToPerson => 'Enregistrer sur une personne';

  @override
  String get noPeopleCreateHint =>
      'Aucune personne ajoutée pour l\'instant. Créez des personnes dans la section Personnes.';

  @override
  String get selectPersonLabel => 'Sélectionner une personne';

  @override
  String get selectCategoryTitle => 'Sélectionner une catégorie';

  @override
  String get updateTransactionButton => 'Mettre à jour la transaction';

  @override
  String get saveTransactionButton => 'Enregistrer la transaction';

  @override
  String linkedToRecord(String name) {
    return 'Lié à l\'enregistrement de $name';
  }

  @override
  String selectItemTitle(String type) {
    return 'Sélectionner $type';
  }

  @override
  String get personSingular => 'Personne';

  @override
  String get error => 'Erreur';

  @override
  String get retry => 'Réessayer';

  @override
  String get setupFailedRetry =>
      'Échec de la configuration. Veuillez réessayer.';

  @override
  String get backButton => 'Retour';

  @override
  String get voiceInputExampleHint =>
      'Dites par exemple « Dépensé 500 pour le dîner »';

  @override
  String get autoDetectionEnabledSuccess =>
      'Détection automatique activée avec succès !';

  @override
  String openingRequestQrFor(String name) {
    return 'Ouverture du QR de demande pour $name';
  }

  @override
  String get add => 'Ajouter';

  @override
  String get uncategorized => 'Non catégorisé';

  @override
  String get timeLabel => 'Heure';

  @override
  String get statusColumnLabel => 'Statut';

  @override
  String get completedLabel => 'Terminé';

  @override
  String get notes => 'Notes';

  @override
  String get serviceLabel => 'Service';

  @override
  String get refIdLabel => 'ID de référence';

  @override
  String get detectedViaLabel => 'Détecté via';

  @override
  String get attachmentsLabel => 'Pièces jointes';

  @override
  String get originalLogLabel => 'Journal original';

  @override
  String get noNoteProvided => 'Aucune note fournie';

  @override
  String get tapToUnlock => 'Appuyez pour déverrouiller';

  @override
  String get addPeopleEmptyDesc =>
      'Ajoutez des personnes pour suivre les transactions avec elles';

  @override
  String get noPeopleMatchSearch =>
      'Aucune personne ne correspond à votre recherche';

  @override
  String get okay => 'OK';

  @override
  String get confirm => 'Confirmer';

  @override
  String get ok => 'OK';

  @override
  String get unexpectedErrorOccurred => 'Une erreur inattendue s\'est produite';

  @override
  String get autoDetectionActive => 'Détection automatique active';

  @override
  String get unknownSource => 'Source inconnue';

  @override
  String get noMessageContentAvailable => 'Aucun contenu de message disponible';

  @override
  String get addManually => 'Ajouter manuellement';

  @override
  String get detectedAsIncome => 'Détecté comme revenu';

  @override
  String get detectedAsExpense => 'Détecté comme dépense';

  @override
  String sourceColonValue(String source) {
    return 'Source : $source';
  }

  @override
  String get sourceNotification => 'Notification';

  @override
  String get sourceSms => 'SMS';

  @override
  String get sourceRecheckHistory => 'Historique revérifié';

  @override
  String get sourceManualAddHistory => 'Ajout manuel (historique)';

  @override
  String get recentLabel => 'Récent';

  @override
  String get oldestLabel => 'Le plus ancien';

  @override
  String get highestLabel => 'Le plus élevé';

  @override
  String get lowestLabel => 'Le plus bas';

  @override
  String get glassBlurEffectsTitle => 'Effets de flou vitré';

  @override
  String get glassBlurEffectsSubtitle =>
      'Flou doux sur les panneaux vitrés et les boîtes de dialogue — utilise plus de puissance de traitement ; désactivez-le sur les anciens appareils pour plus de fluidité.';

  @override
  String get tourBalanceCardTitle => 'Votre solde';

  @override
  String get tourBalanceCardDesc =>
      'Touchez pour le détail des revenus et dépenses. Appuyez longuement pour modifier votre solde initial.';

  @override
  String get tourAddIncomeTitle => 'Ajouter un revenu';

  @override
  String get tourAddIncomeDesc => 'Enregistrez l\'argent que vous avez reçu.';

  @override
  String get tourMicTitle => 'Saisie vocale';

  @override
  String get tourMicDesc =>
      'Maintenez appuyé, dites le montant et le motif, puis relâchez : c\'est enregistré automatiquement.';

  @override
  String get tourAddExpenseTitle => 'Ajouter une dépense';

  @override
  String get tourAddExpenseDesc =>
      'Enregistrez l\'argent que vous avez dépensé.';

  @override
  String get tourAddPersonTitle => 'Ajouter une personne';

  @override
  String get tourAddPersonDesc => 'Suivez ce que vous vous devez mutuellement.';

  @override
  String get tourPersonCardTitle => 'Ouvrir son registre';

  @override
  String get tourPersonCardDesc =>
      'Touchez une carte pour voir tout l\'historique avec cette personne et régler vos comptes.';

  @override
  String get tourPayNowTitle => 'Régler';

  @override
  String get tourPayNowDesc =>
      'Payez ce que vous lui devez directement via UPI.';

  @override
  String get tourEditPersonTitle => 'Modifier la personne';

  @override
  String get tourEditPersonDesc => 'Changez son nom ou sa photo.';

  @override
  String get tourDeletePersonTitle => 'Attention : un appui long supprime';

  @override
  String get tourDeletePersonDesc =>
      'Un appui long sur cet en-tête supprime définitivement la personne et son historique. Une confirmation vous sera demandée.';

  @override
  String get tourDeleteTxTitle => 'Appui long pour supprimer';

  @override
  String get tourDeleteTxDesc =>
      'Touchez une transaction pour la modifier, ou appuyez longuement pour la supprimer.';

  @override
  String get replayTipsTitle => 'Afficher à nouveau les conseils';

  @override
  String get replayTipsSubtitle =>
      'Rejoue les visites guidées de chaque écran.';

  @override
  String get replayTipsDone =>
      'Les conseils réapparaîtront à la prochaine ouverture de ces écrans.';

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
  String get importSmsTitle => 'Importer depuis les SMS';

  @override
  String get importSmsSubtitle =>
      'Retrouvez d\'anciennes transactions dans votre boîte SMS';

  @override
  String get importRangeAllTitle => 'Tous les messages';

  @override
  String get importRangeAllDesc => 'Analyser toute la boîte SMS';

  @override
  String get importRangeDateTitle => 'À partir d\'une date';

  @override
  String get importRangeDateDesc =>
      'Analyser d\'une date jusqu\'à aujourd\'hui';

  @override
  String get importPickDateHelp => 'Importer les messages à partir du';

  @override
  String get importScanning => 'Analyse de vos messages…';

  @override
  String get importNothingFound => 'Aucune nouvelle transaction trouvée';

  @override
  String get importNothingFoundDesc =>
      'Aucun message de cette période ne correspond à la détection automatique, ou il figure déjà dans votre historique.';

  @override
  String get importPermissionTitle => 'Accès aux SMS requis';

  @override
  String get importPermissionDesc =>
      'Autorisez l\'accès aux SMS pour qu\'Aspends puisse trouver les messages de votre banque et de paiement.';

  @override
  String importFoundCount(int count) {
    return '$count trouvées';
  }

  @override
  String get importSelectAll => 'Tout sélectionner';

  @override
  String get importDeselectAll => 'Tout désélectionner';

  @override
  String importConfirmButton(int count) {
    return 'Importer $count sélectionnées';
  }

  @override
  String importDone(int count) {
    return 'Importation terminée : $count ajoutées';
  }

  @override
  String get tourWalletsTitle => 'Vos comptes';

  @override
  String get tourWalletsDesc =>
      'Balayez pour voir le solde de chaque compte ; la liste ci-dessous se filtre. Appui long pour renommer ou supprimer. La dernière carte ajoute un compte.';

  @override
  String get tourDetectionTitle => 'Détection automatique';

  @override
  String get tourDetectionDesc =>
      'Les SMS de votre banque et les notifications de paiement sont enregistrés automatiquement. Touchez pour les consulter.';

  @override
  String get tourSearchTitle => 'Rechercher et filtrer';

  @override
  String get tourSearchDesc =>
      'Recherchez dans vos transactions, ou touchez le bouton de filtre pour trier et filtrer par catégorie ou compte.';

  @override
  String get tourHomeTxTitle => 'Détails de la transaction';

  @override
  String get tourHomeTxDesc =>
      'Touchez une transaction pour voir ses détails, puis la modifier ou la supprimer.';

  @override
  String get tourPeopleSearchTitle => 'Rechercher et trier';

  @override
  String get tourPeopleSearchDesc =>
      'Trouvez quelqu\'un par son nom, ou touchez le bouton de filtre pour trier par nom ou par solde.';

  @override
  String get tourPersonSummaryTitle => 'Qui doit à qui';

  @override
  String get tourPersonSummaryDesc =>
      'Indique si cette personne vous doit de l\'argent ou si vous lui en devez, avec le total cumulé.';

  @override
  String get tourRequestMoneyTitle => 'Demander de l\'argent';

  @override
  String get tourRequestMoneyDesc =>
      'Affichez un code QR UPI pour qu\'elle puisse vous payer tout de suite.';

  @override
  String get tourPersonSortTitle => 'Trier l\'historique';

  @override
  String get tourPersonSortDesc =>
      'Classez les transactions par plus récentes, plus anciennes, montant le plus élevé ou le plus bas.';

  @override
  String get tourPersonActionsTitle => 'Ajouter et régler';

  @override
  String get tourPersonActionsDesc =>
      'Touchez + quand elle vous doit davantage, ou − quand vous lui devez davantage. « Régler le solde » remet le total à zéro.';

  @override
  String get tourChartsRangeTitle => 'Choisissez une période';

  @override
  String get tourChartsRangeDesc =>
      'Passez de Tout à Jour, Semaine, Mois ou Année : tout ce qui suit s\'adapte.';

  @override
  String get tourChartsStatsTitle => 'Revenus et dépenses';

  @override
  String get tourChartsStatsDesc =>
      'Touchez l\'une des cartes pour voir les transactions derrière le total.';

  @override
  String get tourChartsTabsTitle => 'Explorez les graphiques';

  @override
  String get tourChartsTabsDesc =>
      'Touchez une barre pour voir ses chiffres, puis une catégorie plus bas pour filtrer l\'historique.';

  @override
  String get tourSettingsSearchTitle => 'Rechercher un réglage';

  @override
  String get tourSettingsSearchDesc =>
      'Tapez pour accéder directement à n\'importe quel réglage.';

  @override
  String get tourSettingsDetectionTitle => 'Détection automatique';

  @override
  String get tourSettingsDetectionDesc =>
      'Activez la détection automatique à partir des SMS bancaires et des notifications. Tout reste sur votre téléphone.';

  @override
  String get tourSettingsBackupTitle => 'Sauvegardez vos données';

  @override
  String get tourSettingsBackupDesc =>
      'Il n\'y a ni compte ni serveur : faites ici une sauvegarde complète pour protéger vos données.';

  @override
  String get tourSettingsReplayTitle => 'Revoir ces conseils';

  @override
  String get tourSettingsReplayDesc =>
      'Touchez ici à tout moment pour revoir toutes les visites guidées.';

  @override
  String get budgets => 'Budgets';

  @override
  String get categoryBudgets => 'Budgets par catégorie';

  @override
  String get categoryBudgetsDesc =>
      'Définissez une limite de dépenses par catégorie';

  @override
  String categoryBudgetsCount(int count) {
    return 'Budgets actifs : $count';
  }

  @override
  String get addBudget => 'Ajouter un budget';

  @override
  String get editBudget => 'Modifier le budget';

  @override
  String get periodWeekly => 'Hebdomadaire';

  @override
  String get periodMonthly => 'Mensuel';

  @override
  String get periodYearly => 'Annuel';

  @override
  String budgetSpentOf(String spent, String limit) {
    return '$spent sur $limit';
  }

  @override
  String budgetLeft(String amount) {
    return 'Reste $amount';
  }

  @override
  String budgetDaysLeft(int count) {
    return 'Jours restants sur cette période : $count';
  }

  @override
  String budgetDailyAllowance(String amount) {
    return 'Vous pouvez dépenser $amount par jour';
  }

  @override
  String get budgetNoBudgetsTitle => 'Aucun budget par catégorie';

  @override
  String get budgetNoBudgetsDesc =>
      'Ajoutez une limite à une catégorie et suivez ce qu\'il reste au fil de vos dépenses.';

  @override
  String get budgetDuplicate =>
      'Cette catégorie a déjà un budget pour cette période';

  @override
  String get budgetSaved => 'Budget enregistré';

  @override
  String get deleteBudgetTitle => 'Supprimer ce budget ?';

  @override
  String get deleteBudgetDesc => 'Vos transactions ne sont pas affectées.';

  @override
  String get selectCategoryPrompt => 'Sélectionnez une catégorie';

  @override
  String get budgetBiggestExpenses => 'Plus grosses dépenses';

  @override
  String get budgetNoSpendingYet => 'Aucune dépense sur cette période';

  @override
  String get backupProtectTitle => 'Protéger cette sauvegarde ?';

  @override
  String get backupProtectDesc =>
      'Ajoutez un mot de passe pour chiffrer le fichier, ou laissez vide pour enregistrer sans. Un mot de passe oublié ne peut pas être récupéré.';

  @override
  String get backupPasswordOptionalLabel => 'Mot de passe (facultatif)';

  @override
  String get backupPasswordRepeatLabel => 'Répétez le mot de passe';

  @override
  String get backupPasswordMismatch => 'Les mots de passe ne correspondent pas';

  @override
  String get backupPasswordTooShort => 'Utilisez au moins 8 caractères';

  @override
  String get backupCreateAction => 'Créer la sauvegarde';

  @override
  String get backupPasswordNeededTitle => 'Mot de passe de la sauvegarde';

  @override
  String get backupPasswordNeededDesc =>
      'Cette sauvegarde est protégée par un mot de passe.';

  @override
  String get backupPasswordWrong =>
      'Ce mot de passe n\'a pas ouvert la sauvegarde';

  @override
  String get passwordLabel => 'Mot de passe';

  @override
  String get restoreAction => 'Restaurer';

  @override
  String get goals => 'Objectifs';

  @override
  String get goalsDesc => 'Épargnez pour un projet et cochez vos achats';

  @override
  String goalsCount(int count) {
    return 'Objectifs : $count';
  }

  @override
  String get addGoal => 'Ajouter un objectif';

  @override
  String get editGoal => 'Modifier l\'objectif';

  @override
  String get goalTitleLabel => 'C\'est pour quoi ?';

  @override
  String get goalTargetLabel => 'Montant cible (facultatif)';

  @override
  String get goalTargetHelp =>
      'Laissez vide pour utiliser le total de la liste';

  @override
  String get goalDeadlineLabel => 'Date cible';

  @override
  String get goalNoDeadline => 'Pas de date cible';

  @override
  String get goalNoGoalsTitle => 'Aucun objectif pour l\'instant';

  @override
  String get goalNoGoalsDesc =>
      'Créez un objectif pour un voyage, un gadget ou un mariage, listez ce qu\'il vous faut et regardez-le se remplir.';

  @override
  String get goalSaved => 'Objectif enregistré';

  @override
  String get deleteGoalTitle => 'Supprimer cet objectif ?';

  @override
  String get deleteGoalDesc => 'Sa liste sera également supprimée.';

  @override
  String goalFundedOf(String funded, String target) {
    return '$funded sur $target';
  }

  @override
  String get goalSavedLabel => 'Mis de côté';

  @override
  String get goalBoughtLabel => 'Acheté';

  @override
  String get goalRemainingLabel => 'Reste à réunir';

  @override
  String goalPerMonth(String amount) {
    return 'Mettez $amount de côté par mois pour y arriver à temps';
  }

  @override
  String goalDaysLeft(int count) {
    return 'Jours restants : $count';
  }

  @override
  String get goalOverdue => 'Date cible dépassée';

  @override
  String get goalReached => 'Objectif atteint';

  @override
  String get goalUpdateSavings => 'Mettre à jour l\'épargne';

  @override
  String get goalSavingsLabel => 'Montant mis de côté';

  @override
  String get goalChecklist => 'Liste';

  @override
  String goalChecklistProgress(int done, int total) {
    return '$done sur $total faits';
  }

  @override
  String get addItem => 'Ajouter un élément';

  @override
  String get editItem => 'Modifier l\'élément';

  @override
  String get goalItemTitleLabel => 'Élément';

  @override
  String get goalItemPriceLabel => 'Prix (facultatif)';

  @override
  String get goalItemLinkLabel => 'Magasin ou lien (facultatif)';

  @override
  String get goalNoItems => 'La liste est encore vide';

  @override
  String get goalItemRequired => 'Saisissez un nom';

  @override
  String get sortAdded => 'Ordre d\'ajout';

  @override
  String get sortPendingFirst => 'Non achetés d\'abord';

  @override
  String get sortCheapest => 'Moins chers';

  @override
  String get sortMostExpensive => 'Plus chers';

  @override
  String get goalLogExpense => 'Ajouter comme dépense';

  @override
  String goalItemBought(String title) {
    return '« $title » marqué comme acheté';
  }

  @override
  String get pinGoal => 'Épingler à l\'accueil';

  @override
  String get unpinGoal => 'Retirer de l\'accueil';

  @override
  String get openLink => 'Ouvrir le lien';

  @override
  String get paste => 'Coller';

  @override
  String get netFlowTitle => 'Flux net';

  @override
  String get netFlowDesc => 'Cumul des revenus moins les dépenses';

  @override
  String get netFlowNeedsMoreDays =>
      'Ajoutez des transactions sur plus d\'un jour pour voir la tendance';

  @override
  String get savingsRate => 'Taux d\'épargne';

  @override
  String get spendingVsPrevious => 'Dépenses vs période précédente';

  @override
  String get recurringTitle => 'Transactions récurrentes';

  @override
  String get recurringDesc =>
      'Loyer, salaire, abonnements — enregistrés pour vous à la date prévue';

  @override
  String recurringCount(int count) {
    return 'Actives : $count';
  }

  @override
  String get addRecurring => 'Ajouter une récurrence';

  @override
  String get editRecurring => 'Modifier la récurrence';

  @override
  String get recurringNameLabel => 'Nom (ex. Loyer)';

  @override
  String get recurringNextDateLabel => 'Prochaine date';

  @override
  String get recurringEndDateLabel => 'Fin';

  @override
  String get recurringNoEnd => 'Jamais';

  @override
  String get recurringAutoPostTitle => 'Ajouter automatiquement';

  @override
  String get recurringAutoPostOnDesc =>
      'Enregistrée dans vos transactions à la date prévue';

  @override
  String get recurringAutoPostOffDesc =>
      'Vous recevrez un rappel et pourrez l\'enregistrer ou l\'ignorer';

  @override
  String get recurringSaved => 'Transaction récurrente enregistrée';

  @override
  String get deleteRecurringTitle => 'Supprimer cette transaction récurrente ?';

  @override
  String get deleteRecurringDesc =>
      'Les transactions déjà ajoutées sont conservées.';

  @override
  String get recurringEmptyTitle => 'Rien de récurrent pour l\'instant';

  @override
  String get recurringEmptyDesc =>
      'Ajoutez une fois le loyer, le salaire ou un abonnement et il sera enregistré à chaque échéance.';

  @override
  String get recurringDueNow => 'À traiter';

  @override
  String get recurringAllRules => 'Toutes les récurrences';

  @override
  String recurringWaitingCount(int count) {
    return 'Échéances en attente : $count';
  }

  @override
  String get recurringRecordNow => 'Enregistrer';

  @override
  String get recurringRecorded => 'Transaction enregistrée';

  @override
  String recurringNextOn(String date) {
    return 'Prochaine : $date';
  }

  @override
  String get recurringPaused => 'En pause';

  @override
  String recurringDueTitle(String name) {
    return 'À payer aujourd\'hui : $name';
  }

  @override
  String recurringPostedCount(int count) {
    return 'Transactions récurrentes enregistrées : $count';
  }

  @override
  String get periodDaily => 'Quotidien';

  @override
  String get selectAccountPrompt => 'Sélectionnez un compte';

  @override
  String get remindersSection => 'Rappels et récurrences';

  @override
  String get dailyReminderSettingTitle => 'Rappel quotidien';

  @override
  String dailyReminderSettingDesc(String time) {
    return 'Tous les jours à $time';
  }

  @override
  String get dailyReminderOffDesc =>
      'Recevez un rappel pour noter vos dépenses';

  @override
  String get dailyReminderTitle => 'Notez vos dépenses du jour';

  @override
  String get dailyReminderBody =>
      'Prenez un instant pour ajouter les transactions du jour.';

  @override
  String get remindersChannelName => 'Rappels';

  @override
  String get notificationsDenied =>
      'Les notifications d\'Aspends sont désactivées. Autorisez-les dans les réglages système pour recevoir des rappels.';

  @override
  String get subcategoryOfLabel => 'Sous-catégorie de';

  @override
  String get subcategoryNone => 'Aucune (niveau principal)';

  @override
  String budgetIncludes(String names) {
    return 'Inclut : $names';
  }

  @override
  String walletCurrencyTitle(String wallet) {
    return 'Devise de $wallet';
  }

  @override
  String get walletCurrencyDesc =>
      'Les montants de ce portefeuille sont saisis et affichés dans cette devise.';

  @override
  String exchangeRateLabel(String code, String base) {
    return '1 $code en $base';
  }

  @override
  String get exchangeRateHelp =>
      'Sert à inclure ce portefeuille dans les totaux, budgets et graphiques. Rien n\'est récupéré en ligne — mettez-le à jour quand vous voulez.';

  @override
  String get exchangeRateInvalid => 'Saisissez un taux supérieur à zéro';

  @override
  String get walletCurrencySaved => 'Devise du portefeuille mise à jour';

  @override
  String get appColorDefault => 'Par défaut';

  @override
  String get adaptiveColorDesc =>
      'Utilise les couleurs du système. Sur Android 12 et versions ultérieures, elles suivent votre fond d\'écran.';

  @override
  String get netLabel => 'Net';

  @override
  String get incomeVsSpendingTitle => 'Revenus et dépenses';

  @override
  String get spendingByCategoryTitle => 'Dépenses par catégorie';

  @override
  String get spendingByCategoryDesc =>
      'Touchez une catégorie pour filtrer l\'historique';

  @override
  String get weekdayTitle => 'Quand vous dépensez';

  @override
  String get weekdayDesc => 'Dépenses totales par jour de la semaine';

  @override
  String showAll(int count) {
    return 'Tout afficher ($count)';
  }

  @override
  String get showLess => 'Afficher moins';

  @override
  String get vsPreviousPeriod => 'vs précédent';

  @override
  String get previousPeriod => 'Période précédente';

  @override
  String get nextPeriod => 'Période suivante';

  @override
  String get jumpToCurrent => 'Aller à la période actuelle';

  @override
  String get aboutRate => 'Noter';

  @override
  String get aboutShare => 'Partager';

  @override
  String get aboutSource => 'Code';

  @override
  String get aboutSupport => 'Aide';

  @override
  String aboutShareText(String url) {
    return 'Je suis mes dépenses avec Aspends — privé, hors ligne et gratuit : $url';
  }

  @override
  String get aboutVersion => 'Version';

  @override
  String get aboutVersionCopied => 'Version copiée';

  @override
  String navTabSemantic(String label) {
    return 'Onglet $label';
  }

  @override
  String get pressBackAgainToExit =>
      'Appuyez à nouveau sur retour pour quitter';
}
