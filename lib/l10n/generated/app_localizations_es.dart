// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Spanish Castilian (`es`).
class AppLocalizationsEs extends AppLocalizations {
  AppLocalizationsEs([String locale = 'es']) : super(locale);

  @override
  String get appName => 'Aspends';

  @override
  String get appTagline => 'Gasto inteligente, simplificado.';

  @override
  String get totalBalance => 'Saldo Total';

  @override
  String get income => 'Ingreso';

  @override
  String get expense => 'Gastos';

  @override
  String get monthlyBudget => 'Presupuesto mensual';

  @override
  String get transactions => 'Actas';

  @override
  String get recentTransactions => 'Transacciones recientes';

  @override
  String get seeAll => 'Ver todo';

  @override
  String get settings => 'Ajustes';

  @override
  String get language => 'Idioma';

  @override
  String get theme => 'Tema';

  @override
  String get darkMode => 'Modo oscuro';

  @override
  String get lightMode => 'Modo de luz';

  @override
  String get systemDefault => 'Valor predeterminado del sistema';

  @override
  String get adaptiveColor => 'Color adaptable';

  @override
  String get customColor => 'Color personalizado';

  @override
  String get backup => 'Copia de seguridad y restauración';

  @override
  String get export => 'Exportar datos';

  @override
  String get import => 'Importar datos';

  @override
  String get privacyPolicy => 'política de privacidad';

  @override
  String get telegramSupport => 'Soporte de telegramas';

  @override
  String get addTransaction => 'Agregar transacción';

  @override
  String get editTransaction => 'Editar transacción';

  @override
  String get deleteTransaction => 'Eliminar transacción';

  @override
  String get amount => 'Cantidad';

  @override
  String get category => 'Categoría';

  @override
  String get account => 'Cuenta';

  @override
  String get date => 'Fecha';

  @override
  String get note => 'Nota (opcional)';

  @override
  String get save => 'Ahorrar';

  @override
  String get cancel => 'Cancelar';

  @override
  String get delete => 'Borrar';

  @override
  String get search => 'Buscar transacciones...';

  @override
  String get noTransactions => 'No se encontraron transacciones';

  @override
  String get voiceInput => 'Entrada de voz';

  @override
  String get speechUnavailable => 'Reconocimiento de voz no disponible';

  @override
  String get microPermissionDenied => 'Permiso de micrófono denegado';

  @override
  String get microPermissionTitle => 'Se requiere acceso al micrófono';

  @override
  String get microPermissionDesc =>
      'Aspends necesita acceso al micrófono para permitirte introducir los detalles de las transacciones mediante comandos de voz. Tus entradas de voz se procesan completamente sin conexión en tu dispositivo y nunca se suben ni se comparten.';

  @override
  String get microPermissionGrant => 'Activar voz';

  @override
  String get appearance => 'Apariencia';

  @override
  String get security => 'Seguridad';

  @override
  String get autoDetection => 'Detección automática de transacciones';

  @override
  String get backupExport => 'Copia de seguridad y exportación';

  @override
  String get dataManagement => 'Gestión de datos';

  @override
  String get budgetingBalance => 'Presupuesto y equilibrio';

  @override
  String get customDropdowns => 'Elementos desplegables personalizados';

  @override
  String get appInformation => 'Información de la aplicación';

  @override
  String get developedBy => 'Desarrollado con ❤️ por Sthrnilshaa';

  @override
  String get chooseTheme => 'Elige tu tema preferido';

  @override
  String get appLock => 'Bloqueo de aplicaciones';

  @override
  String get appLockDesc =>
      'Requerir autenticación del dispositivo para abrir la aplicación';

  @override
  String get upiId => 'ID de UPI';

  @override
  String get upiIdDesc => 'Configure su ID de UPI para solicitudes de dinero';

  @override
  String get upiName => 'Nombre para mostrar';

  @override
  String get upiNameDesc =>
      'Opcional: nombre que se muestra en la solicitud de UPI';

  @override
  String get personUpiIdHelp =>
      'UPI es la red de pagos instantáneos de la India (formato: name@bank). Este campo solo aparece cuando la moneda de la app es la rupia india (₹).';

  @override
  String get analytics => 'Analítica';

  @override
  String get people => 'Gente';

  @override
  String get charts => 'Gráficos';

  @override
  String get sortBy => 'Ordenar por';

  @override
  String get holdToRecord => 'Mantener para registrar la transacción';

  @override
  String get couldNotFindAmount =>
      'No se pudo encontrar la cantidad. Pruebe: \'Gasté 500 en comida\'';

  @override
  String savedAmount(String amount, String category) {
    return 'Ahorró $amount para $category';
  }

  @override
  String logsDeleted(int count) {
    return 'Registros $count eliminados';
  }

  @override
  String patternsIgnored(int count) {
    return 'Patrones $count ignorados permanentemente';
  }

  @override
  String transactionsCount(int count) {
    return '$count transacciones';
  }

  @override
  String get recheckComplete => 'Vuelva a verificar completa';

  @override
  String get aboutApp => 'Acerca de Aspen';

  @override
  String get developerDesigner => 'Desarrollador y Diseñador';

  @override
  String get leadDesigner => 'Diseñador principal';

  @override
  String get developer => 'Revelador';

  @override
  String get supportLegal => 'Soporte y Legal';

  @override
  String get privacyPolicyDesc =>
      'Lea nuestro documento de política de privacidad';

  @override
  String get helpSupport => 'Ayuda y soporte';

  @override
  String get telegramSupportDesc =>
      'Únase a nuestro Telegram para obtener ayuda';

  @override
  String get projectInfo => 'Información del proyecto';

  @override
  String get openSource => 'Código abierto';

  @override
  String get openSourceDesc => 'Orgullosamente de código abierto en GitHub';

  @override
  String get licenses => 'Licencias de código abierto';

  @override
  String get licensesDesc => 'Ver las licencias de terceros usadas en esta app';

  @override
  String get rateApp => 'Tarifa Aspens';

  @override
  String get rateAppDesc => 'Apóyanos con una calificación de 5 estrellas';

  @override
  String get couldNotLaunchUrl => 'No se pudo abrir el enlace';

  @override
  String errorWithDetails(String error) {
    return 'Error: $error';
  }

  @override
  String get madeWithLove => 'Hecho con ❤️ para unas finanzas mejores';

  @override
  String get howAspendWorks => 'CÓMO FUNCIONA';

  @override
  String get howItWorksTitle1 => '1. Intercepción inteligente';

  @override
  String get howItWorksDesc1 =>
      'Un servicio en segundo plano seguro y optimizado para la batería escucha los SMS entrantes y las notificaciones bancarias.';

  @override
  String get howItWorksTitle2 => '2. Análisis local en la nube cero';

  @override
  String get howItWorksDesc2 =>
      'Los algoritmos inteligentes fuera de línea extraen cantidades, categorías y comerciantes al instante, 100 % en su dispositivo.';

