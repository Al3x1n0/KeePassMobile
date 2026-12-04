// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for French (`fr`).
class AppLocalizationsFr extends AppLocalizations {
  AppLocalizationsFr([String locale = 'fr']) : super(locale);

  @override
  String get templatesEmpty =>
      'Aucun modèle. Créez-en un avec + ou ajoutez les modèles par défaut dans les paramètres.';

  @override
  String get generateKeyFile => 'Générer un fichier clé';

  @override
  String get errorCreateKeyFile =>
      'Impossible d’enregistrer et de vérifier le fichier clé.';

  @override
  String get settingsLanguage => 'Langue';

  @override
  String get settingsLanguageSystem => 'Du système';

  @override
  String get appTitle => 'KeePassMobile';

  @override
  String get navigationHome => 'Accueil';

  @override
  String get navigationGenerate => 'Générer';

  @override
  String get navigationCheck => 'Vérifier';

  @override
  String get demoDatabaseSubtitle =>
      'Base de démonstration · Mot de passe : demo1234';

  @override
  String get demoDatabasePassword => 'Mot de passe de démonstration : demo1234';

  @override
  String get demoDatabaseRemoveTitle => 'Supprimer la base de démonstration';

  @override
  String get demoDatabaseRemoveMessage =>
      'Supprimer la base de démonstration ? Elle ne pourra pas être restaurée.';

  @override
  String get demoDatabaseRemoveWithRecents =>
      'Désactiver « Mémoriser les fichiers récents » supprimera aussi la base de démonstration, sans possibilité de restauration. Continuer ?';

  @override
  String get demoDatabaseRemoveConfirm => 'Confirmer';

  @override
  String get fileSelectTitle => 'Ouvrir une base';

  @override
  String get fileSelectOpenMenu => 'Actions de la base de données';

  @override
  String get fileSelectOpenFile => 'Ouvrir un fichier';

  @override
  String get fileSelectNewDatabase => 'Nouvelle base';

  @override
  String get fileSelectRecentFiles => 'Fichiers récents';

  @override
  String get fileSelectNoRecent =>
      'Aucun fichier récent. Ouvrez une base KeePass (.kdbx) pour commencer.';

  @override
  String get fileSelectRemove => 'Retirer des fichiers récents';

  @override
  String get remoteOpenTitle => 'Ouvrir depuis un serveur';

  @override
  String get remoteServerType => 'Type de serveur';

  @override
  String get remoteServerWebDav => 'WebDAV';

  @override
  String get remoteServerNextcloud => 'Nextcloud';

  @override
  String get remoteServerOwnCloud => 'ownCloud';

  @override
  String get remoteAddress => 'Adresse';

  @override
  String get remoteAddressHintWebDav => 'https://serveur/dossier/';

  @override
  String get remoteAddressHintCloud => 'https://serveur';

  @override
  String get remoteUserName => 'Nom d’utilisateur';

  @override
  String get remotePassword => 'Mot de passe';

  @override
  String get remoteRemember => 'Mémoriser les identifiants';

  @override
  String get remoteRememberHint =>
      'Les identifiants sont conservés dans le stockage sécurisé de l’appareil. Sinon, ils vous seront demandés à chaque ouverture du fichier.';

  @override
  String get remoteConnect => 'Se connecter';

  @override
  String get remoteUp => 'Dossier parent';

  @override
  String get remoteEmptyFolder => 'Dossier vide';

  @override
  String get remoteCancel => 'Annuler';

  @override
  String get remoteSignIn => 'Se connecter';

  @override
  String remoteCredentialsTitle(String server) {
    return 'Connexion à $server';
  }

  @override
  String get remoteCredentialsFailed =>
      'Le serveur a refusé le nom d’utilisateur ou le mot de passe.';

  @override
  String get remoteCertificateTitle => 'Certificat non reconnu';

  @override
  String remoteCertificateBody(String server) {
    return 'Le système ne reconnaît pas le certificat de $server. Ne l’acceptez que si cette empreinte SHA-256 correspond à celle de votre serveur :';
  }

  @override
  String get remoteCertificateAccept => 'Accepter';

  @override
  String get errorRemoteAuth =>
      'Le serveur a refusé le nom d’utilisateur ou le mot de passe.';

  @override
  String get errorRemoteUnreachable =>
      'Serveur inaccessible. Vérifiez la connexion et l’adresse.';

  @override
  String get errorRemoteNotFound =>
      'Fichier ou dossier introuvable sur le serveur.';

  @override
  String errorRemoteServer(int status) {
    return 'Le serveur a renvoyé une erreur ($status).';
  }

  @override
  String get errorRemoteInsecure =>
      'Utilisez une adresse https:// pour chiffrer la connexion.';

  @override
  String get errorRemoteCanceled => 'Accès au serveur annulé.';

  @override
  String get errorRemoteAddress => 'Adresse non valide.';

  @override
  String get unlockPassword => 'Mot de passe principal';

  @override
  String get unlockShowPassword => 'Afficher le mot de passe';

  @override
  String get unlockHidePassword => 'Masquer le mot de passe';

  @override
  String get unlockKeyFile => 'Fichier clé';

  @override
  String get unlockNoKeyFile => 'Aucun fichier clé';

  @override
  String get unlockChooseKeyFile => 'Choisir un fichier clé';

  @override
  String get unlockRemoveKeyFile => 'Retirer le fichier clé';

  @override
  String get unlockButton => 'Déverrouiller';

  @override
  String get unlockInProgress => 'Déverrouillage…';

  @override
  String get errorInvalidCredentials =>
      'Mot de passe ou fichier clé incorrect.';

  @override
  String get errorFileCorrupted =>
      'Le fichier est endommagé ou n’est pas une base KeePass.';

  @override
  String get errorUnsupported =>
      'Format de base ou algorithme non pris en charge.';

  @override
  String get errorFileTooLarge => 'Le fichier dépasse la limite de 128 Mio.';

  @override
  String get errorDatabasePayloadTooLarge =>
      'La base dépasse la taille maximale après décompression.';

  @override
  String get errorDatabaseKdfTooCostly =>
      'Les paramètres de dérivation de clé dépassent les limites de mémoire ou de calcul prises en charge.';

