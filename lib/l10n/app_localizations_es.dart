// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Spanish Castilian (`es`).
class AppLocalizationsEs extends AppLocalizations {
  AppLocalizationsEs([String locale = 'es']) : super(locale);

  @override
  String get templatesEmpty =>
      'No hay plantillas. Crea una con + o añade las predeterminadas desde Ajustes.';

  @override
  String get generateKeyFile => 'Generar archivo de clave';

  @override
  String get errorCreateKeyFile =>
      'No se ha podido guardar y verificar el archivo de clave.';

  @override
  String get settingsLanguage => 'Idioma';

  @override
  String get settingsLanguageSystem => 'Del sistema';

  @override
  String get appTitle => 'KeePassMobile';

  @override
  String get navigationHome => 'Inicio';

  @override
  String get navigationGenerate => 'Generar';

  @override
  String get navigationCheck => 'Revisar';

  @override
  String get demoDatabaseSubtitle =>
      'Base de datos de ejemplo · Contraseña: demo1234';

  @override
  String get demoDatabasePassword => 'Contraseña de ejemplo: demo1234';

  @override
  String get demoDatabaseRemoveTitle => 'Eliminar la base de datos de ejemplo';

  @override
  String get demoDatabaseRemoveMessage =>
      '¿Quieres eliminar la base de datos de ejemplo? No podrás restaurarla.';

  @override
  String get demoDatabaseRemoveWithRecents =>
      'Si desactivas «Recordar archivos recientes», también se eliminará la base de datos de ejemplo y no podrás restaurarla. ¿Continuar?';

  @override
  String get demoDatabaseRemoveConfirm => 'Confirmar';

  @override
  String get fileSelectTitle => 'Abrir base de datos';

  @override
  String get fileSelectOpenMenu => 'Acciones de la base de datos';

  @override
  String get fileSelectOpenFile => 'Abrir archivo';

  @override
  String get fileSelectNewDatabase => 'Nueva base';

  @override
  String get fileSelectRecentFiles => 'Archivos recientes';

  @override
  String get fileSelectNoRecent =>
      'No hay archivos recientes. Abre una base de datos KeePass (.kdbx) para empezar.';

  @override
  String get fileSelectRemove => 'Quitar de los archivos recientes';

  @override
  String get remoteOpenTitle => 'Abrir desde un servidor';

  @override
  String get remoteServerType => 'Tipo de servidor';

  @override
  String get remoteServerWebDav => 'WebDAV';

  @override
  String get remoteServerNextcloud => 'Nextcloud';

  @override
  String get remoteServerOwnCloud => 'ownCloud';

  @override
  String get remoteAddress => 'Dirección';

  @override
  String get remoteAddressHintWebDav => 'https://servidor/carpeta/';

  @override
  String get remoteAddressHintCloud => 'https://servidor';

  @override
  String get remoteUserName => 'Nombre de usuario';

  @override
  String get remotePassword => 'Contraseña';

  @override
  String get remoteRemember => 'Recordar las credenciales';

  @override
  String get remoteRememberHint =>
      'Se guardan en el almacenamiento seguro del dispositivo. De lo contrario, se piden cada vez que abres el archivo.';

  @override
  String get remoteConnect => 'Conectar';

  @override
  String get remoteUp => 'Carpeta superior';

  @override
  String get remoteEmptyFolder => 'Carpeta vacía';

  @override
  String get remoteCancel => 'Cancelar';

  @override
  String get remoteSignIn => 'Iniciar sesión';

  @override
  String remoteCredentialsTitle(String server) {
    return 'Iniciar sesión en $server';
  }

  @override
  String get remoteCredentialsFailed =>
      'El servidor ha rechazado el nombre de usuario o la contraseña.';

  @override
  String get remoteCertificateTitle => 'Certificado desconocido';

  @override
  String remoteCertificateBody(String server) {
    return 'El sistema no reconoce el certificado de $server. Acéptalo solo si esta huella SHA-256 coincide con la de tu servidor:';
  }

  @override
  String get remoteCertificateAccept => 'Aceptar';

  @override
  String get errorRemoteAuth =>
      'El servidor ha rechazado el nombre de usuario o la contraseña.';

  @override
  String get errorRemoteUnreachable =>
      'No se puede acceder al servidor. Comprueba la conexión y la dirección.';

  @override
  String get errorRemoteNotFound =>
      'No se encuentra el archivo o la carpeta en el servidor.';

  @override
  String errorRemoteServer(int status) {
    return 'El servidor ha devuelto un error ($status).';
  }

  @override
  String get errorRemoteInsecure =>
      'Usa una dirección https:// para que la conexión esté cifrada.';

  @override
  String get errorRemoteCanceled => 'Se ha cancelado el acceso al servidor.';

  @override
  String get errorRemoteAddress => 'Dirección no válida.';

  @override
  String get unlockPassword => 'Contraseña maestra';

  @override
  String get unlockShowPassword => 'Mostrar contraseña';

  @override
  String get unlockHidePassword => 'Ocultar contraseña';

  @override
  String get unlockKeyFile => 'Archivo de clave';

  @override
  String get unlockNoKeyFile => 'Sin archivo de clave';

  @override
  String get unlockChooseKeyFile => 'Elegir archivo de clave';

  @override
  String get unlockRemoveKeyFile => 'Quitar archivo de clave';

  @override
  String get unlockButton => 'Desbloquear';

  @override
  String get unlockInProgress => 'Desbloqueando…';

  @override
  String get errorInvalidCredentials =>
      'Contraseña o archivo de clave incorrectos.';

  @override
  String get errorFileCorrupted =>
      'El archivo está dañado o no es una base de datos KeePass.';

  @override
  String get errorUnsupported =>
      'Formato de base de datos o algoritmo no compatible.';

  @override
  String get errorFileTooLarge => 'El archivo supera el límite de 128 MiB.';

  @override
  String get errorDatabasePayloadTooLarge =>
      'La base de datos supera el límite de tamaño una vez descomprimida.';

  @override
  String get errorDatabaseKdfTooCostly =>
      'Los parámetros de derivación de claves superan los límites de memoria o de cálculo admitidos.';