  @override
  String get howItWorksTitle3 => '3. Recuperación automática sin conexión';

  @override
  String get howItWorksDesc3 =>
      'Cada vez que abre o reanuda Aspend, escanea automáticamente el historial en busca de transacciones perdidas durante su ausencia.';

  @override
  String get howItWorksTitle4 => '4. Bloqueo de privacidad definitivo';

  @override
  String get howItWorksDesc4 =>
      'Sin servidores, sin solicitudes web. Sus datos financieros están protegidos localmente dentro del almacenamiento cifrado de Hive.';

  @override
  String get autoDetectionSetup => 'Configuración de detección automática';

  @override
  String get autoDetectionSetupDesc =>
      'Para detectar transacciones automáticamente, Aspends necesita el permiso de SMS. El acceso a notificaciones es opcional y también recoge los avisos de las apps de pago. Todo se lee en tu dispositivo, sin conexión: tus mensajes nunca se suben ni se comparten.';

  @override
  String get notificationAccess => '2. Acceso a notificaciones (opcional)';

  @override
  String get notificationAccessDesc =>
      'Nos permite leer alertas de transacciones de aplicaciones bancarias y de pago.';

  @override
  String get smsPermission => '1. Permiso por SMS';

  @override
  String get smsPermissionDesc =>
      'Permite leer SMS de transacciones de su banco.';

  @override
  String get finishSetup => 'Finalizar la configuración';

  @override
  String get grant => 'Conceder';

  @override
  String get appNameShort => 'Aspends';

  @override
  String get splashTagline => 'Gestión inteligente del dinero';

  @override
  String get budget => 'Presupuesto';

  @override
  String overBudgetBy(String amount) {
    return '⚠️ Excedido por $amount';
  }

  @override
  String get balanceDetailsTitle => 'Detalles del saldo';

  @override
  String get editBalanceTitle => 'Editar saldo';

  @override
  String get tapHoldToEditBalance => 'Mantén pulsado para editar el saldo';

  @override
  String get longPressBalanceCardHint =>
      'Mantén pulsada la tarjeta de saldo en la pantalla de inicio';

  @override
  String get newBalanceLabel => 'nuevo equilibrio';

  @override
  String get viewAll => 'Ver todo';

  @override
  String get searchHint => 'Buscar categorías o notas...';

  @override
  String get emptyWalletTitle => 'Tu billetera está tranquila';

  @override
  String get emptyWalletDesc =>
      'Comience agregando una transacción manualmente o habilite la detección automática para realizar un seguimiento de sus gastos sin esfuerzo.';

  @override
  String get addPerson => 'Agregar persona';

  @override
  String get addNewPerson => 'Agregar nueva persona';

  @override
  String get editPerson => 'Editar persona';

  @override
  String get addPhoto => 'Agregar foto';

  @override
  String get personName => 'Nombre de la persona';

  @override
  String get youGet => 'Eres dueño';

  @override
  String get youGive => 'usted pide prestado';

  @override
  String get youWillGet => 'Serás dueño';

  @override
  String get youWillGive => 'pedirás prestado';

  @override
  String get noPeopleYet => 'Aún no se ha añadido gente';

  @override
  String get searchPeople => 'Buscar personas...';

  @override
  String get enterNameHint =>
      'Ingrese el nombre de la persona con la que desea realizar un seguimiento de las transacciones';

  @override
  String get updateDetailsHint => 'Actualizar los detalles de esta persona';

  @override
  String get expenses => 'Gastos';

  @override
  String get history => 'Historia';

  @override
  String get overview => 'Descripción general';

  @override
  String get trends => 'Tendencias';

  @override
  String get categories => 'Categorías';

  @override
  String get noDataFound => 'No se encontraron registros de datos';

  @override
  String get appColor => 'Color de la aplicación';

  @override
  String get selectColor => 'Seleccione un color de aplicación personalizado';

  @override
  String get welcomeTitle => 'Bienvenido a Aspens Tracker';

  @override
  String get welcomeSubtitle => 'Tu compañero de finanzas personales';

  @override
  String get welcomeDesc =>
      'Realice un seguimiento de sus ingresos, gastos y administre su dinero con facilidad. Manténgase al tanto de sus objetivos financieros.';

  @override
  String get smartTrackingTitle => 'Seguimiento inteligente de transacciones';

  @override
  String get smartTrackingSubtitle => 'Organiza tus finanzas';

  @override
  String get smartTrackingDesc =>
      'Clasifique transacciones, agregue notas y obtenga información detallada sobre sus patrones de gasto.';

  @override
  String get peopleTrackingTitle => 'Seguimiento de persona a persona';

  @override
  String get peopleTrackingSubtitle => 'Gestionar gastos compartidos';

  @override
  String get peopleTrackingDesc =>
      'Realice un seguimiento del dinero que debe o que le deben otros. Perfecto para compañeros de cuarto, amigos y familiares.';

  @override
  String get analyticsTitle => 'Hermosos análisis';

  @override
  String get analyticsSubtitle => 'Visualiza tus datos';

  @override
  String get analyticsDesc =>
      'Los cuadros y gráficos lo ayudan a comprender sus hábitos de gasto y tendencias financieras.';

  @override
  String get offlineTitle => 'Totalmente desconectado';

  @override
  String get offlineSubtitle => 'Tus datos permanecen privados';

  @override
  String get offlineDesc =>
      'Todos sus datos financieros se almacenan localmente en su dispositivo. No se requiere Internet, total privacidad.';

  @override
  String get autoDetectTitle => 'Detección automática de transacciones';

  @override
  String get autoDetectSubtitle => 'Inteligente y automatizado';

  @override
  String get autoDetectDesc =>
      'Detecta automáticamente transacciones a partir de notificaciones bancarias. No más entradas manuales: ¡sus transacciones se capturan al instante!';

  @override
  String get readyTitle => '¿Listo para empezar?';

  @override
  String get readySubtitle => 'Comencemos tu viaje';

  @override
  String get readyDesc =>
      '¡Estás listo! Comience a realizar un seguimiento de sus finanzas y tome el control de su dinero hoy.';

  @override
  String get introFeaturesLabel => 'Qué puedes hacer';

  @override
  String get introCurrencyTitle => 'Elige tu moneda';

  @override
  String get introCurrencySubtitle => 'Cada monto, en tu moneda';

  @override
  String get introCurrencyDesc =>
      'Elige la moneda que usas a diario. Daremos formato a cada monto para que coincida; puedes cambiarla cuando quieras en Ajustes.';

  @override
  String get introCurrencyDetectedLabel => 'Detectada desde tu dispositivo';

  @override
  String get introTrustOffline => '100% en el dispositivo';

  @override
  String get introTrustPrivate => 'Nunca se sube nada';

  @override
  String get introTrustControl => 'Desactívalo cuando quieras';

  @override
  String get introAutoDetectOffLabel => 'Detección automática desactivada';