  @override
  String get errorKeyFileUnavailable =>
      'Impossible de lire le fichier clé. Sélectionnez-le à nouveau.';

  @override
  String get errorFileUnavailable =>
      'Impossible de lire la base. Rouvrez le fichier.';

  @override
  String get errorGeneric => 'Impossible d’ouvrir la base de données.';

  @override
  String get groupLock => 'Verrouiller la base';

  @override
  String get groupEmpty => 'Ce groupe est vide.';

  @override
  String get entryUntitled => '(sans titre)';

  @override
  String get cancel => 'Annuler';

  @override
  String get saving => 'Enregistrement…';

  @override
  String get searchTitle => 'Recherche';

  @override
  String get searchHint => 'Rechercher des entrées';

  @override
  String get searchClear => 'Effacer la recherche';

  @override
  String get searchNoResults => 'Aucune entrée trouvée.';

  @override
  String get favoritesTitle => 'Favoris';

  @override
  String get recentPasswordsTitle => 'Mots de passe récents';

  @override
  String get settingsRecentPasswordsHint =>
      'Afficher sur l’accueil les entrées dont vous copiez un champ ou un code OTP.';

  @override
  String get settingsRecentPasswordLimit => 'Nombre de mots de passe récents';

  @override
  String get favoritesEmpty => 'Aucune entrée favorite.';

  @override
  String get entryFavoriteAdd => 'Ajouter aux favoris';

  @override
  String get entryFavoriteRemove => 'Retirer des favoris';

  @override
  String get groupAddEntry => 'Ajouter une entrée ou un groupe';

  @override
  String get entryTitle => 'Titre';

  @override
  String get entryUserName => 'Nom d’utilisateur';

  @override
  String get entryPassword => 'Mot de passe';

  @override
  String get entryUrl => 'URL';

  @override
  String get entryOverrideUrl => 'URL de remplacement';

  @override
  String get entryNotes => 'Notes';

  @override
  String entryCopy(String field) {
    return 'Copier $field';
  }

  @override
  String get entryShow => 'Afficher';

  @override
  String get entryHide => 'Masquer';

  @override
  String get entryHiddenValue => 'Valeur masquée';

  @override
  String entryCopied(int seconds) {
    String _temp0 = intl.Intl.pluralLogic(
      seconds,
      locale: localeName,
      other: 'Copié. Le presse-papiers sera effacé dans $seconds secondes.',
      many: 'Copié. Le presse-papiers sera effacé dans $seconds secondes.',
      one: 'Copié. Le presse-papiers sera effacé dans $seconds seconde.',
    );
    return '$_temp0';
  }

  @override
  String get entryEdit => 'Modifier';

  @override
  String get entryDelete => 'Supprimer';

  @override
  String itemsSelected(int count) {
    return 'Sélection : $count';
  }

  @override
  String get itemsSelectAll => 'Tout sélectionner';

  @override
  String get itemsSelectAllShort => 'Tout';

  @override
  String get itemsDeleteRecycle =>
      'Déplacer les éléments sélectionnés et leur contenu dans la corbeille ?';

  @override
  String get itemsDeletePermanent =>
      'Supprimer définitivement les éléments sélectionnés et leur contenu ? Cette action est irréversible.';

  @override
  String get entryDeleteConfirmRecycle =>
      'Supprimer cette entrée ? Elle sera déplacée dans la corbeille.';

  @override
  String get entryDeleteConfirmPermanent =>
      'Supprimer définitivement cette entrée ? Cette action est irréversible.';

  @override
  String get entryEditTitleNew => 'Nouvelle entrée';

  @override
  String get entryEditTitle => 'Modifier l’entrée';

  @override
  String get entryEditSave => 'Enregistrer';

  @override
  String get entryEditAddField => 'Ajouter un champ';

  @override
  String get entryEditFieldName => 'Nom du champ';

  @override
  String get entryEditFieldValue => 'Valeur';

  @override
  String get entryEditFieldProtected => 'Protégé';

  @override
  String get entryEditRemoveField => 'Supprimer le champ';

  @override
  String get entryEditFieldNameRequired => 'Saisissez un nom';

  @override
  String get entryEditFieldNameDuplicate => 'Ce nom est déjà utilisé';

  @override
  String get entryEditFieldNameReserved =>
      'Ce nom est réservé à un champ standard';

  @override
  String get entryEditDiscardTitle => 'Abandonner les modifications ?';

  @override
  String get entryEditDiscard => 'Abandonner';

  @override
  String get entryEditKeepEditing => 'Rester';

  @override
  String get errorSaveUnavailable =>
      'Le fichier n’est plus accessible. Les modifications n’ont pas été enregistrées.';

  @override
  String get errorSaveFailed =>
      'Échec de l’enregistrement. Les modifications n’ont pas été enregistrées.';

  @override
  String get errorSaveBusy => 'Un enregistrement est déjà en cours.';

  @override
  String get errorSaveLocked => 'La base a été verrouillée.';

  @override
  String get entryEditGenerate => 'Générer un mot de passe';

  @override
  String get entryTotp => 'TOTP';

  @override
  String entryTotpRemaining(int seconds) {
    return '$seconds s';
  }

  @override
  String get entryTotpInvalid => 'Paramètres TOTP non valides.';

  @override
  String get generatorTitle => 'Générateur de mots de passe';

  @override
  String get generatorUse => 'Utiliser';

  @override
  String get generatorRegenerate => 'Régénérer';

  @override
  String generatorEntropy(int bits) {
    return 'Entropie : $bits bits';
  }

  @override
  String get generatorInvalid =>
      'Choisissez au moins un type de caractère ou un nombre de mots.';

  @override
  String get generatorNoValue => 'Générer un nouveau mot de passe';

  @override
  String get generatorProfile => 'Profil';

  @override
  String get generatorProfileCustom => 'Personnalisé';

  @override
  String get generatorCharacters => 'Caractères';

  @override
  String get generatorLength => 'Longueur';

  @override
  String get generatorUpperCase => 'Majuscules (A-Z)';

  @override
  String get generatorLowerCase => 'Minuscules (a-z)';

  @override
  String get generatorDigits => 'Chiffres (0-9)';