  @override
  String get errorKeyFileUnavailable =>
      'No se ha podido leer el archivo de clave. Vuelve a elegirlo.';

  @override
  String get errorFileUnavailable =>
      'No se ha podido leer la base de datos. Vuelve a abrir el archivo.';

  @override
  String get errorGeneric => 'No se ha podido abrir la base de datos.';

  @override
  String get groupLock => 'Bloquear base de datos';

  @override
  String get groupEmpty => 'Este grupo está vacío.';

  @override
  String get entryUntitled => '(sin título)';

  @override
  String get cancel => 'Cancelar';

  @override
  String get saving => 'Guardando…';

  @override
  String get searchTitle => 'Buscar';

  @override
  String get searchHint => 'Buscar entradas';

  @override
  String get searchClear => 'Borrar búsqueda';

  @override
  String get searchNoResults => 'No se han encontrado entradas.';

  @override
  String get favoritesTitle => 'Favoritos';

  @override
  String get recentPasswordsTitle => 'Contraseñas recientes';

  @override
  String get settingsRecentPasswordsHint =>
      'Mostrar en Inicio las entradas de las que copies un campo o un código OTP.';

  @override
  String get settingsRecentPasswordLimit => 'Número de contraseñas recientes';

  @override
  String get favoritesEmpty => 'No hay entradas favoritas.';

  @override
  String get entryFavoriteAdd => 'Añadir a favoritos';

  @override
  String get entryFavoriteRemove => 'Quitar de favoritos';

  @override
  String get groupAddEntry => 'Añadir entrada o grupo';

  @override
  String get entryTitle => 'Título';

  @override
  String get entryUserName => 'Nombre de usuario';

  @override
  String get entryPassword => 'Contraseña';

  @override
  String get entryUrl => 'URL';

  @override
  String get entryOverrideUrl => 'URL alternativa';

  @override
  String get entryNotes => 'Notas';

  @override
  String entryCopy(String field) {
    return 'Copiar $field';
  }

  @override
  String get entryShow => 'Mostrar';

  @override
  String get entryHide => 'Ocultar';

  @override
  String get entryHiddenValue => 'Valor oculto';

  @override
  String entryCopied(int seconds) {
    String _temp0 = intl.Intl.pluralLogic(
      seconds,
      locale: localeName,
      other: 'Copiado. El portapapeles se vaciará en $seconds segundos.',
      many: 'Copiado. El portapapeles se vaciará en $seconds segundos.',
      one: 'Copiado. El portapapeles se vaciará en $seconds segundo.',
    );
    return '$_temp0';
  }

  @override
  String get entryEdit => 'Editar';

  @override
  String get entryDelete => 'Eliminar';

  @override
  String itemsSelected(int count) {
    return 'Selección: $count';
  }

  @override
  String get itemsSelectAll => 'Seleccionar todo';

  @override
  String get itemsSelectAllShort => 'Todo';

  @override
  String get itemsDeleteRecycle =>
      '¿Mover los elementos seleccionados y su contenido a la papelera?';

  @override
  String get itemsDeletePermanent =>
      '¿Eliminar definitivamente los elementos seleccionados y su contenido? Esta acción no se puede deshacer.';

  @override
  String get entryDeleteConfirmRecycle =>
      '¿Eliminar esta entrada? Se moverá a la papelera.';

  @override
  String get entryDeleteConfirmPermanent =>
      '¿Eliminar esta entrada definitivamente? Esta acción no se puede deshacer.';

  @override
  String get entryEditTitleNew => 'Nueva entrada';

  @override
  String get entryEditTitle => 'Editar entrada';

  @override
  String get entryEditSave => 'Guardar';

  @override
  String get entryEditAddField => 'Añadir campo';

  @override
  String get entryEditFieldName => 'Nombre del campo';

  @override
  String get entryEditFieldValue => 'Valor';

  @override
  String get entryEditFieldProtected => 'Protegido';

  @override
  String get entryEditRemoveField => 'Quitar campo';

  @override
  String get entryEditFieldNameRequired => 'Introduce un nombre';

  @override
  String get entryEditFieldNameDuplicate => 'Este nombre ya está en uso';

  @override
  String get entryEditFieldNameReserved =>
      'Este nombre está reservado para un campo estándar';

  @override
  String get entryEditDiscardTitle => '¿Descartar los cambios?';

  @override
  String get entryEditDiscard => 'Descartar';

  @override
  String get entryEditKeepEditing => 'Seguir editando';

  @override
  String get errorSaveUnavailable =>
      'No se puede guardar porque el archivo ya no está disponible. Los cambios no se han guardado.';

  @override
  String get errorSaveFailed => 'No se han podido guardar los cambios.';

  @override
  String get errorSaveBusy => 'Ya hay un guardado en curso.';

  @override
  String get errorSaveLocked => 'La base de datos se ha bloqueado.';

  @override
  String get entryEditGenerate => 'Generar contraseña';

  @override
  String get entryTotp => 'TOTP';

  @override
  String entryTotpRemaining(int seconds) {
    return '$seconds s';
  }

  @override
  String get entryTotpInvalid => 'Configuración de TOTP no válida.';

  @override
  String get generatorTitle => 'Generador de contraseñas';

  @override
  String get generatorUse => 'Usar';

  @override
  String get generatorRegenerate => 'Volver a generar';

  @override
  String generatorEntropy(int bits) {
    return 'Entropía: $bits bits';
  }

  @override
  String get generatorInvalid =>
      'Elige al menos un tipo de carácter o un número de palabras.';

  @override
  String get generatorNoValue => 'Generar una nueva contraseña';

  @override
  String get generatorProfile => 'Perfil';

  @override
  String get generatorProfileCustom => 'Personalizado';

  @override
  String get generatorCharacters => 'Caracteres';

  @override
  String get generatorLength => 'Longitud';

  @override
  String get generatorUpperCase => 'Mayúsculas (A-Z)';

  @override
  String get generatorLowerCase => 'Minúsculas (a-z)';

  @override
  String get generatorDigits => 'Dígitos (0-9)';

  @override
  String get generatorMinus => 'Guion (-)';

  @override
  String get generatorUnderline => 'Guion bajo (_)';

  @override
  String get generatorSpace => 'Espacio';