  @override
  String get settingUpApp => 'Configurando tu aplicación...';

  @override
  String get skip => 'Saltar';

  @override
  String get next => 'Próximo';

  @override
  String get getStarted => 'Empezar';

  @override
  String get requestMoney => 'Solicitar dinero';

  @override
  String get requestMoneyTooltip => 'Solicitar dinero por UPI';

  @override
  String get generateQr => 'Generar QR de pago';

  @override
  String get sortByNameAZ => 'Nombre (A-Z)';

  @override
  String get sortByNameZA => 'Nombre (Z-A)';

  @override
  String get sortByBalanceHighest => 'Saldo (más alto)';

  @override
  String get sortByBalanceLowest => 'Saldo (más bajo)';

  @override
  String get upiIdNotSet =>
      'ID de UPI no establecido para esta persona. Por favor agréguelo desde la edición.';

  @override
  String get couldNotFindUpiApp =>
      'No se pudo encontrar una aplicación de pago UPI';

  @override
  String get noTransactionsYet => 'Aún no hay transacciones';

  @override
  String get addFirstTransaction =>
      'Añade tu primera transacción con la persona';

  @override
  String get settleBalance => 'Liquidar saldo';

  @override
  String settleBalanceDesc(String amount) {
    return 'Esto agregará una transacción de $amount para llevar el saldo a cero. ¿Continuar?';
  }

  @override
  String get settle => 'Asentarse';

  @override
  String get deletePerson => 'Eliminar persona';

  @override
  String deletePersonDesc(String name) {
    return '¿Está seguro de que desea eliminar $name? Esta acción no se puede deshacer.';
  }

  @override
  String get deleteTransactionDesc =>
      '¿Está seguro de que desea eliminar esta transacción?';

  @override
  String get update => 'Actualizar';

  @override
  String get sortTransactionsBy => 'Ordenar transacciones por';

  @override
  String get sortByDateRecent => 'Fecha (reciente)';

  @override
  String get sortByDateOldest => 'Fecha (más antigua)';

  @override
  String get sortByAmountHighest => 'Cantidad (más alta)';

  @override
  String get sortByAmountLowest => 'Cantidad (más baja)';

  @override
  String get rangeAll => 'Todo';

  @override
  String get rangeDay => 'Día';

  @override
  String get rangeWeek => 'Semana';

  @override
  String get rangeMonth => 'Mes';

  @override
  String get rangeYear => 'Año';

  @override
  String get topCategory => 'Categoría superior';

  @override
  String get noSpending => 'Sin gastar';

  @override
  String get avgDailySpend => 'Promedio Gasto diario';

  @override
  String get perDay => 'por dia';

  @override
  String get monitoredApps => 'Aplicaciones monitoreadas';

  @override
  String get searchAppsHint => 'Buscar aplicaciones bancarias o de pago...';

  @override
  String get noEligibleApps => 'No se encontraron aplicaciones elegibles';

  @override
  String get noAppsMatchSearch => 'Ninguna aplicación coincide con tu búsqueda';

  @override
  String get unknownApp => 'Aplicación desconocida';

  @override
  String errorLoadingApps(String error) {
    return 'Error al cargar aplicaciones: $error';
  }

  @override
  String selectedCount(int count) {
    return '$count Seleccionado';
  }

  @override
  String get ignorePatternsTooltip => 'Ignorar patrones';

  @override
  String get deleteSelectedTooltip => 'Eliminar seleccionado';

  @override
  String get clearHistoryTitle => '¿Borrar historial?';

  @override
  String get clearHistoryDesc =>
      'Esto eliminará todos los registros de detección guardados.';

  @override
  String get clear => 'Claro';

  @override
  String get transactionDetected => 'Transacción detectada';

  @override
  String get notificationLogged => 'Notificación registrada';

  @override
  String get patternNotMatched => 'Patrón no coincidente';

  @override
  String get notificationDataTitle => 'DATOS DE NOTIFICACIÓN';

  @override
  String get copiedToClipboard => 'Mensaje copiado al portapapeles';

  @override
  String get copy => 'COPIAR';

  @override
  String get smsMessage => 'Mensaje SMS';

  @override
  String get received => 'Recibió';

  @override
  String get paid => 'Pagado';

  @override
  String get listeningHint => 'Escuchando...';

  @override
  String get keepSpeaking => 'Sigue hablando...';

  @override
  String get done => 'Hecho';

  @override
  String get fullBackupTitle => 'Copia de seguridad completa';

  @override
  String get fullBackupDesc =>
      'Guarda todos los datos y fotos de recibos en un archivo';

  @override
  String get restoreBackupTitle => 'Restaurar copia de seguridad';

  @override
  String get restoreBackupDesc =>
      'Restaura tus datos desde un archivo de copia';

  @override
  String get backupCompleted => '¡Copia de seguridad completada!';

  @override
  String backupFailed(String error) {
    return 'Error en la copia de seguridad: $error';
  }

  @override
  String get restoreCompleted => '¡Datos restaurados exitosamente!';

  @override
  String get restoreFailedCancelled => 'Restauración fallida o cancelada';

  @override
  String restoreFailed(String error) {
    return 'Error de restauración: $error';
  }

  @override
  String get pdfExported => '¡PDF exportado exitosamente!';

  @override
  String pdfExportFailed(String error) {
    return 'Error al exportar PDF: $error';
  }

  @override
  String get peopleExported => '¡Datos de personas exportados!';

  @override
  String peopleExportFailed(String error) {
    return 'Error al exportar datos de personas: $error';
  }

  @override
  String get allDataDeleted => '¡Todos los datos eliminados exitosamente!';

  @override
  String get introReset => '¡La introducción se restableció correctamente!';

  @override
  String get selectRestoreMode => 'Seleccione el modo de restauración';

  @override
  String get restoreModeDesc =>
      'Elija cómo manejar los registros de transacciones existentes durante la restauración de datos.';

  @override
  String get mergeSkipDuplicates => 'Fusionar y omitir duplicados';

  @override
  String get mergeSkipDesc =>
      'Evite entradas duplicadas y mantenga todos los elementos nuevos únicos.';

  @override
  String get overwriteConflicts =>
      'Conflictos de sobrescritura y actualización';

  @override
  String get overwriteConflictsDesc =>
      'Reemplace los registros de transacciones existentes con versiones de respaldo en caso de conflictos.';

  @override
  String get exportCsvTitle => 'Transacciones de exportación (CSV)';

  @override
  String get exportCsvDesc => 'Exporta tus transacciones a CSV';

  @override
  String get exportCsvSuccess => '¡Exportación completada exitosamente!';

  @override
  String exportCsvFailed(String error) {
    return 'Error al exportar: $error';
  }

  @override
  String get exportPeopleTitle => 'Exportar datos de personas';

  @override
  String get exportPeopleDesc => 'Transacciones de personas de respaldo';