  @override
  String get generatorMinus => 'Tiret (-)';

  @override
  String get generatorUnderline => 'Tiret bas (_)';

  @override
  String get generatorSpace => 'Espace';

  @override
  String get generatorSpecials => 'Spéciaux';

  @override
  String get generatorSpecialsExtended => 'Spéciaux étendus';

  @override
  String generatorBrackets(String chars) {
    return 'Parenthèses et crochets ($chars)';
  }

  @override
  String generatorExcludeLookAlike(String chars) {
    return 'Exclure les caractères similaires ($chars)';
  }

  @override
  String get generatorAtLeastOne => 'Au moins un caractère de chaque groupe';

  @override
  String get generatorPassphrase => 'Phrase secrète';

  @override
  String get generatorWordCount => 'Nombre de mots';

  @override
  String get generatorSeparator => 'Séparateur';

  @override
  String get generatorCaseLower => 'minuscules';

  @override
  String get generatorCaseUpper => 'MAJUSCULES';

  @override
  String get generatorCasePascal => 'Initiale majuscule';

  @override
  String get settingsTitle => 'Paramètres';

  @override
  String get settingsDatabase => 'Base de données';

  @override
  String get settingsSecurity => 'Sécurité';

  @override
  String get settingsDisplay => 'Apparence';

  @override
  String get settingsFiles => 'Fichiers';

  @override
  String get settingsSourceCode => 'Code source';

  @override
  String get settingsSourceCodeHost => 'GitHub';

  @override
  String get settingsPrivacyPolicy => 'Politique de confidentialité';

  @override
  String get settingsAbout => 'À propos';

  @override
  String get settingsAppVersion => 'Version de l’application';

  @override
  String get settingsClipboardTimeout => 'Effacer le presse-papiers après';

  @override
  String get settingsLockTimeout => 'Verrouiller après une durée d’inactivité';

  @override
  String get settingsLockNever => 'Jamais';

  @override
  String settingsSeconds(int seconds) {
    String _temp0 = intl.Intl.pluralLogic(
      seconds,
      locale: localeName,
      other: '$seconds secondes',
      many: '$seconds secondes',
      one: '$seconds seconde',
    );
    return '$_temp0';
  }