  @override
  String get generatorSpecials => 'Especiales';

  @override
  String get generatorSpecialsExtended => 'Especiales adicionales';

  @override
  String generatorBrackets(String chars) {
    return 'Paréntesis y corchetes ($chars)';
  }

  @override
  String generatorExcludeLookAlike(String chars) {
    return 'Excluir caracteres similares ($chars)';
  }

  @override
  String get generatorAtLeastOne => 'Al menos un carácter de cada grupo';

  @override
  String get generatorPassphrase => 'Frase de contraseña';

  @override
  String get generatorWordCount => 'Número de palabras';

  @override
  String get generatorSeparator => 'Separador';

  @override
  String get generatorCaseLower => 'minúsculas';

  @override
  String get generatorCaseUpper => 'MAYÚSCULAS';

  @override
  String get generatorCasePascal => 'Inicial mayúscula';

  @override
  String get settingsTitle => 'Ajustes';

  @override
  String get settingsDatabase => 'Base de datos';

  @override
  String get settingsSecurity => 'Seguridad';

  @override
  String get settingsDisplay => 'Apariencia';

  @override
  String get settingsFiles => 'Archivos';

  @override
  String get settingsSourceCode => 'Código fuente';

  @override
  String get settingsSourceCodeHost => 'GitHub';

  @override
  String get settingsPrivacyPolicy => 'Política de privacidad';

  @override
  String get settingsAbout => 'Acerca de';

  @override
  String get settingsAppVersion => 'Versión de la aplicación';

  @override
  String get settingsClipboardTimeout => 'Vaciar el portapapeles después de';

  @override
  String get settingsLockTimeout => 'Bloquear tras un periodo de inactividad';

  @override
  String get settingsLockNever => 'Nunca';

  @override
  String settingsSeconds(int seconds) {
    String _temp0 = intl.Intl.pluralLogic(
      seconds,
      locale: localeName,
      other: '$seconds segundos',
      many: '$seconds segundos',
      one: '$seconds segundo',
    );
    return '$_temp0';
  }