  @override
  String get exportPdfTitle => 'Exportar como PDF';

  @override
  String get exportPdfDesc => 'Generar informes en PDF';

  @override
  String get biometricNotSupported =>
      'La autenticación biométrica no es compatible con este dispositivo';

  @override
  String get noBiometricMethods =>
      'No hay métodos de autenticación biométrica disponibles';

  @override
  String get authenticateReason =>
      'Autentícate para activar el bloqueo de la app';

  @override
  String get authFailedAppLockNotEnabled =>
      'Autenticación fallida. Bloqueo de app no activado.';

  @override
  String get appLockEnabledSuccess => 'Bloqueo de app activado correctamente';

  @override
  String get appLockDisabledSuccess =>
      'Bloqueo de app desactivado correctamente';

  @override
  String get failedToEnableAppLock => 'No se pudo activar el bloqueo de la app';

  @override
  String get failedToDisableAppLock =>
      'No se pudo desactivar el bloqueo de la app';

  @override
  String get pickAppColor => 'Elegir color de la app';

  @override
  String get reset => 'Restablecer';

  @override
  String get selectAction => 'Seleccionar';

  @override
  String get appColorResetDefault =>
      '¡Color de la app restablecido al predeterminado!';

  @override
  String get deviceNotSupportBiometricsOrAuth =>
      'El dispositivo no admite biometría ni autenticación del dispositivo.';

  @override
  String get appLockEnabledDot => 'Bloqueo de app activado.';

  @override
  String get appLockDisabledDot => 'Bloqueo de app desactivado.';

  @override
  String get cautionToUse => 'Precaución al usar';

  @override
  String get autoDetectCautionDesc =>
      'Esta función no es 100% perfecta, pero puede funcionar. Todos los datos de SMS y notificaciones se procesan 100% localmente en tu dispositivo para una privacidad absoluta.';

  @override
  String get autoDetectSettingSubtitle =>
      'Detecta transacciones automáticamente a partir de notificaciones';

  @override
  String get permissionsRequiredNoAccess =>
      'Se requieren permisos: no se concedió acceso a notificaciones ni SMS. No se puede activar la detección automática.';

  @override
  String get noteNotificationAccessMissing =>
      'Nota: falta el acceso a notificaciones. Solo funcionará la detección por SMS.';

  @override
  String get noteSmsPermissionMissing =>
      'Nota: falta el permiso de SMS. Solo funcionará la detección por notificaciones.';

  @override
  String get autoDetectionEnabledExclaim => '¡Detección automática activada!';

  @override
  String get autoDetectionDisabledExclaim =>
      '¡Detección automática desactivada!';

  @override
  String get processRecentDataTitle => 'Procesar datos recientes';

  @override
  String get processRecentDataSubtitle =>
      'Analiza las notificaciones recientes en busca de transacciones';

  @override
  String get recentDataProcessed =>
      '¡Datos recientes procesados correctamente!';

  @override
  String get errorProcessingData => 'Error al procesar los datos';

  @override
  String get testDetectionLogicTitle => 'Probar lógica de detección';

  @override
  String get testDetectionLogicSubtitle =>
      'Simula una notificación para verificar el análisis';

  @override
  String get showDetectionHistoryTitle => 'Mostrar historial de detección';

  @override
  String get showDetectionHistorySubtitle =>
      'Ver registros detallados de las transacciones detectadas';

  @override
  String get autoDeleteUndetectedTitle =>
      'Eliminar automáticamente el historial no detectado';

  @override
  String get autoDeleteUndetectedSubtitle =>
      'Elimina los elementos no detectados después de 12 horas';

  @override
  String get detectionKeywordsTitle => 'Palabras clave de detección';

  @override
  String get detectionKeywordsSubtitle =>
      'Palabras que activan la detección automática';

  @override
  String get detectionKeywordsSheetDesc =>
      'Estas palabras o frases cortas se comparan con los mensajes bancarios entrantes para detectar automáticamente ingresos (verde) y gastos (rojo). Toca cualquier palabra clave para editarla o eliminarla.';

  @override
  String get keywordsInYourLanguage => 'En tu idioma';

  @override
  String get keywordsEnglishSection => 'Inglés';

  @override
  String get keywordsOtherSection => 'Otro';

  @override
  String get noKeywordsYet => 'Aún no hay palabras clave';

  @override
  String get addKeywordTitle => 'Agregar palabra clave';

  @override
  String get keywordHint =>
      'p. ej., acreditado, o una frase corta como \"dinero recibido\"';

  @override
  String get editKeywordTitle => 'Editar palabra clave';

  @override
  String get removeKeyword => 'Eliminar palabra clave';

  @override
  String get testParserDiagnosticTitle =>
      'Diagnóstico de prueba del analizador';

  @override
  String get testParserDiagnosticDesc =>
      'Introduce un mensaje de notificación de ejemplo para ver cómo lo procesa nuestro analizador.';

  @override
  String get pasteNotificationHint =>
      'Pega aquí el texto de la notificación...';

  @override
  String get statusBalanceSync => 'Sincronización de saldo';

  @override
  String get statusNoActionDetected => 'No se detectó ninguna acción';

  @override
  String get transactionType => 'Tipo';

  @override
  String get resultLabelMerchant => 'Comercio';

  @override
  String get resultLabelBank => 'Banco';

  @override
  String get balanceLabel => 'Saldo';

  @override
  String get resultLabelConfidence => 'Confianza';

  @override
  String get unknown => 'Desconocido';

  @override
  String get general => 'General';

  @override
  String get notAvailable => 'N/D';

  @override
  String get close => 'Cerrar';

  @override
  String get parseText => 'Analizar texto';

  @override
  String get deleteAllDataTitle => 'Eliminar todos los datos';

  @override
  String get deleteAllDataWarningSubtitle =>
      '⚠️ Esta acción no se puede deshacer';

  @override
  String get resetIntroTitle => 'Restablecer introducción';

  @override
  String get resetIntroSubtitle =>
      'Mostrar las pantallas de introducción de nuevo';

  @override
  String get incomeCategories => 'Categorías de ingresos';

  @override
  String get incomeCategoriesDesc => 'Administra las categorías de ingresos';

  @override
  String get expenseCategories => 'Categorías de gastos';

  @override
  String get expenseCategoriesDesc => 'Administra las categorías de gastos';

  @override
  String get accountsTitle => 'Cuentas';

  @override
  String get accountsDesc => 'Administra tus cuentas';

  @override
  String get enterNamePlaceholder => 'Introduce el nombre...';

  @override
  String get aboutAppSubtitle => 'Desarrollador, privacidad, soporte y más';

  @override
  String get setMonthlySpendingLimit => 'Establece un límite de gasto mensual';

  @override
  String get joinPreviousMonthBalanceTitle => 'Incluir saldo del mes anterior';

  @override
  String get joinPreviousMonthBalanceDesc =>
      'Incluye el saldo del mes anterior en el total actual';