  @override
  String settingsMinutes(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes minutes',
      many: '$minutes minutes',
      one: '$minutes minute',
    );
    return '$_temp0';
  }

  @override
  String get settingsLockOnScreenOff => 'Verrouiller à l’extinction de l’écran';

  @override
  String get settingsLockOnScreenOffHint =>
      'Sur iOS, la base se verrouille avec l’appareil uniquement si un code d’accès est défini.';

  @override
  String get settingsSecureScreen => 'Protection de l’écran';

  @override
  String get screenProtectionWarning =>
      'Impossible d’activer la protection de l’écran. Si vous continuez, des captures ou enregistrements d’écran pourraient révéler le contenu de votre base.';

  @override
  String get screenProtectionContinue => 'Accepter le risque et continuer';

  @override
  String get settingsSecureScreenHint =>
      'Bloque les captures et les enregistrements d’écran et masque l’aperçu dans les applications récentes.';

  @override
  String get settingsOpenNotification => 'Notification de base ouverte';

  @override
  String get settingsOpenNotificationHint =>
      'Lorsqu’une base est ouverte, affiche une notification avec l’action Verrouiller.';

  @override
  String get settingsAutofill => 'Remplissage automatique';

  @override
  String get settingsAutofillOn =>
      'KeePassMobile est le service de remplissage automatique';

  @override
  String get settingsAutofillOff =>
      'Touchez pour choisir KeePassMobile dans les réglages du système';

  @override
  String get autofillChooseDatabase => 'Choisir la base';

  @override
  String get autofillNoRecentFiles =>
      'Aucune base récente. Ouvrez d’abord la base dans KeePassMobile.';

  @override
  String get autofillClose => 'Fermer';

  @override
  String get autofillPickTitle => 'Choisir l’entrée';

  @override
  String autofillFor(String target) {
    return 'Pour $target';
  }

  @override
  String get autofillMatches => 'Entrées pour cette application ou ce site';

  @override
  String autofillSiteInApp(String domain, String app) {
    return '$domain dans $app';
  }

  @override
  String get autofillApproximateTitle => 'Confirmer le destinataire';

  @override
  String autofillApproximateBody(String entry, String target) {
    return '« $entry » correspond uniquement à un domaine apparenté ou au texte recherché. Remplir les identifiants dans $target ?';
  }

  @override
  String autofillAppIdentityWarning(String entry, String app) {
    return '« $entry » est associée à $app. Avant de remplir les identifiants, confirmez que vous reconnaissez cette application installée.';
  }

  @override
  String get autofillFillAndRememberApp => 'Mémoriser';

  @override
  String get autofillSaveAndRememberApp =>
      'Créer l’entrée et mémoriser l’application';

  @override
  String get autofillRememberAppSignature =>
      '« Mémoriser » remplit les champs et conserve le certificat de signature de l’application sur cet appareil pour les prochains remplissages.';

  @override
  String get autofillNoMatches =>
      'Aucune entrée trouvée. Recherchez dans la base ci-dessous.';

  @override
  String get autofillSearchAll => 'Rechercher dans la base';

  @override
  String get autofillSearchHint => 'Rechercher';

  @override
  String autofillDomainWarning(String app, String domain) {
    return 'L’application $app déclare afficher le site $domain. Une autre application pourrait prétendre la même chose pour obtenir les identifiants du site. N’utilisez les entrées du site que si vous faites confiance à l’application.';
  }

  @override
  String get autofillUseDomainOnce => 'Utiliser le site cette fois-ci';

  @override
  String get autofillUseDomainAlways =>
      'Toujours utiliser le site dans cette application';

  @override
  String get autofillRememberTitle => 'Mémoriser l’entrée ?';

  @override
  String autofillRememberBody(String target, String entry, String field) {
    return 'Les identifiants de « $entry » seront utilisés et l’association avec $target sera mémorisée. Le champ $field sera ajouté à l’entrée et la base sera enregistrée.';
  }

  @override
  String get autofillFillOnly => 'Cette fois seulement';

  @override
  String get autofillFillAndRemember => 'Mémoriser';

  @override
  String get openNotificationChannel => 'Base ouverte';

  @override
  String get openNotificationText => 'Base de données ouverte';

  @override
  String get openNotificationLock => 'Verrouiller';

  @override
  String get settingsMaskPassword => 'Masquer les mots de passe';

  @override
  String get settingsMaskTotp => 'Masquer les codes TOTP';

  @override
  String get settingsShowGroupNameInSearch =>
      'Afficher le nom du groupe dans les résultats de recherche';

  @override
  String get settingsShowGroupInEntry =>
      'Afficher le groupe dans le détail de l’entrée';

  @override
  String get settingsListTextSize => 'Taille du texte des listes';

  @override
  String get settingsSizeSmall => 'Petite';

  @override
  String get settingsSizeMedium => 'Moyenne';

  @override
  String get settingsSizeLarge => 'Grande';

  @override
  String get entryGroup => 'Groupe';

  @override
  String get entryCreated => 'Création';

  @override
  String get entryModified => 'Dernière modification';

  @override
  String get settingsShowUserName =>
      'Afficher le nom d’utilisateur dans les listes';

  @override
  String get settingsTheme => 'Thème';

  @override
  String get settingsThemeSystem => 'Du système';

  @override
  String get settingsThemeLight => 'Clair';

  @override
  String get settingsThemeDark => 'Sombre';

  @override
  String get settingsRememberRecentFiles => 'Mémoriser les fichiers récents';

  @override
  String get settingsRememberKeyFile => 'Mémoriser le fichier clé';

  @override
  String get createDatabaseTitle => 'Nouvelle base';

  @override
  String get createDatabaseConfirm => 'Confirmer le mot de passe';

  @override
  String get createDatabaseButton => 'Créer la base';

  @override
  String get createDatabaseInProgress => 'Création…';

  @override
  String get createDatabaseKeyRequired =>
      'Saisissez un mot de passe ou choisissez un fichier clé.';

  @override
  String get createDatabaseMismatch =>
      'Les mots de passe ne correspondent pas.';

  @override
  String get createDatabaseInfo =>
      'La base utilise KDBX 4, AES-256 et Argon2id (64 Mio). Choisissez ensuite où l’enregistrer.';

  @override
  String get errorCreateFailed =>
      'Impossible de créer la base. Aucun fichier n’a été ouvert.';

  @override
  String get groupMore => 'Autres actions';

  @override
  String get groupSort => 'Trier';

  @override
  String get groupSortAscending => 'Nom : A–Z';

  @override
  String get groupSortDescending => 'Nom : Z–A';

  @override
  String get groupSortDatabase => 'Ordre de la base';

  @override
  String get groupSortModification => 'Modification : plus récentes d’abord';

  @override
  String get groupSortCreation => 'Création : plus anciennes d’abord';

  @override
  String get dbSettingsTitle => 'Paramètres de la base';

  @override
  String get dbSettingsTemplatesGroup => 'Groupe des modèles d’entrée';

  @override
  String get dbSettingsTemplatesNone => 'Aucun';

  @override
  String get dbSettingsName => 'Nom de la base';

  @override
  String get dbSettingsRootGroupName => 'Nom du groupe racine';

  @override
  String get dbSettingsDefaultUserName => 'Nom d’utilisateur par défaut';

  @override
  String get dbSettingsRecycleBin => 'Corbeille';

  @override
  String get dbSettingsHistoryMaxItems =>
      'Versions dans l’historique d’une entrée';

  @override
  String get dbSettingsHistoryMaxSize =>
      'Taille maximale de l’historique d’une entrée (Mio)';

  @override
  String get dbSettingsEmptyUnlimited => 'Laisser vide pour ne pas limiter';

  @override
  String dbSettingsEncryption(int version) {
    return 'Chiffrement (KDBX $version)';
  }

  @override
  String get dbSettingsCipher => 'Algorithme de chiffrement';

  @override
  String get dbSettingsKdf => 'Dérivation de clé';

  @override
  String get dbSettingsRounds => 'Tours de transformation';

  @override
  String get dbSettingsMemory => 'Mémoire (Mio)';

  @override
  String get dbSettingsIterations => 'Itérations';

  @override
  String get dbSettingsParallelism => 'Parallélisme (threads)';

  @override
  String get dbSettingsMeasure => 'Mesurer le temps d’ouverture';

  @override
  String dbSettingsMeasured(String seconds) {
    return 'L’ouverture prend environ $seconds s sur cet appareil.';
  }

  @override
  String dbSettingsRange(int min, int max) {
    return 'Saisissez une valeur comprise entre $min et $max.';
  }

  @override
  String get dbSettingsSaved => 'Paramètres de la base enregistrés.';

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
  String get changeKeyTitle => 'Modifier la clé principale';

  @override
  String get changeKeyNewPassword => 'Nouveau mot de passe principal';

  @override
  String get changeKeyButton => 'Modifier la clé';

  @override
  String get changeKeyInProgress => 'Modification de la clé…';

  @override
  String get changeKeyInfo =>
      'Après la modification, seule la nouvelle clé permettra d’ouvrir la base.';

  @override
  String get changeKeyDone => 'Clé principale modifiée.';

  @override
  String get exportTitle => 'Exporter une copie';

  @override
  String exportDone(String name) {
    return 'Copie chiffrée exportée : $name';
  }

  @override
  String get entryEditTotpSetup => 'Configurer le TOTP';

  @override
  String get entryEditTotpUri => 'URI otpauth://';

  @override
  String get entryEditTotpHint =>
      'Collez l’adresse otpauth:// fournie par le service (souvent à côté du QR code). Elle remplacera les paramètres TOTP de l’entrée.';

  @override
  String get entryEditTotpInvalid => 'URI otpauth:// non valide.';

  @override
  String get entryEditTotpApply => 'Appliquer';

  @override
  String get generatorSaveProfile => 'Enregistrer comme profil';

  @override
  String get generatorRemoveProfile => 'Supprimer le profil';

  @override
  String get generatorProfileName => 'Nom du profil';

  @override
  String get generatorProfileReserved =>
      'Ce nom appartient à un profil prédéfini.';

  @override
  String get fileSelectNotPersistent =>
      'Ce fichier reste accessible uniquement tant que l’application est ouverte. Vous devrez le sélectionner à nouveau par la suite.';

  @override
  String get deviceBlockedTitle => 'Appareil non sécurisé';

  @override
  String get deviceBlockedBody =>
      'KeePassMobile ne peut pas être utilisé sur un appareil rooté, débridé ou configuré de manière non sécurisée. L’application reste verrouillée pour protéger vos bases de données.';

  @override
  String get entryIcon => 'Icône';

  @override
  String get entryEditChooseIcon => 'Choisir une icône';

  @override
  String entryEditIconNumber(int number) {
    return 'Icône $number';
  }

  @override
  String get entryExpires => 'Expire';

  @override
  String entryExpiresOn(String date) {
    return 'Expire le $date';
  }

  @override
  String entryExpiredOn(String date) {
    return 'A expiré le $date';
  }

  @override
  String get entryEditExpiryDate => 'Date d’expiration';

  @override
  String get entryTags => 'Étiquettes';

  @override
  String get entryEditTagsHint =>
      'Séparez-les par des virgules ou des points-virgules';

  @override
  String get entryHistory => 'Historique';

  @override
  String entryHistoryVersion(String date) {
    return 'Version du $date';
  }

  @override
  String entryHistoryReadOnly(String version) {
    return '$version, en lecture seule.';
  }

  @override
  String get entryHistoryRestore => 'Restaurer';

  @override
  String get entryHistoryDelete => 'Supprimer la version';

  @override
  String get entryHistoryRestoreConfirm =>
      'Restaurer cette version ? La version actuelle restera dans l’historique.';

  @override
  String get entryHistoryDeleteConfirm =>
      'Supprimer cette version de l’historique ? Cette action est irréversible.';

  @override
  String get entryHistoryUndated => 'Version sans date';

  @override
  String get close => 'Fermer';

  @override
  String get entryAttachments => 'Pièces jointes';

  @override
  String get entryEditAttachmentAdd => 'Ajouter une pièce jointe';

  @override
  String get entryEditAttachmentRemove => 'Retirer la pièce jointe';

  @override
  String get entryEditAttachmentUnreadable =>
      'Impossible de lire le fichier sélectionné.';

  @override
  String entryEditAttachmentTooLarge(String size) {
    return 'Le fichier dépasse la taille maximale de $size.';
  }

  @override
  String get entryEditAttachmentExistsTitle => 'Pièce jointe déjà présente';

  @override
  String entryEditAttachmentExists(String name) {
    return 'Cette entrée possède déjà une pièce jointe nommée « $name ». La remplacer ou conserver les deux ?';
  }

  @override
  String get entryEditAttachmentReplace => 'Remplacer';

  @override
  String get entryEditAttachmentRename => 'Conserver les deux';

  @override
  String get entryAttachmentNoPreview =>
      'Aucun aperçu disponible pour ce type de fichier.';

  @override
  String entryAttachmentSave(String name) {
    return 'Enregistrer $name';
  }

  @override
  String entryAttachmentSaveWarning(String name) {
    return '« $name » sera enregistré sans le chiffrement de la base. Toute personne ayant accès au fichier pourra le lire. Continuer ?';
  }

  @override
  String get entryAttachmentSaveConfirm => 'Enregistrer';

  @override
  String entryAttachmentSaved(String name) {
    return 'Pièce jointe enregistrée : $name';
  }

  @override
  String get entryAttachmentSaveFailed =>
      'Impossible d’enregistrer la pièce jointe.';

  @override
  String get entryUrlOpen => 'Ouvrir dans le navigateur';

  @override
  String get entryUrlNotSupported =>
      'Seules les adresses http et https peuvent être ouvertes.';

  @override
  String get entryUrlNoApp =>
      'Aucune application ne peut ouvrir cette adresse.';

  @override
  String get unlockBiometric => 'Déverrouiller par biométrie';

  @override
  String get biometricPromptTitle => 'Déverrouiller la base';

  @override
  String get biometricPromptCancel => 'Utiliser le mot de passe';

  @override
  String get biometricEnableTitle => 'Activer le déverrouillage biométrique';

  @override
  String get biometricUpdateTitle => 'Actualiser le déverrouillage biométrique';

  @override
  String get errorBiometricUnavailable =>
      'Biométrie indisponible. Enregistrez une empreinte digitale ou votre visage et configurez le verrouillage de l’écran de l’appareil.';

  @override
  String get errorBiometricFailed =>
      'Échec du déverrouillage biométrique. Utilisez le mot de passe.';

  @override
  String get errorBiometricInvalidated =>
      'Les données biométriques de l’appareil ont changé. Le déverrouillage biométrique a été désactivé. Déverrouillez avec le mot de passe, puis réactivez-le dans les paramètres de la base.';

  @override
  String get errorBiometricStale =>
      'La base a été modifiée ailleurs ou sa clé a changé. Déverrouillez-la avec le mot de passe pour actualiser le déverrouillage biométrique.';

  @override
  String get dbSettingsBiometric => 'Déverrouillage biométrique';

  @override
  String get dbSettingsBiometricInfo =>
      'Ouvrez cette base par empreinte digitale ou reconnaissance faciale. Seule la clé dérivée est conservée sur l’appareil, sous protection biométrique.';

  @override
  String get dbSettingsKdfLocked =>
      'La dérivation de clé reste fixe lorsque le déverrouillage biométrique est actif. Pour la modifier, désactivez ce déverrouillage, verrouillez la base et rouvrez-la avec le mot de passe.';

  @override
  String get errorSaveKdfLocked =>
      'Impossible de modifier la dérivation de clé pendant cette session. Ouvrez la base avec le mot de passe.';

  @override
  String get changeKeyDoneBiometricOff =>
      'Clé principale modifiée. Le déverrouillage biométrique a été désactivé. Réactivez-le dans les paramètres de la base.';

  @override
  String get biometricOfferTitle => 'Déverrouillage biométrique';

  @override
  String get biometricOfferBody =>
      'Ouvrir cette base par empreinte digitale ou reconnaissance faciale ? La clé dérivée restera sur cet appareil, sous protection biométrique. Choisissez « Jamais » pour ne plus recevoir cette proposition pour cette base. Vous pourrez activer l’option dans Paramètres → Paramètres de la base.';

  @override
  String get biometricOfferEnable => 'Activer';

  @override
  String get biometricOfferNever => 'Jamais';

  @override
  String get biometricOfferEnabled => 'Déverrouillage biométrique activé.';

  @override
  String get externalChangeTitle => 'Fichier modifié ailleurs';

  @override
  String externalChangeBody(String name) {
    return 'Une application ou un autre appareil a modifié « $name » depuis son ouverture. « Synchroniser » fusionne les deux versions. « Écraser » remplace le fichier par cette version et supprime les modifications externes.';
  }

  @override
  String get externalChangeSynchronize => 'Synchroniser';

  @override
  String get externalChangeOverwrite => 'Écraser';

  @override
  String get externalChangeCancel => 'Annuler';

  @override
  String get errorSaveExternalCanceled =>
      'Enregistrement annulé : le fichier a été modifié ailleurs. Vos modifications n’ont pas été enregistrées.';

  @override
  String get errorSyncKeyMismatch =>
      'Synchronisation impossible : le fichier modifié ailleurs utilise une autre clé principale. Aucune donnée n’a été écrite.';

  @override
  String get errorSyncNeedsPassword =>
      'Synchronisation impossible sans le mot de passe. Verrouillez la base et rouvrez-la avec le mot de passe principal. Aucune donnée n’a été écrite.';

  @override
  String get errorSyncDifferentDatabase =>
      'Synchronisation impossible : le fichier a été remplacé par une autre base. Aucune donnée n’a été écrite.';

  @override
  String get syncNow => 'Synchroniser maintenant';

  @override
  String get syncInProgress => 'Synchronisation…';

  @override
  String get syncUnchanged =>
      'Le fichier n’a pas changé. Aucune synchronisation nécessaire.';

  @override
  String get syncDone =>
      'La base a été synchronisée avec les modifications externes.';

  @override
  String get remoteServerSftp => 'SFTP';

  @override
  String get remoteAddressHintSftp => 'sftp://serveur:22/dossier/';

  @override
  String get sshUseKey => 'Utiliser une clé privée SSH';

  @override
  String get sshPrivateKey => 'Clé privée OpenSSH';

  @override
  String get sshChooseKey => 'Choisir le fichier de clé privée';

  @override
  String get sshPassphrase => 'Phrase secrète de la clé privée';

  @override
  String get sshHostTitle => 'Vérifier le serveur SSH';

  @override
  String sshHostBody(String server) {
    return 'Première connexion à $server. Avant d’accepter, comparez cette empreinte à celle fournie par l’administrateur du serveur.';
  }

  @override
  String get errorSshHostChanged =>
      'La clé SSH du serveur a changé. Connexion bloquée. Vérifiez l’identité du serveur auprès de son administrateur.';

  @override
  String get errorSshKey =>
      'Clé privée non valide ou phrase secrète incorrecte.';

  @override
  String get errorSftp =>
      'Échec de l’opération SFTP. Vérifiez les autorisations et la prise en charge du renommage de fichiers par le serveur.';

  @override
  String get errorRemoteConflict =>
      'Le fichier distant a changé pendant l’enregistrement. Aucune donnée n’a été écrite sur le serveur. Synchronisez et réessayez.';

  @override
  String get settingsRemoteCache => 'Cache local des bases distantes';

  @override
  String get settingsRemoteCacheHint =>
      'Conserve une copie KDBX chiffrée exclue des sauvegardes. La désactivation ne supprime pas les modifications en attente d’envoi.';

  @override
  String get settingsRemoteCacheClear =>
      'Supprimer les copies locales synchronisées';

  @override
  String get settingsRemoteCacheClearConfirm =>
      'Les modifications en attente d’envoi seront conservées. Une connexion au serveur sera nécessaire pour recréer les copies locales.';

  @override
  String get settingsRemoteCacheClearDone =>
      'Nettoyage des copies synchronisées terminé.';

  @override
  String get settingsRemoteCacheClearIncomplete =>
      'Certaines copies n’ont pas pu être vérifiées ou ont changé pendant le nettoyage.';

  @override
  String get cacheOffline =>
      'Hors connexion. Utilisation de la copie locale chiffrée.';

  @override
  String get cachePending =>
      'Les modifications sont enregistrées sur cet appareil et attendent d’être envoyées au serveur.';

  @override
  String get cacheUnavailable =>
      'Cache local indisponible. La présence d’une copie hors connexion n’est pas garantie.';

  @override
  String get cacheChanged =>
      'La copie locale a changé dans une autre session. Rouvrez la base avant de synchroniser. Aucune copie n’a été écrasée.';

  @override
  String get unlockFromCache =>
      'Ouvrir la copie locale sans contacter le serveur';

  @override
  String get cacheSyncFailed =>
      'Échec de la synchronisation. La copie locale est conservée.';

  @override
  String get unlockChooseAgain => 'Choisir à nouveau le fichier';

  @override
  String get groupCreate => 'Nouveau groupe';

  @override
  String get groupEdit => 'Modifier le groupe';

  @override
  String get iconImport => 'Importer une image';

  @override
  String get iconCustom => 'Icône personnalisée';

  @override
  String get databasesClose => 'Fermer la base';

  @override
  String get databasesMove => 'Déplacer vers une autre base';

  @override
  String get databasesMoveIncomplete =>
      'Copie enregistrée, mais l’original n’a pas pu être supprimé.';

  @override
  String get databasesCopy => 'Copier vers une autre base';

  @override
  String get linkedDatabaseFailure =>
      'Impossible d’ouvrir une base liée. Si elle est sur un serveur, ouvrez-la d’abord manuellement et enregistrez les identifiants.';

  @override
  String get linkedDatabaseAdd => 'Ajouter une base liée';

  @override
  String get linkedDatabaseAddHint =>
      'Associe une autre base ouverte pour la déverrouiller automatiquement avec celle-ci.';

  @override
  String get linkedDatabasePassword =>
      'Mot de passe de la base liée (conservé dans cette base)';

  @override
  String get linkedDatabaseDeviceWarning =>
      'Ce lien contient des règles propres à l’appareil. L’autoriser l’activera sur cet appareil.';

  @override
  String get linkedDatabaseTitle => 'Ouvrir la base liée ?';

  @override
  String linkedDatabaseBody(String database, String keyFile) {
    return 'Autoriser l’accès à $database ? Fichier clé : $keyFile. L’autorisation sera mémorisée pour ce lien.';
  }

  @override
  String get linkedDatabaseAllow => 'Autoriser';

  @override
  String get databasesTitle => 'Bases ouvertes';

  @override
  String get databasesOpenAnother => 'Ouvrir une autre base';

  @override
  String get searchGoToGroup => 'Aller au groupe';

  @override
  String get groupName => 'Nom du groupe';

  @override
  String get groupNameRequired => 'Saisissez un nom de groupe.';

  @override
  String get groupDelete => 'Supprimer le groupe';

  @override
  String get groupDeleteToBin =>
      'Déplacer ce groupe et tout son contenu dans la corbeille ?';

  @override
  String get groupDeletePermanent =>
      'Supprimer définitivement ce groupe et tout son contenu ? Cette action est irréversible.';

  @override
  String get itemMoveTitle => 'Déplacer';

  @override
  String get itemNoDestination => 'Aucun groupe de destination disponible.';

  @override
  String get itemRestore => 'Restaurer';

  @override
  String get itemDuplicate => 'Dupliquer';

  @override
  String get itemDuplicateSuffix => 'copie';

  @override
  String get errorItemOperation =>
      'Cette opération n’est pas autorisée pour cet élément ou ce groupe de destination.';

  @override
  String get errorFieldReference =>
      'Impossible de résoudre la référence au champ.';

  @override
  String get searchOptions => 'Options de recherche';

  @override
  String get searchFieldTitle => 'Titre';

  @override
  String get searchFieldUserName => 'Nom d’utilisateur';

  @override
  String get searchFieldUrl => 'URL';

  @override
  String get searchFieldPassword => 'Mot de passe';

  @override
  String get searchFieldNotes => 'Notes';

  @override
  String get searchFieldOther => 'Autres champs';

  @override
  String get searchFieldTags => 'Étiquettes';

  @override
  String get searchFieldGroup => 'Nom du groupe';

  @override
  String get searchCaseSensitive => 'Respecter la casse';

  @override
  String get searchExcludeExpired => 'Exclure les entrées expirées';

  @override
  String get searchRegex => 'Expression régulière';

  @override
  String get searchRegexError =>
      'Expression non valide ou délai de recherche dépassé.';

  @override
  String get searchRegexSubmit =>
      'Lancez la recherche pour exécuter l’expression.';

  @override
  String get autofillSaveTitle => 'Enregistrer les identifiants';

  @override
  String get autofillSaveDescription =>
      'Vérifiez ces informations avant de créer une entrée.';

  @override
  String get autofillSaveTarget => 'Site web ou application';

  @override
  String get autofillSaveUser => 'Nom d’utilisateur';

  @override
  String get autofillSaveDatabase => 'Base de données';

  @override
  String get autofillSavePassword => 'Mot de passe';

  @override
  String get autofillSaveConfirm => 'Créer l’entrée';

  @override
  String get autofillSaveRetry =>
      'Pour réessayer, fermez cet écran et envoyez à nouveau le formulaire de connexion.';

  @override
  String get groupAddTitle => 'Ajouter';

  @override
  String get templatesInstall => 'Ajouter les modèles par défaut';

  @override
  String get templatesInstallHint =>
      'Crée un groupe Modèles avec des exemples de cartes, de réseaux Wi-Fi et de pièces d’identité.';

  @override
  String get templateShowAllFields => 'Afficher tous les champs';

  @override
  String get templatesInstallConfirm =>
      'Ajouter à la base les modèles par défaut manquants ?';

  @override
  String get templatesInstallSuccess =>
      'Les modèles par défaut sont prêts à l’emploi.';

  @override
  String get templateGroup => 'Modèles';

  @override
  String get templateIdCard => 'Pièce d’identité';

  @override
  String get templateWlan => 'Réseau Wi-Fi';

  @override
  String get templateNote => 'Note sécurisée';

  @override
  String get templateCreditCard => 'Carte de crédit';

  @override
  String get templateMembership => 'Adhésion';

  @override
  String get templateNumber => 'Numéro';

  @override
  String get templateName => 'Nom';

  @override
  String get templatePlace => 'Lieu de délivrance';

  @override
  String get templateIssueDate => 'Date de délivrance';

  @override
  String get templateHolder => 'Titulaire de la carte';

  @override
  String get entryTemplateEmpty => 'Nouvelle entrée';

  @override
  String get entryMoreTemplates => 'Plus de modèles...';

  @override
  String get settingsExpireTan =>
      'Marquer les entrées TAN comme expirées à l’ouverture';

  @override
  String get settingsExpireTanHint =>
      'Marque un TAN comme utilisé lorsque vous ouvrez sa fiche.';

  @override
  String get entryEditTotpScan => 'Scanner un QR code';

  @override
  String get entryEditTotpScanError =>
      'Caméra indisponible. Vérifiez les autorisations et réessayez.';

  @override
  String get entryColor => 'Couleur';

  @override
  String get entryColorNone => 'Aucune';

  @override
  String entryColorIndicator(String color) {
    return 'Couleur : $color';
  }

  @override
  String get entryColorRed => 'Rouge';

  @override
  String get entryColorOrange => 'Orange';

  @override
  String get entryColorYellow => 'Jaune';

  @override
  String get entryColorGreen => 'Vert';

  @override
  String get entryColorTeal => 'Bleu sarcelle';

  @override
  String get entryColorBlue => 'Bleu';

  @override
  String get entryColorPurple => 'Violet';

  @override
  String get entryColorPink => 'Rose';

  @override
  String get entryColorBrown => 'Marron';

  @override
  String get entryColorGray => 'Gris';

  @override
  String get settingsLockInBackground => 'Verrouiller en arrière-plan';

  @override
  String get settingsLockInBackgroundHint =>
      'Verrouille la base lorsque vous passez à une autre application, sauf pour les activités système lancées par l’application.';

  @override
  String get generatorSaveAsEntry => 'Enregistrer comme nouvelle entrée';

  @override
  String get generatorChooseGroup => 'Choisir le groupe de destination';

  @override
  String get checkAllGood => 'Tout va bien';

  @override
  String get checkImprove => 'Des améliorations sont possibles';

  @override
  String get checkAttention => 'Votre attention est requise';

  @override
  String get checkEmpty => 'Aucun mot de passe à analyser';

  @override
  String checkSummary(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count mots de passe analysés',
      many: '$count mots de passe analysés',
      one: '$count mot de passe analysé',
    );
    return '$_temp0. Vérification sur l’appareil, uniquement en mémoire.';
  }

  @override
  String get checkDuplicates => 'Doublons';

  @override
  String get checkWeak => 'Faibles';

  @override
  String get checkOtherProtected => 'Autres champs protégés';

  @override
  String checkExclusions(String references) {
    return 'Sont exclus les entrées de la corbeille, les modèles, les champs vides, les TOTP et les références $references.';
  }

  @override
  String checkSharedCount(int count) {
    return 'Nombre d’entrées partageant cette valeur : $count';
  }

  @override
  String get checkVeryWeak => 'Très faible';

  @override
  String get checkWeakLevel => 'Faible';

  @override
  String get checkTooShort => 'Trop court';

  @override
  String get checkDigitsOnly => 'Chiffres uniquement';

  @override
  String get checkLowVariety => 'Peu de variété ou répétitions';

  @override
  String get checkCommonPattern => 'Motif ou mot courant';

  @override
  String get checkLimitedComplexity => 'Complexité limitée';

  @override
  String get checkProtectedExplanation =>
      'Les services imposent souvent la longueur ou le format numérique des codes PIN, CVV et autres codes secondaires. Modifiez-les uniquement si des valeurs plus longues ou uniques sont autorisées.';

  @override
  String get checkReused => 'Valeur réutilisée';

  @override
  String get changeKeyCurrentPassword => 'Mot de passe principal actuel';

  @override
  String get changeKeyCurrentRequired => 'Saisissez le mot de passe actuel.';

  @override
  String get changeKeyWrongCurrentPassword =>
      'Le mot de passe actuel est incorrect.';

  @override
  String get autofillNoFillableFields =>
      'Cette entrée ne contient aucune valeur pour les champs demandés par l’application ou le site. Ajoutez un nom d’utilisateur ou un mot de passe, puis réessayez.';

  @override
  String get dialogSaveUnencryptedTitle => 'Enregistrer sans chiffrement';

  @override
  String get dialogRestoreVersionTitle => 'Restaurer la version';

  @override
  String get dialogDeleteVersionTitle => 'Supprimer la version';

  @override
  String get dialogDiscardBody =>
      'Si vous quittez sans enregistrer, vos modifications seront perdues.';

  @override
  String get dialogGroupBody => 'Choisissez le nom et l’icône du groupe.';

  @override
  String get dialogLinkedDatabaseBody =>
      'Choisissez la base à lier et saisissez son mot de passe.';

  @override
  String get dialogRemoteCredentialsBody =>
      'Saisissez vos identifiants pour vous connecter au serveur.';

  @override
  String get dialogProfileBody =>
      'Choisissez un nom pour enregistrer ces options.';

  @override
  String get dialogFill => 'Remplir';

  @override
  String get dialogAdd => 'Ajouter';

  @override
  String get iconImportTooLarge =>
      'L’image source dépasse la limite de 15 Mo. Choisissez un fichier plus petit.';

  @override
  String get iconImportUnsupported =>
      'Ce fichier ne peut pas être lu comme une image matricielle. Choisissez un fichier PNG, JPEG ou WebP.';

  @override
  String get iconImportReadError =>
      'Impossible de lire le fichier. Il est peut-être indisponible ou son fournisseur en a refusé l’accès. Sélectionnez-le à nouveau.';

  @override
  String get iconImportOutputError =>
      'Impossible de créer l’icône PNG (96 × 96, 1 Mo maximum). Essayez une autre image.';

  @override
  String get iconCropTitle => 'Recadrer l’icône';

  @override
  String get iconCropBody =>
      'Déplacez l’image et ajustez le zoom pour cadrer une icône carrée.';

  @override
  String get iconCropConfirm => 'Utiliser ce cadrage';

  @override
  String get iconCropZoomIn => 'Agrandir';

  @override
  String get iconCropZoomOut => 'Réduire';

  @override
  String get generatorCombined => 'Combiné';

  @override
  String get generatorSuffix => 'Suffixe aléatoire';

  @override
  String get generatorAdvanced => 'Options avancées';

  @override
  String get generatorStrengthLow => 'Entropie faible';

  @override
  String get generatorStrengthMedium => 'Entropie moyenne';

  @override
  String get generatorStrengthHigh => 'Entropie élevée';

  @override
  String get generatorProfileSimple => '12 caractères : lettres et chiffres';

  @override
  String get generatorProfileSpecial =>
      '12 caractères avec symboles et parenthèses';

  @override
  String get generatorProfileLong => '64 caractères de tous les groupes';

  @override
  String get generatorProfileWords => '7 mots EFF en minuscules';

  @override
  String get generatorProfileCombined =>
      '5 mots avec initiales majuscules + 2 caractères';

  @override
  String get generatorRequiredCharacters => 'Caractères obligatoires';

  @override
  String get generatorRequiredCharactersHint =>
      'Chaque caractère distinct est inclus, même s’il ressemble à un autre.';

  @override
  String get generatorCustomSeparator => 'Séparateur personnalisé';

  @override
  String get recycleBinEmpty => 'Vider la corbeille';

  @override
  String get recycleBinEmptyDescription =>
      'Toutes les entrées et tous les sous-groupes de la corbeille seront définitivement supprimés. Cette action est irréversible.';

  @override
  String get recycleBinEmptyConfirm => 'Vider';

  @override
  String get errorSaveRecovery =>
      'Le fichier original peut être incomplet ou endommagé. Exportez la copie chiffrée vérifiée avant de fermer. Sur Android, une copie privée de récupération est conservée jusqu’à la vérification d’un enregistrement.';
}