  @override
  String settingsMinutes(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes minutos',
      many: '$minutes minutos',
      one: '$minutes minuto',
    );
    return '$_temp0';
  }

  @override
  String get settingsLockOnScreenOff => 'Bloquear al apagarse la pantalla';

  @override
  String get settingsLockOnScreenOffHint =>
      'En iOS, la base de datos se bloquea al bloquear el dispositivo solo si hay un código de acceso configurado.';

  @override
  String get settingsSecureScreen => 'Proteger pantalla';

  @override
  String get screenProtectionWarning =>
      'No se ha podido proteger la pantalla. Si continúas, el contenido de la base de datos podría aparecer en capturas o grabaciones de pantalla.';

  @override
  String get screenProtectionContinue => 'Continuar asumiendo el riesgo';

  @override
  String get settingsSecureScreenHint =>
      'Impide las capturas y grabaciones de pantalla y oculta la vista previa en las aplicaciones recientes.';

  @override
  String get settingsOpenNotification =>
      'Notificación de base de datos abierta';

  @override
  String get settingsOpenNotificationHint =>
      'Mientras haya una base de datos abierta, se mostrará una notificación con la acción Bloquear.';

  @override
  String get settingsAutofill => 'Autorrelleno';

  @override
  String get settingsAutofillOn =>
      'KeePassMobile es el servicio de autorrelleno';

  @override
  String get settingsAutofillOff =>
      'Toca para elegir KeePassMobile en los ajustes del sistema';

  @override
  String get autofillChooseDatabase => 'Elegir base de datos';

  @override
  String get autofillNoRecentFiles =>
      'No hay bases de datos recientes. Abre primero la base de datos en KeePassMobile.';

  @override
  String get autofillClose => 'Cerrar';

  @override
  String get autofillPickTitle => 'Elegir entrada';

  @override
  String autofillFor(String target) {
    return 'Para $target';
  }

  @override
  String get autofillMatches => 'Entradas para esta aplicación o sitio';

  @override
  String autofillSiteInApp(String domain, String app) {
    return '$domain en $app';
  }

  @override
  String get autofillApproximateTitle => 'Confirmar destinatario';

  @override
  String autofillApproximateBody(String entry, String target) {
    return '«$entry» solo coincide por un dominio relacionado o por el texto de búsqueda. ¿Rellenar las credenciales en $target?';
  }

  @override
  String autofillAppIdentityWarning(String entry, String app) {
    return '«$entry» está vinculada a $app. Antes de rellenar las credenciales, confirma que reconoces la aplicación instalada.';
  }

  @override
  String get autofillFillAndRememberApp => 'Recordar';

  @override
  String get autofillSaveAndRememberApp =>
      'Crear entrada y recordar aplicación';

  @override
  String get autofillRememberAppSignature =>
      'Si eliges «Recordar», se rellenarán los campos y se guardará en este dispositivo el certificado de firma de la aplicación para futuros autorrellenos.';

  @override
  String get autofillNoMatches =>
      'No se han encontrado entradas. Busca en la base de datos a continuación.';

  @override
  String get autofillSearchAll => 'Buscar en la base de datos';

  @override
  String get autofillSearchHint => 'Buscar';

  @override
  String autofillDomainWarning(String app, String domain) {
    return 'La aplicación $app indica que muestra el sitio $domain. Otra aplicación podría afirmar lo mismo para obtener las credenciales del sitio. Usa las entradas del sitio solo si confías en la aplicación.';
  }

  @override
  String get autofillUseDomainOnce => 'Usar el sitio esta vez';

  @override
  String get autofillUseDomainAlways =>
      'Usar siempre el sitio en esta aplicación';

  @override
  String get autofillRememberTitle => '¿Recordar la entrada?';

  @override
  String autofillRememberBody(String target, String entry, String field) {
    return 'Se usarán las credenciales de «$entry» y se recordará su asociación con $target. Se añadirá el campo $field a la entrada y se guardará la base de datos.';
  }

  @override
  String get autofillFillOnly => 'Solo esta vez';

  @override
  String get autofillFillAndRemember => 'Recordar';

  @override
  String get openNotificationChannel => 'Base de datos abierta';

  @override
  String get openNotificationText => 'Base de datos abierta';

  @override
  String get openNotificationLock => 'Bloquear';

  @override
  String get settingsMaskPassword => 'Ocultar contraseñas';

  @override
  String get settingsMaskTotp => 'Ocultar códigos TOTP';

  @override
  String get settingsShowGroupNameInSearch =>
      'Mostrar el nombre del grupo en los resultados de búsqueda';

  @override
  String get settingsShowGroupInEntry =>
      'Mostrar el grupo en los detalles de la entrada';

  @override
  String get settingsListTextSize => 'Tamaño del texto en las listas';

  @override
  String get settingsSizeSmall => 'Pequeño';

  @override
  String get settingsSizeMedium => 'Mediano';

  @override
  String get settingsSizeLarge => 'Grande';

  @override
  String get entryGroup => 'Grupo';

  @override
  String get entryCreated => 'Creación';

  @override
  String get entryModified => 'Última modificación';

  @override
  String get settingsShowUserName =>
      'Mostrar el nombre de usuario en las listas';

  @override
  String get settingsTheme => 'Tema';

  @override
  String get settingsThemeSystem => 'Del sistema';

  @override
  String get settingsThemeLight => 'Claro';

  @override
  String get settingsThemeDark => 'Oscuro';

  @override
  String get settingsRememberRecentFiles => 'Recordar archivos recientes';

  @override
  String get settingsRememberKeyFile => 'Recordar archivo de clave';

  @override
  String get createDatabaseTitle => 'Nueva base de datos';

  @override
  String get createDatabaseConfirm => 'Confirmar contraseña';

  @override
  String get createDatabaseButton => 'Crear base de datos';

  @override
  String get createDatabaseInProgress => 'Creando…';

  @override
  String get createDatabaseKeyRequired =>
      'Introduce una contraseña o elige un archivo de clave.';

  @override
  String get createDatabaseMismatch => 'Las contraseñas no coinciden.';

  @override
  String get createDatabaseInfo =>
      'La base de datos usa KDBX 4, AES-256 y Argon2id (64 MiB). A continuación, elige dónde guardarla.';

  @override
  String get errorCreateFailed =>
      'No se ha podido crear la base de datos. No se ha abierto ningún archivo.';

  @override
  String get groupMore => 'Más acciones';

  @override
  String get groupSort => 'Ordenar';

  @override
  String get groupSortAscending => 'Nombre: A–Z';

  @override
  String get groupSortDescending => 'Nombre: Z–A';

  @override
  String get groupSortDatabase => 'Orden de la base de datos';

  @override
  String get groupSortModification => 'Modificación: más recientes primero';

  @override
  String get groupSortCreation => 'Creación: más antiguas primero';

  @override
  String get dbSettingsTitle => 'Ajustes de la base de datos';

  @override
  String get dbSettingsTemplatesGroup => 'Grupo de plantillas de entradas';

  @override
  String get dbSettingsTemplatesNone => 'Ninguno';

  @override
  String get dbSettingsName => 'Nombre de la base de datos';

  @override
  String get dbSettingsRootGroupName => 'Nombre del grupo raíz';

  @override
  String get dbSettingsDefaultUserName => 'Nombre de usuario predeterminado';

  @override
  String get dbSettingsRecycleBin => 'Papelera';

  @override
  String get dbSettingsHistoryMaxItems =>
      'Versiones en el historial de cada entrada';

  @override
  String get dbSettingsHistoryMaxSize =>
      'Tamaño máximo del historial de cada entrada (MiB)';

  @override
  String get dbSettingsEmptyUnlimited =>
      'Dejar en blanco para no establecer límite';

  @override
  String dbSettingsEncryption(int version) {
    return 'Cifrado (KDBX $version)';
  }

  @override
  String get dbSettingsCipher => 'Algoritmo de cifrado';

  @override
  String get dbSettingsKdf => 'Derivación de clave';

  @override
  String get dbSettingsRounds => 'Rondas de transformación';

  @override
  String get dbSettingsMemory => 'Memoria (MiB)';

  @override
  String get dbSettingsIterations => 'Iteraciones';

  @override
  String get dbSettingsParallelism => 'Paralelismo (hilos)';

  @override
  String get dbSettingsMeasure => 'Medir el tiempo de apertura';

  @override
  String dbSettingsMeasured(String seconds) {
    return 'Abrir la base en este dispositivo lleva unos $seconds s.';
  }

  @override
  String dbSettingsRange(int min, int max) {
    return 'Introduce un valor entre $min y $max.';
  }

  @override
  String get dbSettingsSaved => 'Ajustes de la base de datos guardados.';

  @override
  String get cipherAes => 'AES-256';

  @override
  String get cipherChaCha20 => 'ChaCha20';

  @override
  String get cipherTwofish => 'Twofish';

  @override
  String get kdfAes => 'AES-KDF';

  @override
  String get kdfArgon2d => 'Argon2d';

  @override
  String get kdfArgon2id => 'Argon2id';

  @override
  String get changeKeyTitle => 'Cambiar clave maestra';

  @override
  String get changeKeyNewPassword => 'Nueva contraseña maestra';

  @override
  String get changeKeyButton => 'Cambiar clave';

  @override
  String get changeKeyInProgress => 'Cambiando clave…';

  @override
  String get changeKeyInfo =>
      'Después del cambio, la base de datos solo se podrá abrir con la clave nueva.';

  @override
  String get changeKeyDone => 'Clave maestra cambiada.';

  @override
  String get exportTitle => 'Exportar una copia';

  @override
  String exportDone(String name) {
    return 'Copia cifrada exportada: $name';
  }

  @override
  String get entryEditTotpSetup => 'Configurar TOTP';

  @override
  String get entryEditTotpUri => 'URI otpauth://';

  @override
  String get entryEditTotpHint =>
      'Pega la dirección otpauth:// del servicio (suele aparecer junto al código QR). Sustituirá la configuración TOTP de la entrada.';

  @override
  String get entryEditTotpInvalid => 'URI otpauth:// no válido.';

  @override
  String get entryEditTotpApply => 'Aplicar';

  @override
  String get generatorSaveProfile => 'Guardar como perfil';

  @override
  String get generatorRemoveProfile => 'Eliminar perfil';

  @override
  String get generatorProfileName => 'Nombre del perfil';

  @override
  String get generatorProfileReserved =>
      'Este nombre pertenece a un perfil integrado.';

  @override
  String get fileSelectNotPersistent =>
      'Solo se podrá acceder a este archivo mientras la aplicación esté abierta. Más adelante tendrás que volver a elegirlo.';

  @override
  String get deviceBlockedTitle => 'Dispositivo no seguro';

  @override
  String get deviceBlockedBody =>
      'KeePassMobile no se puede usar en dispositivos con acceso root, con jailbreak o con una configuración insegura. La aplicación permanece bloqueada para proteger tus bases de datos.';

  @override
  String get entryIcon => 'Icono';

  @override
  String get entryEditChooseIcon => 'Elegir icono';

  @override
  String entryEditIconNumber(int number) {
    return 'Icono $number';
  }

  @override
  String get entryExpires => 'Caduca';

  @override
  String entryExpiresOn(String date) {
    return 'Caduca el $date';
  }

  @override
  String entryExpiredOn(String date) {
    return 'Caducó el $date';
  }

  @override
  String get entryEditExpiryDate => 'Fecha de caducidad';

  @override
  String get entryTags => 'Etiquetas';

  @override
  String get entryEditTagsHint => 'Separadas por comas o puntos y coma';

  @override
  String get entryHistory => 'Historial';

  @override
  String entryHistoryVersion(String date) {
    return 'Versión del $date';
  }

  @override
  String entryHistoryReadOnly(String version) {
    return '$version, solo lectura.';
  }

  @override
  String get entryHistoryRestore => 'Restaurar';

  @override
  String get entryHistoryDelete => 'Eliminar versión';

  @override
  String get entryHistoryRestoreConfirm =>
      '¿Restaurar esta versión? La versión actual se conservará en el historial.';

  @override
  String get entryHistoryDeleteConfirm =>
      '¿Eliminar esta versión del historial? Esta acción no se puede deshacer.';

  @override
  String get entryHistoryUndated => 'Versión sin fecha';

  @override
  String get close => 'Cerrar';

  @override
  String get entryAttachments => 'Archivos adjuntos';

  @override
  String get entryEditAttachmentAdd => 'Añadir adjunto';

  @override
  String get entryEditAttachmentRemove => 'Quitar adjunto';

  @override
  String get entryEditAttachmentUnreadable =>
      'No se ha podido leer el archivo seleccionado.';

  @override
  String entryEditAttachmentTooLarge(String size) {
    return 'El archivo supera el tamaño máximo de $size.';
  }

  @override
  String get entryEditAttachmentExistsTitle => 'El archivo adjunto ya existe';

  @override
  String entryEditAttachmentExists(String name) {
    return 'Esta entrada ya tiene un adjunto llamado «$name». ¿Quieres reemplazarlo o conservar ambos?';
  }

  @override
  String get entryEditAttachmentReplace => 'Reemplazar';

  @override
  String get entryEditAttachmentRename => 'Conservar ambos';

  @override
  String get entryAttachmentNoPreview =>
      'No hay vista previa para este tipo de archivo.';

  @override
  String entryAttachmentSave(String name) {
    return 'Guardar $name';
  }

  @override
  String entryAttachmentSaveWarning(String name) {
    return '«$name» se guardará sin el cifrado de la base de datos. Cualquiera con acceso al archivo podrá leerlo. ¿Continuar?';
  }

  @override
  String get entryAttachmentSaveConfirm => 'Guardar';

  @override
  String entryAttachmentSaved(String name) {
    return 'Adjunto guardado: $name';
  }

  @override
  String get entryAttachmentSaveFailed => 'No se ha podido guardar el adjunto.';

  @override
  String get entryUrlOpen => 'Abrir en el navegador';

  @override
  String get entryUrlNotSupported =>
      'Solo se pueden abrir direcciones http y https.';

  @override
  String get entryUrlNoApp => 'Ninguna aplicación puede abrir esta dirección.';

  @override
  String get unlockBiometric => 'Desbloquear con biometría';

  @override
  String get biometricPromptTitle => 'Desbloquear la base de datos';

  @override
  String get biometricPromptCancel => 'Usar contraseña';

  @override
  String get biometricEnableTitle => 'Activar desbloqueo biométrico';

  @override
  String get biometricUpdateTitle => 'Actualizar desbloqueo biométrico';

  @override
  String get errorBiometricUnavailable =>
      'Biometría no disponible. Registra una huella o tu rostro y configura un bloqueo de pantalla en el dispositivo.';

  @override
  String get errorBiometricFailed =>
      'No se ha podido desbloquear con biometría. Usa la contraseña.';

  @override
  String get errorBiometricInvalidated =>
      'El desbloqueo biométrico se ha desactivado porque han cambiado los datos biométricos del dispositivo. Desbloquea con la contraseña y vuelve a activarlo en los ajustes de la base de datos.';

  @override
  String get errorBiometricStale =>
      'La base de datos se ha modificado en otro sitio o ha cambiado su clave. Desbloquéala con la contraseña para actualizar el desbloqueo biométrico.';

  @override
  String get dbSettingsBiometric => 'Desbloqueo biométrico';

  @override
  String get dbSettingsBiometricInfo =>
      'Abre esta base de datos con tu huella o tu rostro. En el dispositivo solo se guarda la clave derivada, protegida mediante biometría.';

  @override
  String get dbSettingsKdfLocked =>
      'Con el desbloqueo biométrico activo, la derivación de clave es fija. Para cambiarla, desactiva el desbloqueo biométrico, bloquea la base de datos y vuelve a abrirla con la contraseña.';

  @override
  String get errorSaveKdfLocked =>
      'No se puede cambiar la derivación de clave en esta sesión. Abre la base de datos con la contraseña.';

  @override
  String get changeKeyDoneBiometricOff =>
      'Clave maestra cambiada. El desbloqueo biométrico se ha desactivado. Vuelve a activarlo en los ajustes de la base de datos.';

  @override
  String get biometricOfferTitle => 'Desbloqueo biométrico';

  @override
  String get biometricOfferBody =>
      '¿Quieres abrir esta base de datos con tu huella o tu rostro? La clave derivada se guardará en este dispositivo con protección biométrica. Elige «Nunca» para que no se te vuelva a preguntar por esta base. Puedes activarlo en Ajustes → Ajustes de la base de datos.';

  @override
  String get biometricOfferEnable => 'Activar';

  @override
  String get biometricOfferNever => 'Nunca';

  @override
  String get biometricOfferEnabled => 'Desbloqueo biométrico activado.';

  @override
  String get externalChangeTitle => 'Archivo modificado en otro sitio';

  @override
  String externalChangeBody(String name) {
    return 'Otra aplicación o dispositivo ha modificado «$name» desde que lo abriste. «Sincronizar» combina ambas versiones. «Sobrescribir» guarda esta versión y descarta los cambios externos.';
  }

  @override
  String get externalChangeSynchronize => 'Sincronizar';

  @override
  String get externalChangeOverwrite => 'Sobrescribir';

  @override
  String get externalChangeCancel => 'Cancelar';

  @override
  String get errorSaveExternalCanceled =>
      'Se ha cancelado el guardado porque el archivo se ha modificado en otro sitio. Los cambios no se han guardado.';

  @override
  String get errorSyncKeyMismatch =>
      'No se puede sincronizar porque el archivo modificado en otro sitio usa otra clave maestra. No se ha escrito nada.';

  @override
  String get errorSyncNeedsPassword =>
      'No se puede sincronizar sin la contraseña. Bloquea la base de datos y vuelve a abrirla con la contraseña maestra. No se ha escrito nada.';

  @override
  String get errorSyncDifferentDatabase =>
      'No se puede sincronizar porque el archivo se ha sustituido por otra base de datos. No se ha escrito nada.';

  @override
  String get syncNow => 'Sincronizar ahora';

  @override
  String get syncInProgress => 'Sincronizando…';

  @override
  String get syncUnchanged =>
      'El archivo no ha cambiado. No hay nada que sincronizar.';

  @override
  String get syncDone =>
      'La base de datos se ha sincronizado con los cambios externos.';

  @override
  String get remoteServerSftp => 'SFTP';

  @override
  String get remoteAddressHintSftp => 'sftp://servidor:22/carpeta/';

  @override
  String get sshUseKey => 'Usar una clave privada SSH';

  @override
  String get sshPrivateKey => 'Clave privada OpenSSH';

  @override
  String get sshChooseKey => 'Elegir archivo de clave privada';

  @override
  String get sshPassphrase => 'Frase de contraseña de la clave privada';

  @override
  String get sshHostTitle => 'Verificar el servidor SSH';

  @override
  String sshHostBody(String server) {
    return 'Primera conexión a $server. Antes de aceptar, compara esta huella con la proporcionada por el administrador del servidor.';
  }

  @override
  String get errorSshHostChanged =>
      'La clave SSH del servidor ha cambiado. Conexión bloqueada. Verifica la identidad del servidor con su administrador.';

  @override
  String get errorSshKey =>
      'Clave privada no válida o frase de contraseña incorrecta.';

  @override
  String get errorSftp =>
      'Ha fallado la operación SFTP. Comprueba los permisos y si el servidor admite cambiar el nombre de los archivos.';

  @override
  String get errorRemoteConflict =>
      'El archivo del servidor ha cambiado durante el guardado. No se ha escrito nada en el servidor. Sincroniza y vuelve a intentarlo.';

  @override
  String get settingsRemoteCache => 'Caché local de bases de datos remotas';

  @override
  String get settingsRemoteCacheHint =>
      'Conserva una copia KDBX cifrada que se excluye de las copias de seguridad. Desactivar esta opción no elimina los cambios pendientes de envío.';

  @override
  String get settingsRemoteCacheClear =>
      'Eliminar copias locales sincronizadas';

  @override
  String get settingsRemoteCacheClearConfirm =>
      'Se conservarán los cambios pendientes de envío. Para volver a crear las copias locales, necesitarás conectarte al servidor.';

  @override
  String get settingsRemoteCacheClearDone =>
      'Se ha completado la limpieza de las copias sincronizadas.';

  @override
  String get settingsRemoteCacheClearIncomplete =>
      'Algunas copias no se han podido verificar o han cambiado durante la limpieza.';

  @override
  String get cacheOffline =>
      'Sin conexión. Se está usando la copia local cifrada.';

  @override
  String get cachePending =>
      'Los cambios se han guardado en este dispositivo y están pendientes de envío al servidor.';

  @override
  String get cacheUnavailable =>
      'La caché local no está disponible. No se garantiza que haya una copia sin conexión.';

  @override
  String get cacheChanged =>
      'Otra sesión ha modificado la copia local. Vuelve a abrir la base de datos antes de sincronizar. No se ha sobrescrito ninguna copia.';

  @override
  String get unlockFromCache =>
      'Abrir la copia local sin conectar con el servidor';

  @override
  String get cacheSyncFailed =>
      'No se ha podido sincronizar. Se conserva la copia local.';

  @override
  String get unlockChooseAgain => 'Volver a elegir el archivo';

  @override
  String get groupCreate => 'Nuevo grupo';

  @override
  String get groupEdit => 'Editar grupo';

  @override
  String get iconImport => 'Importar imagen';

  @override
  String get iconCustom => 'Icono personalizado';

  @override
  String get databasesClose => 'Cerrar base de datos';

  @override
  String get databasesMove => 'Mover a otra base de datos';

  @override
  String get databasesMoveIncomplete =>
      'La copia se ha guardado, pero no se ha podido eliminar el original.';

  @override
  String get databasesCopy => 'Copiar a otra base de datos';

  @override
  String get linkedDatabaseFailure =>
      'No se ha podido abrir una base de datos vinculada. Si está en un servidor, ábrela primero manualmente y guarda las credenciales.';

  @override
  String get linkedDatabaseAdd => 'Añadir base de datos vinculada';

  @override
  String get linkedDatabaseAddHint =>
      'Vincula otra base de datos abierta para que se desbloquee automáticamente junto con esta.';

  @override
  String get linkedDatabasePassword =>
      'Contraseña de la base vinculada (se guarda en esta base)';

  @override
  String get linkedDatabaseDeviceWarning =>
      'Este vínculo contiene reglas específicas del dispositivo. Al permitirlo, quedará habilitado en este dispositivo.';

  @override
  String get linkedDatabaseTitle => '¿Abrir la base de datos vinculada?';

  @override
  String linkedDatabaseBody(String database, String keyFile) {
    return '¿Permitir el acceso a $database? Archivo de clave: $keyFile. Se recordará la decisión para este vínculo.';
  }

  @override
  String get linkedDatabaseAllow => 'Permitir';

  @override
  String get databasesTitle => 'Bases de datos abiertas';

  @override
  String get databasesOpenAnother => 'Abrir otra base de datos';

  @override
  String get searchGoToGroup => 'Ir al grupo';

  @override
  String get groupName => 'Nombre del grupo';

  @override
  String get groupNameRequired => 'Introduce un nombre para el grupo.';

  @override
  String get groupDelete => 'Eliminar grupo';

  @override
  String get groupDeleteToBin =>
      '¿Mover este grupo y todo su contenido a la papelera?';

  @override
  String get groupDeletePermanent =>
      '¿Eliminar definitivamente este grupo y todo su contenido? Esta acción no se puede deshacer.';

  @override
  String get itemMoveTitle => 'Mover';

  @override
  String get itemNoDestination => 'No hay ningún grupo de destino disponible.';

  @override
  String get itemRestore => 'Restaurar';

  @override
  String get itemDuplicate => 'Duplicar';

  @override
  String get itemDuplicateSuffix => 'copia';

  @override
  String get errorItemOperation =>
      'Esta operación no está permitida para el elemento o el grupo de destino.';

  @override
  String get errorFieldReference =>
      'No se ha podido resolver la referencia al campo.';

  @override
  String get searchOptions => 'Opciones de búsqueda';

  @override
  String get searchFieldTitle => 'Título';

  @override
  String get searchFieldUserName => 'Nombre de usuario';

  @override
  String get searchFieldUrl => 'URL';

  @override
  String get searchFieldPassword => 'Contraseña';

  @override
  String get searchFieldNotes => 'Notas';

  @override
  String get searchFieldOther => 'Otros campos';

  @override
  String get searchFieldTags => 'Etiquetas';

  @override
  String get searchFieldGroup => 'Nombre del grupo';

  @override
  String get searchCaseSensitive => 'Distinguir mayúsculas y minúsculas';

  @override
  String get searchExcludeExpired => 'Excluir entradas caducadas';

  @override
  String get searchRegex => 'Expresión regular';

  @override
  String get searchRegexError =>
      'Expresión no válida o tiempo de búsqueda agotado.';

  @override
  String get searchRegexSubmit =>
      'Inicia la búsqueda para evaluar la expresión.';

  @override
  String get autofillSaveTitle => 'Guardar credenciales';

  @override
  String get autofillSaveDescription =>
      'Revisa estos datos antes de crear una entrada.';

  @override
  String get autofillSaveTarget => 'Sitio web o aplicación';

  @override
  String get autofillSaveUser => 'Nombre de usuario';

  @override
  String get autofillSaveDatabase => 'Base de datos';

  @override
  String get autofillSavePassword => 'Contraseña';

  @override
  String get autofillSaveConfirm => 'Crear entrada';

  @override
  String get autofillSaveRetry =>
      'Para volver a intentarlo, cierra esta pantalla e inicia sesión de nuevo.';

  @override
  String get groupAddTitle => 'Añadir';

  @override
  String get templatesInstall => 'Añadir plantillas predeterminadas';

  @override
  String get templatesInstallHint =>
      'Crea un grupo Plantillas con ejemplos para tarjetas, redes Wi-Fi y documentos de identidad.';

  @override
  String get templateShowAllFields => 'Mostrar todos los campos';

  @override
  String get templatesInstallConfirm =>
      '¿Añadir a la base de datos las plantillas predeterminadas que falten?';

  @override
  String get templatesInstallSuccess =>
      'Las plantillas predeterminadas están listas para usar.';

  @override
  String get templateGroup => 'Plantillas';

  @override
  String get templateIdCard => 'Documento de identidad';

  @override
  String get templateWlan => 'Red inalámbrica';

  @override
  String get templateNote => 'Nota segura';

  @override
  String get templateCreditCard => 'Tarjeta de crédito';

  @override
  String get templateMembership => 'Afiliación';

  @override
  String get templateNumber => 'Número';

  @override
  String get templateName => 'Nombre';

  @override
  String get templatePlace => 'Lugar de expedición';

  @override
  String get templateIssueDate => 'Fecha de expedición';

  @override
  String get templateHolder => 'Titular de la tarjeta';

  @override
  String get entryTemplateEmpty => 'Nueva entrada';

  @override
  String get entryMoreTemplates => 'Más plantillas...';

  @override
  String get settingsExpireTan =>
      'Marcar como caducadas las entradas TAN al abrirlas';

  @override
  String get settingsExpireTanHint =>
      'Marca el TAN como usado cuando abras sus detalles.';

  @override
  String get entryEditTotpScan => 'Escanear código QR';

  @override
  String get entryEditTotpScanError =>
      'Cámara no disponible. Comprueba los permisos y vuelve a intentarlo.';

  @override
  String get entryColor => 'Color';

  @override
  String get entryColorNone => 'Ninguno';

  @override
  String entryColorIndicator(String color) {
    return 'Color: $color';
  }

  @override
  String get entryColorRed => 'Rojo';

  @override
  String get entryColorOrange => 'Naranja';

  @override
  String get entryColorYellow => 'Amarillo';

  @override
  String get entryColorGreen => 'Verde';

  @override
  String get entryColorTeal => 'Verde azulado';

  @override
  String get entryColorBlue => 'Azul';

  @override
  String get entryColorPurple => 'Morado';

  @override
  String get entryColorPink => 'Rosa';

  @override
  String get entryColorBrown => 'Marrón';

  @override
  String get entryColorGray => 'Gris';

  @override
  String get settingsLockInBackground => 'Bloquear en segundo plano';

  @override
  String get settingsLockInBackgroundHint =>
      'Bloquea la base de datos al cambiar de aplicación, salvo para las actividades del sistema iniciadas desde la aplicación.';

  @override
  String get generatorSaveAsEntry => 'Guardar como nueva entrada';

  @override
  String get generatorChooseGroup => 'Elegir grupo de destino';

  @override
  String get checkAllGood => 'Todo en orden';

  @override
  String get checkImprove => 'Se puede mejorar';

  @override
  String get checkAttention => 'Requiere atención';

  @override
  String get checkEmpty => 'No hay contraseñas que analizar';

  @override
  String checkSummary(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count contraseñas analizadas',
      many: '$count contraseñas analizadas',
      one: '$count contraseña analizada',
    );
    return '$_temp0. La comprobación se realiza en el dispositivo y solo en memoria.';
  }

  @override
  String get checkDuplicates => 'Duplicadas';

  @override
  String get checkWeak => 'Débiles';

  @override
  String get checkOtherProtected => 'Otros campos protegidos';

  @override
  String checkExclusions(String references) {
    return 'Se excluyen las entradas de la papelera, las plantillas, los campos vacíos, los TOTP y las referencias $references.';
  }

  @override
  String checkSharedCount(int count) {
    return 'Presente en $count entradas';
  }

  @override
  String get checkVeryWeak => 'Muy débil';

  @override
  String get checkWeakLevel => 'Débil';

  @override
  String get checkTooShort => 'Demasiado corta';

  @override
  String get checkDigitsOnly => 'Solo dígitos';

  @override
  String get checkLowVariety => 'Poca variedad o repeticiones';

  @override
  String get checkCommonPattern => 'Patrón o palabra común';

  @override
  String get checkLimitedComplexity => 'Complejidad limitada';

  @override
  String get checkProtectedExplanation =>
      'Los PIN, los CVV y los códigos secundarios suelen tener una longitud o un formato numérico que exige el servicio. Cámbialos solo si se permiten valores más largos o únicos.';

  @override
  String get checkReused => 'Valor reutilizado';

  @override
  String get changeKeyCurrentPassword => 'Contraseña maestra actual';

  @override
  String get changeKeyCurrentRequired => 'Introduce la contraseña actual.';

  @override
  String get changeKeyWrongCurrentPassword =>
      'La contraseña actual es incorrecta.';

  @override
  String get autofillNoFillableFields =>
      'Esta entrada no tiene valores para los campos que solicita la aplicación o el sitio web. Añade un nombre de usuario o una contraseña y vuelve a intentarlo.';

  @override
  String get dialogSaveUnencryptedTitle => 'Guardar sin cifrar';

  @override
  String get dialogRestoreVersionTitle => 'Restaurar versión';

  @override
  String get dialogDeleteVersionTitle => 'Eliminar versión';

  @override
  String get dialogDiscardBody => 'Si sales sin guardar, perderás los cambios.';

  @override
  String get dialogGroupBody => 'Elige el nombre y el icono del grupo.';

  @override
  String get dialogLinkedDatabaseBody =>
      'Elige la base de datos que quieres vincular e introduce su contraseña.';

  @override
  String get dialogRemoteCredentialsBody =>
      'Introduce tus credenciales para conectar con el servidor.';

  @override
  String get dialogProfileBody =>
      'Elige un nombre para guardar estas opciones.';

  @override
  String get dialogFill => 'Rellenar';

  @override
  String get dialogAdd => 'Añadir';

  @override
  String get iconImportTooLarge =>
      'La imagen original supera el límite de 15 MB. Elige un archivo más pequeño.';

  @override
  String get iconImportUnsupported =>
      'No se puede leer este archivo como imagen de mapa de bits. Elige un PNG, JPEG o WebP.';

  @override
  String get iconImportReadError =>
      'No se puede leer el archivo. Es posible que ya no esté disponible o que el proveedor haya denegado el acceso. Vuelve a elegirlo.';

  @override
  String get iconImportOutputError =>
      'No se ha podido crear el icono PNG (96 × 96, máximo 1 MB). Prueba con otra imagen.';

  @override
  String get iconCropTitle => 'Recortar icono';

  @override
  String get iconCropBody =>
      'Mueve la imagen y ajusta el zoom para encuadrar un icono cuadrado.';

  @override
  String get iconCropConfirm => 'Usar recorte';

  @override
  String get iconCropZoomIn => 'Acercar';

  @override
  String get iconCropZoomOut => 'Alejar';

  @override
  String get generatorCombined => 'Combinada';

  @override
  String get generatorSuffix => 'Sufijo aleatorio';

  @override
  String get generatorAdvanced => 'Opciones avanzadas';

  @override
  String get generatorStrengthLow => 'Entropía baja';

  @override
  String get generatorStrengthMedium => 'Entropía media';

  @override
  String get generatorStrengthHigh => 'Entropía alta';

  @override
  String get generatorProfileSimple => '12 caracteres: letras y dígitos';

  @override
  String get generatorProfileSpecial =>
      '12 caracteres con símbolos y paréntesis';

  @override
  String get generatorProfileLong => '64 caracteres de todos los grupos';

  @override
  String get generatorProfileWords => '7 palabras EFF en minúsculas';

  @override
  String get generatorProfileCombined =>
      '5 palabras con inicial mayúscula + 2 caracteres';

  @override
  String get generatorRequiredCharacters => 'Caracteres obligatorios';

  @override
  String get generatorRequiredCharactersHint =>
      'Se incluye cada carácter distinto, aunque se parezca a otro.';

  @override
  String get generatorCustomSeparator => 'Separador personalizado';

  @override
  String get recycleBinEmpty => 'Vaciar papelera';

  @override
  String get recycleBinEmptyDescription =>
      'Todas las entradas y los subgrupos de la papelera se eliminarán definitivamente. Esta acción no se puede deshacer.';

  @override
  String get recycleBinEmptyConfirm => 'Vaciar';

  @override
  String get errorSaveRecovery =>
      'El archivo original puede estar incompleto o dañado. Exporta ahora la copia cifrada verificada antes de cerrar. En Android se conserva una copia privada de recuperación hasta que se verifique un guardado.';
}