  @override
  String get setMonthlyBudgetTitle => 'Establecer presupuesto mensual';

  @override
  String get budgetAmountLabel => 'Importe del presupuesto';

  @override
  String get budgetUpdated => '¡Presupuesto actualizado!';

  @override
  String get confirmDeleteTitle => 'Confirmar eliminación';

  @override
  String get confirmDeleteAllDesc =>
      '¿Seguro que deseas eliminar todas las transacciones y restablecer tu saldo? Esta acción no se puede deshacer.';

  @override
  String get deleteAllButton => 'Eliminar todo';

  @override
  String get failedDeleteAllData =>
      'No se pudieron eliminar todos los datos. Inténtalo de nuevo.';

  @override
  String get resetIntroConfirmDesc =>
      'Esto mostrará las pantallas de introducción de nuevo la próxima vez que abras la app. Tus datos permanecerán sin cambios.';

  @override
  String editFieldTitle(String field) {
    return 'Editar $field';
  }

  @override
  String enterFieldHint(String field) {
    return 'Introduce $field';
  }

  @override
  String statusLabel(String status) {
    return 'Estado: $status';
  }

  @override
  String manageItemsTitle(String type) {
    return 'Gestionar $type';
  }

  @override
  String noItemsFound(String type) {
    return 'No se encontraron $type.';
  }

  @override
  String addItemButton(String type) {
    return 'Añadir $type';
  }

  @override
  String editItemTitle(String type) {
    return 'Editar $type';
  }

  @override
  String itemNameLabel(String type) {
    return 'Nombre de $type';
  }

  @override
  String get chooseIconLabel => 'Elegir icono';

  @override
  String monthlyLimitSubtitle(String budget) {
    return 'Límite mensual: $budget';
  }

  @override
  String failedResetIntro(String error) {
    return 'No se pudo restablecer la introducción. Inténtalo de nuevo.\\n$error';
  }

  @override
  String get failedUpdateAutoDetection =>
      'No se pudo actualizar la detección automática';

  @override
  String get actionCannotBeUndone => 'Esta acción no se puede deshacer.';

  @override
  String deleteTransactionsCountTitle(int count) {
    return '¿Eliminar $count transacciones?';
  }

  @override
  String deletedTransactionsCount(int count) {
    return 'Se eliminaron $count transacciones';
  }

  @override
  String get transactionHistoryTitle => 'Historial de transacciones';

  @override
  String get upiIdMissingTitle => 'Falta el ID de UPI';

  @override
  String get upiIdMissingDesc =>
      'Configura tu ID de UPI en Ajustes para solicitar dinero mediante código QR.';

  @override
  String get openSettings => 'Abrir ajustes';

  @override
  String get recipientFallback => 'Destinatario';

  @override
  String get paymentLinkCopied => '¡Enlace de pago copiado!';

  @override
  String get linkButton => 'Enlace';

  @override
  String get shareQr => 'Compartir QR';

  @override
  String get upiPaymentLinkSubject => 'Enlace de pago UPI';

  @override
  String requestingFrom(String name) {
    return 'Solicitando a $name';
  }

  @override
  String upiIdColonValue(String id) {
    return 'ID de UPI: $id';
  }

  @override
  String failedShareQr(String error) {
    return 'No se pudo compartir la imagen QR: $error';
  }

  @override
  String payViaUpiQrFor(String name) {
    return 'Pagar mediante código QR UPI para $name';
  }

  @override
  String get pleaseSelectPerson => 'Por favor, selecciona una persona';

  @override
  String get amountInInr => 'Importe en INR';

  @override
  String get currency => 'Moneda';

  @override
  String get selectCurrency => 'Seleccionar moneda';

  @override
  String get searchCurrency => 'Buscar moneda';

  @override
  String get autoDetectCurrency => 'Detectar moneda automáticamente';

  @override
  String get autoDetectCurrencyDesc =>
      'Coincide automáticamente con la región de tu dispositivo';

  @override
  String get popularCurrencies => 'Populares';

  @override
  String get allCurrencies => 'Todas las monedas';

  @override
  String get noCurrencyFound => 'No se encontró ninguna moneda';

  @override
  String get requiredField => 'Obligatorio';

  @override
  String get quickCategories => 'Categorías rápidas';

  @override
  String get saveToPerson => 'Guardar en persona';

  @override
  String get noPeopleCreateHint =>
      'Aún no se han añadido personas. Crea personas en la sección Personas.';

  @override
  String get selectPersonLabel => 'Seleccionar persona';

  @override
  String get selectCategoryTitle => 'Seleccionar categoría';

  @override
  String get updateTransactionButton => 'Actualizar transacción';

  @override
  String get saveTransactionButton => 'Guardar transacción';

  @override
  String linkedToRecord(String name) {
    return 'Vinculado al registro de $name';
  }

  @override
  String selectItemTitle(String type) {
    return 'Seleccionar $type';
  }

  @override
  String get personSingular => 'Persona';

  @override
  String get error => 'Error';

  @override
  String get retry => 'Reintentar';

  @override
  String get setupFailedRetry =>
      'No se pudo completar la configuración. Inténtalo de nuevo.';

  @override
  String get backButton => 'Atrás';

  @override
  String get voiceInputExampleHint => 'Di algo como \"Gasté 500 en la cena\"';

  @override
  String get autoDetectionEnabledSuccess =>
      '¡Detección automática activada correctamente!';

  @override
  String openingRequestQrFor(String name) {
    return 'Abriendo QR de solicitud para $name';
  }

  @override
  String get add => 'Añadir';

  @override
  String get uncategorized => 'Sin categoría';

  @override
  String get timeLabel => 'Hora';

  @override
  String get statusColumnLabel => 'Estado';

  @override
  String get completedLabel => 'Completado';

  @override
  String get notes => 'Notas';

  @override
  String get serviceLabel => 'Servicio';

  @override
  String get refIdLabel => 'ID de referencia';

  @override
  String get detectedViaLabel => 'Detectado vía';

  @override
  String get attachmentsLabel => 'Archivos adjuntos';

  @override
  String get originalLogLabel => 'Registro original';

  @override
  String get noNoteProvided => 'No se proporcionó ninguna nota';

  @override
  String get tapToUnlock => 'Toca para desbloquear';

  @override
  String get addPeopleEmptyDesc =>
      'Añade personas para rastrear transacciones con ellas';

  @override
  String get noPeopleMatchSearch => 'Ninguna persona coincide con tu búsqueda';

  @override
  String get okay => 'Vale';

  @override
  String get confirm => 'Confirmar';

  @override
  String get ok => 'Aceptar';

  @override
  String get unexpectedErrorOccurred => 'Se produjo un error inesperado';

  @override
  String get autoDetectionActive => 'Detección automática activa';

  @override
  String get unknownSource => 'Fuente desconocida';

  @override
  String get noMessageContentAvailable =>
      'No hay contenido de mensaje disponible';

  @override
  String get addManually => 'Añadir manualmente';

  @override
  String get detectedAsIncome => 'Detectado como ingreso';

  @override
  String get detectedAsExpense => 'Detectado como gasto';

  @override
  String sourceColonValue(String source) {
    return 'Fuente: $source';
  }

  @override
  String get sourceNotification => 'Notificación';

  @override
  String get sourceSms => 'SMS';

  @override
  String get sourceRecheckHistory => 'Historial reverificado';

  @override
  String get sourceManualAddHistory => 'Añadido manualmente (historial)';

  @override
  String get recentLabel => 'Reciente';

  @override
  String get oldestLabel => 'Más antiguo';

  @override
  String get highestLabel => 'Más alto';

  @override
  String get lowestLabel => 'Más bajo';

  @override
  String get glassBlurEffectsTitle => 'Efectos de desenfoque de vidrio';

  @override
  String get glassBlurEffectsSubtitle =>
      'Desenfoque suave en paneles de cristal y diálogos: usa más potencia de procesamiento, desactívalo en dispositivos antiguos para un rendimiento más fluido.';

  @override
  String get tourBalanceCardTitle => 'Su saldo';

  @override
  String get tourBalanceCardDesc =>
      'Toque para ver el detalle de ingresos y gastos. Mantenga pulsado para editar su saldo inicial.';

  @override
  String get tourAddIncomeTitle => 'Añadir ingreso';

  @override
  String get tourAddIncomeDesc => 'Registre el dinero que ha recibido.';

  @override
  String get tourMicTitle => 'Grabar por voz';

  @override
  String get tourMicDesc =>
      'Mantenga pulsado, diga el importe y el motivo, y suelte: se guarda automáticamente.';

  @override
  String get tourAddExpenseTitle => 'Añadir gasto';

  @override
  String get tourAddExpenseDesc => 'Registre el dinero que ha gastado.';

  @override
  String get tourAddPersonTitle => 'Añadir una persona';

  @override
  String get tourAddPersonDesc =>
      'Lleve el control de lo que se deben mutuamente.';

  @override
  String get tourPersonCardTitle => 'Abrir su libro de cuentas';

  @override
  String get tourPersonCardDesc =>
      'Toque una tarjeta para ver todo el historial con esta persona y saldar cuentas.';

  @override
  String get tourPayNowTitle => 'Saldar cuentas';

  @override
  String get tourPayNowDesc => 'Pague lo que le debe directamente por UPI.';

  @override
  String get tourEditPersonTitle => 'Editar persona';

  @override
  String get tourEditPersonDesc => 'Cambie su nombre o su foto.';

  @override
  String get tourDeletePersonTitle => 'Cuidado: mantener pulsado elimina';

  @override
  String get tourDeletePersonDesc =>
      'Mantener pulsado este encabezado elimina para siempre a la persona y su historial. Antes se le pedirá confirmación.';

  @override
  String get tourDeleteTxTitle => 'Mantenga pulsado para eliminar';

  @override
  String get tourDeleteTxDesc =>
      'Toque una transacción para editarla o manténgala pulsada para eliminarla.';

  @override
  String get replayTipsTitle => 'Mostrar consejos de nuevo';

  @override
  String get replayTipsSubtitle =>
      'Repite los recorridos con indicaciones en todas las pantallas.';

  @override
  String get replayTipsDone =>
      'Los consejos volverán a mostrarse la próxima vez que abra esas pantallas.';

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
  String get importSmsTitle => 'Importar desde SMS';

  @override
  String get importSmsSubtitle =>
      'Encuentre transacciones anteriores en su bandeja de SMS';

  @override
  String get importRangeAllTitle => 'Todos los mensajes';

  @override
  String get importRangeAllDesc => 'Analizar toda la bandeja de SMS';

  @override
  String get importRangeDateTitle => 'Desde una fecha';

  @override
  String get importRangeDateDesc => 'Analizar desde una fecha hasta hoy';

  @override
  String get importPickDateHelp => 'Importar mensajes desde';

  @override
  String get importScanning => 'Analizando sus mensajes…';

  @override
  String get importNothingFound => 'No se encontraron transacciones nuevas';

  @override
  String get importNothingFoundDesc =>
      'Ningún mensaje de este período coincidió con la detección automática, o ya está en su historial.';

  @override
  String get importPermissionTitle => 'Se necesita acceso a los SMS';

  @override
  String get importPermissionDesc =>
      'Permita el acceso a los SMS para que Aspends pueda encontrar los mensajes de su banco y de pagos.';

  @override
  String importFoundCount(int count) {
    return '$count encontradas';
  }

  @override
  String get importSelectAll => 'Seleccionar todo';

  @override
  String get importDeselectAll => 'Deseleccionar todo';

  @override
  String importConfirmButton(int count) {
    return 'Importar $count seleccionadas';
  }

  @override
  String importDone(int count) {
    return 'Importación completa: $count agregadas';
  }

  @override
  String get tourWalletsTitle => 'Sus cuentas';

  @override
  String get tourWalletsDesc =>
      'Deslice para ver el saldo de cada cuenta; la lista de abajo se filtra. Mantenga pulsado para renombrar o eliminar. La última tarjeta añade una cuenta.';

  @override
  String get tourDetectionTitle => 'Detección automática';

  @override
  String get tourDetectionDesc =>
      'Los SMS del banco y las notificaciones de pago se registran solos. Toque para revisar lo encontrado.';

  @override
  String get tourSearchTitle => 'Buscar y filtrar';

  @override
  String get tourSearchDesc =>
      'Busque en sus transacciones o use el botón de filtro para ordenar y filtrar por categoría o cuenta.';

  @override
  String get tourHomeTxTitle => 'Detalles de la transacción';

  @override
  String get tourHomeTxDesc =>
      'Toque una transacción para ver sus detalles y editarla o eliminarla.';

  @override
  String get tourPeopleSearchTitle => 'Buscar y ordenar';

  @override
  String get tourPeopleSearchDesc =>
      'Busque a alguien por nombre o use el botón de filtro para ordenar por nombre o por saldo.';

  @override
  String get tourPersonSummaryTitle => 'Quién debe a quién';

  @override
  String get tourPersonSummaryDesc =>
      'Muestra si le deben a usted o si usted debe, y el total acumulado.';

  @override
  String get tourRequestMoneyTitle => 'Solicitar dinero';

  @override
  String get tourRequestMoneyDesc =>
      'Muestre un código QR de UPI para que le paguen al instante.';

  @override
  String get tourPersonSortTitle => 'Ordenar el historial';

  @override
  String get tourPersonSortDesc =>
      'Ordene las transacciones por más recientes, más antiguas, mayor o menor importe.';

  @override
  String get tourPersonActionsTitle => 'Añadir y saldar';

  @override
  String get tourPersonActionsDesc =>
      'Toque + cuando le deban más, o − cuando usted deba más. «Liquidar saldo» deja el total en cero.';

  @override
  String get tourChartsRangeTitle => 'Elija un período';

  @override
  String get tourChartsRangeDesc =>
      'Cambie entre Todo, Día, Semana, Mes y Año: todo lo de abajo se ajusta.';

  @override
  String get tourChartsStatsTitle => 'Ingresos y gastos';

  @override
  String get tourChartsStatsDesc =>
      'Toque cualquiera de las tarjetas para ver las transacciones detrás del total.';

  @override
  String get tourChartsTabsTitle => 'Explora los gráficos';

  @override
  String get tourChartsTabsDesc =>
      'Toca una barra para ver sus cifras y, más abajo, una categoría para filtrar el historial.';

  @override
  String get tourSettingsSearchTitle => 'Buscar en ajustes';

  @override
  String get tourSettingsSearchDesc =>
      'Escriba para ir directamente a cualquier ajuste.';

  @override
  String get tourSettingsDetectionTitle => 'Detección automática';

  @override
  String get tourSettingsDetectionDesc =>
      'Active la detección automática desde SMS bancarios y notificaciones. Todo permanece en su teléfono.';

  @override
  String get tourSettingsBackupTitle => 'Copia de seguridad';

  @override
  String get tourSettingsBackupDesc =>
      'No hay cuenta ni servidor, así que haga aquí una copia completa para proteger sus datos.';

  @override
  String get tourSettingsReplayTitle => 'Repetir estos consejos';

  @override
  String get tourSettingsReplayDesc =>
      'Toque aquí en cualquier momento para volver a ver todos los recorridos.';

  @override
  String get budgets => 'Presupuestos';

  @override
  String get categoryBudgets => 'Presupuestos por categoría';

  @override
  String get categoryBudgetsDesc =>
      'Define un límite de gasto para cada categoría';

  @override
  String categoryBudgetsCount(int count) {
    return 'Presupuestos activos: $count';
  }

  @override
  String get addBudget => 'Añadir presupuesto';

  @override
  String get editBudget => 'Editar presupuesto';

  @override
  String get periodWeekly => 'Semanal';

  @override
  String get periodMonthly => 'Mensual';

  @override
  String get periodYearly => 'Anual';

  @override
  String budgetSpentOf(String spent, String limit) {
    return '$spent de $limit';
  }

  @override
  String budgetLeft(String amount) {
    return 'Quedan $amount';
  }

  @override
  String budgetDaysLeft(int count) {
    return 'Días restantes en este periodo: $count';
  }

  @override
  String budgetDailyAllowance(String amount) {
    return 'Puedes gastar $amount al día';
  }

  @override
  String get budgetNoBudgetsTitle => 'Aún no hay presupuestos por categoría';

  @override
  String get budgetNoBudgetsDesc =>
      'Añade un límite a una categoría y mira cuánto te queda mientras gastas.';

  @override
  String get budgetDuplicate =>
      'Esta categoría ya tiene un presupuesto para ese periodo';

  @override
  String get budgetSaved => 'Presupuesto guardado';

  @override
  String get deleteBudgetTitle => '¿Eliminar este presupuesto?';

  @override
  String get deleteBudgetDesc => 'Tus transacciones no se verán afectadas.';

  @override
  String get selectCategoryPrompt => 'Selecciona una categoría';

  @override
  String get budgetBiggestExpenses => 'Mayores gastos';

  @override
  String get budgetNoSpendingYet => 'Aún no hay gastos en este periodo';

  @override
  String get backupProtectTitle => '¿Proteger esta copia?';

  @override
  String get backupProtectDesc =>
      'Añade una contraseña para cifrar el archivo, o déjala vacía para guardarlo sin ella. Una contraseña olvidada no se puede recuperar.';

  @override
  String get backupPasswordOptionalLabel => 'Contraseña (opcional)';

  @override
  String get backupPasswordRepeatLabel => 'Repite la contraseña';

  @override
  String get backupPasswordMismatch => 'Las contraseñas no coinciden';

  @override
  String get backupPasswordTooShort => 'Usa al menos 8 caracteres';

  @override
  String get backupCreateAction => 'Crear copia';

  @override
  String get backupPasswordNeededTitle => 'Contraseña de la copia';

  @override
  String get backupPasswordNeededDesc =>
      'Esta copia está protegida con contraseña.';

  @override
  String get backupPasswordWrong => 'Esa contraseña no abrió la copia';

  @override
  String get passwordLabel => 'Contraseña';

  @override
  String get restoreAction => 'Restaurar';

  @override
  String get goals => 'Metas';

  @override
  String get goalsDesc => 'Ahorra para algo y marca lo que vas comprando';

  @override
  String goalsCount(int count) {
    return 'Metas: $count';
  }

  @override
  String get addGoal => 'Añadir meta';

  @override
  String get editGoal => 'Editar meta';

  @override
  String get goalTitleLabel => '¿Para qué es?';

  @override
  String get goalTargetLabel => 'Importe objetivo (opcional)';

  @override
  String get goalTargetHelp => 'Déjalo vacío para usar el total de la lista';

  @override
  String get goalDeadlineLabel => 'Fecha objetivo';

  @override
  String get goalNoDeadline => 'Sin fecha objetivo';

  @override
  String get goalNoGoalsTitle => 'Aún no hay metas';

  @override
  String get goalNoGoalsDesc =>
      'Crea una meta para un viaje, un gadget o una boda, anota lo que necesitas y mira cómo se completa.';

  @override
  String get goalSaved => 'Meta guardada';

  @override
  String get deleteGoalTitle => '¿Eliminar esta meta?';

  @override
  String get deleteGoalDesc => 'Su lista también se eliminará.';

  @override
  String goalFundedOf(String funded, String target) {
    return '$funded de $target';
  }

  @override
  String get goalSavedLabel => 'Apartado';

  @override
  String get goalBoughtLabel => 'Comprado';

  @override
  String get goalRemainingLabel => 'Falta';

  @override
  String goalPerMonth(String amount) {
    return 'Aparta $amount al mes para llegar a tiempo';
  }

  @override
  String goalDaysLeft(int count) {
    return 'Días restantes: $count';
  }

  @override
  String get goalOverdue => 'Fecha objetivo superada';

  @override
  String get goalReached => 'Meta alcanzada';

  @override
  String get goalUpdateSavings => 'Actualizar ahorro';

  @override
  String get goalSavingsLabel => 'Importe apartado';

  @override
  String get goalChecklist => 'Lista';

  @override
  String goalChecklistProgress(int done, int total) {
    return '$done de $total hechos';
  }

  @override
  String get addItem => 'Añadir elemento';

  @override
  String get editItem => 'Editar elemento';

  @override
  String get goalItemTitleLabel => 'Elemento';

  @override
  String get goalItemPriceLabel => 'Precio (opcional)';

  @override
  String get goalItemLinkLabel => 'Tienda o enlace (opcional)';

  @override
  String get goalNoItems => 'Aún no hay nada en la lista';

  @override
  String get goalItemRequired => 'Escribe un nombre';

  @override
  String get sortAdded => 'Orden de creación';

  @override
  String get sortPendingFirst => 'Pendientes primero';

  @override
  String get sortCheapest => 'Más baratos';

  @override
  String get sortMostExpensive => 'Más caros';

  @override
  String get goalLogExpense => 'Añadir como gasto';

  @override
  String goalItemBought(String title) {
    return '“$title” marcado como comprado';
  }

  @override
  String get pinGoal => 'Fijar en inicio';

  @override
  String get unpinGoal => 'Quitar de inicio';

  @override
  String get openLink => 'Abrir enlace';

  @override
  String get paste => 'Pegar';

  @override
  String get netFlowTitle => 'Flujo neto';

  @override
  String get netFlowDesc => 'Total acumulado de ingresos menos gastos';

  @override
  String get netFlowNeedsMoreDays =>
      'Añade transacciones en más de un día para ver la tendencia';

  @override
  String get savingsRate => 'Tasa de ahorro';

  @override
  String get spendingVsPrevious => 'Gasto frente al periodo anterior';

  @override
  String get recurringTitle => 'Transacciones recurrentes';

  @override
  String get recurringDesc =>
      'Alquiler, sueldo, suscripciones: registrados por ti a tiempo';

  @override
  String recurringCount(int count) {
    return 'Activas: $count';
  }

  @override
  String get addRecurring => 'Añadir recurrente';

  @override
  String get editRecurring => 'Editar recurrente';

  @override
  String get recurringNameLabel => 'Nombre (p. ej. Alquiler)';

  @override
  String get recurringNextDateLabel => 'Próxima fecha';

  @override
  String get recurringEndDateLabel => 'Termina';

  @override
  String get recurringNoEnd => 'Nunca';

  @override
  String get recurringAutoPostTitle => 'Añadir automáticamente';

  @override
  String get recurringAutoPostOnDesc =>
      'Se registra en tus transacciones cuando llega la fecha';

  @override
  String get recurringAutoPostOffDesc =>
      'Recibirás un aviso y podrás registrarla u omitirla';

  @override
  String get recurringSaved => 'Transacción recurrente guardada';

  @override
  String get deleteRecurringTitle => '¿Eliminar esta transacción recurrente?';

  @override
  String get deleteRecurringDesc =>
      'Las transacciones que ya añadió se conservan.';

  @override
  String get recurringEmptyTitle => 'Aún no hay nada recurrente';

  @override
  String get recurringEmptyDesc =>
      'Añade el alquiler, el sueldo o una suscripción una vez y se seguirá registrando a tiempo.';

  @override
  String get recurringDueNow => 'Pendientes ahora';

  @override
  String get recurringAllRules => 'Todas las recurrentes';

  @override
  String recurringWaitingCount(int count) {
    return 'Vencimientos pendientes: $count';
  }

  @override
  String get recurringRecordNow => 'Registrar';

  @override
  String get recurringRecorded => 'Transacción registrada';

  @override
  String recurringNextOn(String date) {
    return 'Próxima: $date';
  }

  @override
  String get recurringPaused => 'En pausa';

  @override
  String recurringDueTitle(String name) {
    return 'Vence hoy: $name';
  }

  @override
  String recurringPostedCount(int count) {
    return 'Transacciones recurrentes registradas: $count';
  }

  @override
  String get periodDaily => 'Diario';

  @override
  String get selectAccountPrompt => 'Selecciona una cuenta';

  @override
  String get remindersSection => 'Recordatorios y recurrentes';

  @override
  String get dailyReminderSettingTitle => 'Recordatorio diario';

  @override
  String dailyReminderSettingDesc(String time) {
    return 'Todos los días a las $time';
  }

  @override
  String get dailyReminderOffDesc => 'Recibe un aviso para anotar tus gastos';

  @override
  String get dailyReminderTitle => 'Anota los gastos de hoy';

  @override
  String get dailyReminderBody =>
      'Tómate un momento para añadir las transacciones de hoy.';

  @override
  String get remindersChannelName => 'Recordatorios';

  @override
  String get notificationsDenied =>
      'Las notificaciones de Aspends están desactivadas. Permítelas en los ajustes del sistema para recibir recordatorios.';

  @override
  String get subcategoryOfLabel => 'Subcategoría de';

  @override
  String get subcategoryNone => 'Ninguna (nivel principal)';

  @override
  String budgetIncludes(String names) {
    return 'Incluye: $names';
  }

  @override
  String walletCurrencyTitle(String wallet) {
    return 'Moneda de $wallet';
  }

  @override
  String get walletCurrencyDesc =>
      'Los importes de esta cartera se introducen y muestran en esta moneda.';

  @override
  String exchangeRateLabel(String code, String base) {
    return '1 $code en $base';
  }

  @override
  String get exchangeRateHelp =>
      'Se usa para incluir esta cartera en totales, presupuestos y gráficos. No se consulta nada en línea: actualízalo cuando quieras.';

  @override
  String get exchangeRateInvalid => 'Introduce un tipo mayor que cero';

  @override
  String get walletCurrencySaved => 'Moneda de la cartera actualizada';

  @override
  String get appColorDefault => 'Predeterminado';

  @override
  String get adaptiveColorDesc =>
      'Usa los colores del sistema. En Android 12 y posteriores siguen tu fondo de pantalla.';

  @override
  String get netLabel => 'Neto';

  @override
  String get incomeVsSpendingTitle => 'Ingresos y gastos';

  @override
  String get spendingByCategoryTitle => 'Gasto por categoría';

  @override
  String get spendingByCategoryDesc =>
      'Toca una categoría para filtrar el historial';

  @override
  String get weekdayTitle => 'Cuándo gastas';

  @override
  String get weekdayDesc => 'Gasto total por día de la semana';

  @override
  String showAll(int count) {
    return 'Ver las $count';
  }

  @override
  String get showLess => 'Ver menos';

  @override
  String get vsPreviousPeriod => 'vs anterior';

  @override
  String get previousPeriod => 'Periodo anterior';

  @override
  String get nextPeriod => 'Periodo siguiente';

  @override
  String get jumpToCurrent => 'Ir al periodo actual';

  @override
  String get aboutRate => 'Valorar';

  @override
  String get aboutShare => 'Compartir';

  @override
  String get aboutSource => 'Código';

  @override
  String get aboutSupport => 'Ayuda';

  @override
  String aboutShareText(String url) {
    return 'Controlo mis gastos con Aspends: privada, sin conexión y gratis: $url';
  }

  @override
  String get aboutVersion => 'Versión';

  @override
  String get aboutVersionCopied => 'Versión copiada';

  @override
  String navTabSemantic(String label) {
    return 'Pestaña $label';
  }

  @override
  String get pressBackAgainToExit => 'Pulsa atrás de nuevo para salir';
}
