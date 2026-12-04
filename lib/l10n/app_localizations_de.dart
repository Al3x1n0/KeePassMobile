// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for German (`de`).
class AppLocalizationsDe extends AppLocalizations {
  AppLocalizationsDe([String locale = 'de']) : super(locale);

  @override
  String get templatesEmpty =>
      'Keine Vorlagen vorhanden. Mit + kannst du eine erstellen oder in den Einstellungen die Standardvorlagen hinzufügen.';

  @override
  String get generateKeyFile => 'Schlüsseldatei erzeugen';

  @override
  String get errorCreateKeyFile =>
      'Die Schlüsseldatei konnte nicht gespeichert und überprüft werden.';

  @override
  String get settingsLanguage => 'Sprache';

  @override
  String get settingsLanguageSystem => 'System';

  @override
  String get appTitle => 'KeePassMobile';

  @override
  String get navigationHome => 'Start';

  @override
  String get navigationGenerate => 'Erstellen';

  @override
  String get navigationCheck => 'Prüfen';

  @override
  String get demoDatabaseSubtitle => 'Beispieldatenbank · Passwort: demo1234';

  @override
  String get demoDatabasePassword => 'Beispielpasswort: demo1234';

  @override
  String get demoDatabaseRemoveTitle => 'Beispieldatenbank entfernen';

  @override
  String get demoDatabaseRemoveMessage =>
      'Beispieldatenbank entfernen? Sie lässt sich danach nicht wiederherstellen.';

  @override
  String get demoDatabaseRemoveWithRecents =>
      'Wenn du „Zuletzt verwendete Dateien merken“ ausschaltest, wird auch die Beispieldatenbank unwiderruflich entfernt. Fortfahren?';

  @override
  String get demoDatabaseRemoveConfirm => 'Bestätigen';

  @override
  String get fileSelectTitle => 'Datenbank öffnen';

  @override
  String get fileSelectOpenMenu => 'Datenbankaktionen';

  @override
  String get fileSelectOpenFile => 'Datei öffnen';

  @override
  String get fileSelectNewDatabase => 'Neue DB';

  @override
  String get fileSelectRecentFiles => 'Zuletzt verwendete Dateien';

  @override
  String get fileSelectNoRecent =>
      'Keine zuletzt verwendeten Dateien. Öffne zunächst eine KeePass-Datenbank (.kdbx).';

  @override
  String get fileSelectRemove => 'Aus zuletzt verwendeten Dateien entfernen';

  @override
  String get remoteOpenTitle => 'Vom Server öffnen';

  @override
  String get remoteServerType => 'Servertyp';

  @override
  String get remoteServerWebDav => 'WebDAV';

  @override
  String get remoteServerNextcloud => 'Nextcloud';

  @override
  String get remoteServerOwnCloud => 'ownCloud';

  @override
  String get remoteAddress => 'Adresse';

  @override
  String get remoteAddressHintWebDav => 'https://server/ordner/';

  @override
  String get remoteAddressHintCloud => 'https://server';

  @override
  String get remoteUserName => 'Benutzername';

  @override
  String get remotePassword => 'Passwort';

  @override
  String get remoteRemember => 'Zugangsdaten merken';

  @override
  String get remoteRememberHint =>
      'Die Zugangsdaten werden im sicheren Speicher des Geräts gespeichert. Sonst werden sie bei jedem Öffnen der Datei abgefragt.';

  @override
  String get remoteConnect => 'Verbinden';

  @override
  String get remoteUp => 'Übergeordneter Ordner';

  @override
  String get remoteEmptyFolder => 'Leerer Ordner';

  @override
  String get remoteCancel => 'Abbrechen';

  @override
  String get remoteSignIn => 'Anmelden';

  @override
  String remoteCredentialsTitle(String server) {
    return 'Bei $server anmelden';
  }

  @override
  String get remoteCredentialsFailed =>
      'Der Server hat den Benutzernamen oder das Passwort abgelehnt.';

  @override
  String get remoteCertificateTitle => 'Unbekanntes Zertifikat';

  @override
  String remoteCertificateBody(String server) {
    return 'Das System erkennt das Zertifikat von $server nicht. Akzeptiere es nur, wenn dieser SHA-256-Fingerabdruck mit dem deines Servers übereinstimmt:';
  }

  @override
  String get remoteCertificateAccept => 'Akzeptieren';

  @override
  String get errorRemoteAuth =>
      'Der Server hat den Benutzernamen oder das Passwort abgelehnt.';

  @override
  String get errorRemoteUnreachable =>
      'Server nicht erreichbar. Prüfe die Verbindung und die Adresse.';

  @override
  String get errorRemoteNotFound =>
      'Datei oder Ordner auf dem Server nicht gefunden.';

  @override
  String errorRemoteServer(int status) {
    return 'Der Server hat einen Fehler gemeldet ($status).';
  }

  @override
  String get errorRemoteInsecure =>
      'Verwende eine https://-Adresse, damit die Verbindung verschlüsselt ist.';

  @override
  String get errorRemoteCanceled => 'Serverzugriff abgebrochen.';

  @override
  String get errorRemoteAddress => 'Ungültige Adresse.';

  @override
  String get unlockPassword => 'Master-Passwort';

  @override
  String get unlockShowPassword => 'Passwort anzeigen';

  @override
  String get unlockHidePassword => 'Passwort ausblenden';

  @override
  String get unlockKeyFile => 'Schlüsseldatei';

  @override
  String get unlockNoKeyFile => 'Keine Schlüsseldatei';

  @override
  String get unlockChooseKeyFile => 'Schlüsseldatei auswählen';

  @override
  String get unlockRemoveKeyFile => 'Schlüsseldatei entfernen';

  @override
  String get unlockButton => 'Entsperren';

  @override
  String get unlockInProgress => 'Wird entsperrt…';

  @override
  String get errorInvalidCredentials => 'Passwort oder Schlüsseldatei falsch.';

  @override
  String get errorFileCorrupted =>
      'Die Datei ist beschädigt oder keine KeePass-Datenbank.';

  @override
  String get errorUnsupported =>
      'Datenbankformat oder Algorithmus wird nicht unterstützt.';

  @override
  String get errorFileTooLarge =>
      'Die Datei überschreitet die Größenbeschränkung von 128 MiB.';

  @override
  String get errorDatabasePayloadTooLarge =>
      'Die entpackte Datenbank überschreitet die zulässige Größe.';

  @override
  String get errorDatabaseKdfTooCostly =>
      'Die Einstellungen zur Schlüsselableitung überschreiten die unterstützten Speicher- oder Rechengrenzen.';

  @override
  String get errorKeyFileUnavailable =>
      'Die Schlüsseldatei konnte nicht gelesen werden. Wähle sie erneut aus.';

  @override
  String get errorFileUnavailable =>
      'Die Datenbank konnte nicht gelesen werden. Öffne die Datei erneut.';

  @override
  String get errorGeneric => 'Die Datenbank konnte nicht geöffnet werden.';

  @override
  String get groupLock => 'Datenbank sperren';

  @override
  String get groupEmpty => 'Diese Gruppe ist leer.';

  @override
  String get entryUntitled => '(ohne Titel)';

  @override
  String get cancel => 'Abbrechen';

  @override
  String get saving => 'Wird gespeichert…';

  @override
  String get searchTitle => 'Suche';

  @override
  String get searchHint => 'Einträge suchen';

  @override
  String get searchClear => 'Suche löschen';

  @override
  String get searchNoResults => 'Keine Einträge gefunden.';

  @override
  String get favoritesTitle => 'Favoriten';

  @override
  String get recentPasswordsTitle => 'Zuletzt verwendete Passwörter';

  @override
  String get settingsRecentPasswordsHint =>
      'Einträge auf der Startseite anzeigen, wenn du ein Feld oder einen OTP-Code daraus kopierst.';

  @override
  String get settingsRecentPasswordLimit =>
      'Anzahl zuletzt verwendeter Passwörter';

  @override
  String get favoritesEmpty => 'Keine Einträge in den Favoriten.';

  @override
  String get entryFavoriteAdd => 'Zu Favoriten hinzufügen';

  @override
  String get entryFavoriteRemove => 'Aus Favoriten entfernen';

  @override
  String get groupAddEntry => 'Eintrag oder Gruppe hinzufügen';

  @override
  String get entryTitle => 'Titel';

  @override
  String get entryUserName => 'Benutzername';

  @override
  String get entryPassword => 'Passwort';

  @override
  String get entryUrl => 'URL';

  @override
  String get entryOverrideUrl => 'Alternative URL';

  @override
  String get entryNotes => 'Notizen';

  @override
  String entryCopy(String field) {
    return '$field kopieren';
  }

  @override
  String get entryShow => 'Anzeigen';

  @override
  String get entryHide => 'Ausblenden';

  @override
  String get entryHiddenValue => 'Ausgeblendeter Wert';

  @override
  String entryCopied(int seconds) {
    String _temp0 = intl.Intl.pluralLogic(
      seconds,
      locale: localeName,
      other: 'Kopiert. Die Zwischenablage wird in $seconds Sekunden geleert.',
      one: 'Kopiert. Die Zwischenablage wird in $seconds Sekunde geleert.',
    );
    return '$_temp0';
  }

  @override
  String get entryEdit => 'Bearbeiten';

  @override
  String get entryDelete => 'Löschen';

  @override
  String itemsSelected(int count) {
    return 'Ausgewählt: $count';
  }

  @override
  String get itemsSelectAll => 'Alle auswählen';

  @override
  String get itemsSelectAllShort => 'Alle';

  @override
  String get itemsDeleteRecycle =>
      'Ausgewählte Elemente samt Inhalt in den Papierkorb verschieben?';

  @override
  String get itemsDeletePermanent =>
      'Ausgewählte Elemente samt Inhalt endgültig löschen? Dies lässt sich nicht rückgängig machen.';

  @override
  String get entryDeleteConfirmRecycle =>
      'Diesen Eintrag löschen? Er wird in den Papierkorb verschoben.';

  @override
  String get entryDeleteConfirmPermanent =>
      'Diesen Eintrag endgültig löschen? Dies lässt sich nicht rückgängig machen.';

  @override
  String get entryEditTitleNew => 'Neuer Eintrag';

  @override
  String get entryEditTitle => 'Eintrag bearbeiten';

  @override
  String get entryEditSave => 'Speichern';

  @override
  String get entryEditAddField => 'Feld hinzufügen';

  @override
  String get entryEditFieldName => 'Feldname';

  @override
  String get entryEditFieldValue => 'Wert';

  @override
  String get entryEditFieldProtected => 'Geschützt';

  @override
  String get entryEditRemoveField => 'Feld entfernen';

  @override
  String get entryEditFieldNameRequired => 'Namen eingeben';

  @override
  String get entryEditFieldNameDuplicate => 'Dieser Name ist bereits vergeben';

  @override
  String get entryEditFieldNameReserved =>
      'Dieser Name ist für ein Standardfeld reserviert';

  @override
  String get entryEditDiscardTitle => 'Änderungen verwerfen?';

  @override
  String get entryEditDiscard => 'Verwerfen';

  @override
  String get entryEditKeepEditing => 'Weiter bearbeiten';

  @override
  String get errorSaveUnavailable =>
      'Die Datei ist nicht mehr erreichbar. Deine Änderungen wurden nicht gespeichert.';

  @override
  String get errorSaveFailed =>
      'Speichern fehlgeschlagen. Deine Änderungen wurden nicht gespeichert.';

  @override
  String get errorSaveBusy => 'Es wird bereits gespeichert.';

  @override
  String get errorSaveLocked => 'Die Datenbank wurde gesperrt.';

  @override
  String get entryEditGenerate => 'Passwort erzeugen';

  @override
  String get entryTotp => 'TOTP';

  @override
  String entryTotpRemaining(int seconds) {
    return '$seconds s';
  }

  @override
  String get entryTotpInvalid => 'Ungültige TOTP-Einstellungen.';

  @override
  String get generatorTitle => 'Passwortgenerator';

  @override
  String get generatorUse => 'Verwenden';

  @override
  String get generatorRegenerate => 'Neu erzeugen';

  @override
  String generatorEntropy(int bits) {
    return 'Entropie: $bits Bit';
  }

  @override
  String get generatorInvalid =>
      'Wähle mindestens eine Zeichenart oder eine Wortanzahl.';

  @override
  String get generatorNoValue => 'Neues Passwort erzeugen';

  @override
  String get generatorProfile => 'Profil';

  @override
  String get generatorProfileCustom => 'Benutzerdefiniert';

  @override
  String get generatorCharacters => 'Zeichen';

  @override
  String get generatorLength => 'Länge';

  @override
  String get generatorUpperCase => 'Großbuchstaben (A-Z)';

  @override
  String get generatorLowerCase => 'Kleinbuchstaben (a-z)';

  @override
  String get generatorDigits => 'Ziffern (0-9)';

  @override
  String get generatorMinus => 'Minuszeichen (-)';

  @override
  String get generatorUnderline => 'Unterstrich (_)';

  @override
  String get generatorSpace => 'Leerzeichen';

  @override
  String get generatorSpecials => 'Sonderzeichen';

  @override
  String get generatorSpecialsExtended => 'Weitere Sonderzeichen';

  @override
  String generatorBrackets(String chars) {
    return 'Klammern ($chars)';
  }

  @override
  String generatorExcludeLookAlike(String chars) {
    return 'Ähnliche Zeichen ausschließen ($chars)';
  }

  @override
  String get generatorAtLeastOne => 'Mindestens ein Zeichen aus jeder Gruppe';

  @override
  String get generatorPassphrase => 'Passphrase';

  @override
  String get generatorWordCount => 'Wortanzahl';

  @override
  String get generatorSeparator => 'Trennzeichen';

  @override
  String get generatorCaseLower => 'klein';

  @override
  String get generatorCaseUpper => 'GROSS';

  @override
  String get generatorCasePascal => 'Wortanfang groß';

  @override
  String get settingsTitle => 'Einstellungen';

  @override
  String get settingsDatabase => 'Datenbank';

  @override
  String get settingsSecurity => 'Sicherheit';

  @override
  String get settingsDisplay => 'Darstellung';

  @override
  String get settingsFiles => 'Dateien';

  @override
  String get settingsSourceCode => 'Quellcode';

  @override
  String get settingsSourceCodeHost => 'GitHub';

  @override
  String get settingsPrivacyPolicy => 'Datenschutzerklärung';

  @override
  String get settingsAbout => 'Über die App';

  @override
  String get settingsAppVersion => 'App-Version';

  @override
  String get settingsClipboardTimeout => 'Zwischenablage leeren nach';

  @override
  String get settingsLockTimeout => 'Bei Inaktivität sperren nach';

  @override
  String get settingsLockNever => 'Nie';

  @override
  String settingsSeconds(int seconds) {
    String _temp0 = intl.Intl.pluralLogic(
      seconds,
      locale: localeName,
      other: '$seconds Sekunden',
      one: '$seconds Sekunde',
    );
    return '$_temp0';
  }

  @override
  String settingsMinutes(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes Minuten',
      one: '$minutes Minute',
    );
    return '$_temp0';
  }

  @override
  String get settingsLockOnScreenOff =>
      'Beim Ausschalten des Bildschirms sperren';

  @override
  String get settingsLockOnScreenOffHint =>
      'Unter iOS wird die Datenbank beim Sperren des Geräts nur gesperrt, wenn ein Gerätecode eingerichtet ist.';

  @override
  String get settingsSecureScreen => 'Bildschirm schützen';

  @override
  String get screenProtectionWarning =>
      'Der Bildschirmschutz konnte nicht aktiviert werden. Wenn du fortfährst, könnten Bildschirmfotos oder -aufnahmen Inhalte deiner Datenbank erfassen.';

  @override
  String get screenProtectionContinue => 'Risiko akzeptieren und fortfahren';

  @override
  String get settingsSecureScreenHint =>
      'Verhindert Bildschirmfotos und -aufnahmen und blendet die Vorschau in den zuletzt verwendeten Apps aus.';

  @override
  String get settingsOpenNotification =>
      'Benachrichtigung bei geöffneter Datenbank';

  @override
  String get settingsOpenNotificationHint =>
      'Zeigt bei geöffneter Datenbank eine Benachrichtigung mit der Aktion „Sperren“ an.';

  @override
  String get settingsAutofill => 'Automatisches Ausfüllen';

  @override
  String get settingsAutofillOn =>
      'KeePassMobile ist als Ausfülldienst eingerichtet';

  @override
  String get settingsAutofillOff =>
      'Tippe hier, um KeePassMobile in den Systemeinstellungen auszuwählen';

  @override
  String get autofillChooseDatabase => 'Datenbank auswählen';

  @override
  String get autofillNoRecentFiles =>
      'Keine zuletzt verwendeten Datenbanken. Öffne die Datenbank zuerst in KeePassMobile.';

  @override
  String get autofillClose => 'Schließen';

  @override
  String get autofillPickTitle => 'Eintrag auswählen';

  @override
  String autofillFor(String target) {
    return 'Für $target';
  }

  @override
  String get autofillMatches => 'Einträge für diese App oder Website';

  @override
  String autofillSiteInApp(String domain, String app) {
    return '$domain in $app';
  }

  @override
  String get autofillApproximateTitle => 'Empfänger bestätigen';

  @override
  String autofillApproximateBody(String entry, String target) {
    return '„$entry“ passt nur aufgrund einer verwandten Domain oder des Suchtexts. Zugangsdaten in $target eintragen?';
  }

  @override
  String autofillAppIdentityWarning(String entry, String app) {
    return '„$entry“ ist mit $app verknüpft. Bestätige vor dem Ausfüllen, dass du die installierte App kennst.';
  }

  @override
  String get autofillFillAndRememberApp => 'Merken';

  @override
  String get autofillSaveAndRememberApp => 'Eintrag erstellen und App merken';

  @override
  String get autofillRememberAppSignature =>
      'Mit „Merken“ werden die Felder jetzt ausgefüllt. Für künftige Anmeldungen wird das Signaturzertifikat der App auf diesem Gerät gespeichert.';

  @override
  String get autofillNoMatches =>
      'Keine Einträge gefunden. Durchsuche unten die Datenbank.';

  @override
  String get autofillSearchAll => 'Datenbank durchsuchen';

  @override
  String get autofillSearchHint => 'Suchen';

  @override
  String autofillDomainWarning(String app, String domain) {
    return 'Die App $app gibt an, die Website $domain anzuzeigen. Eine andere App könnte das ebenfalls behaupten, um an deren Zugangsdaten zu gelangen. Verwende die Einträge der Website nur, wenn du der App vertraust.';
  }

  @override
  String get autofillUseDomainOnce => 'Website diesmal verwenden';

  @override
  String get autofillUseDomainAlways => 'Website in dieser App immer verwenden';

  @override
  String get autofillRememberTitle => 'Eintrag merken?';

  @override
  String autofillRememberBody(String target, String entry, String field) {
    return 'Die Zugangsdaten aus „$entry“ werden eingetragen und die Verknüpfung mit $target wird gespeichert. Dazu wird dem Eintrag das Feld $field hinzugefügt und die Datenbank gespeichert.';
  }

  @override
  String get autofillFillOnly => 'Nur dieses Mal';

  @override
  String get autofillFillAndRemember => 'Merken';

  @override
  String get openNotificationChannel => 'Geöffnete Datenbank';

  @override
  String get openNotificationText => 'Datenbank geöffnet';

  @override
  String get openNotificationLock => 'Sperren';

  @override
  String get settingsMaskPassword => 'Passwörter ausblenden';

  @override
  String get settingsMaskTotp => 'TOTP-Codes ausblenden';

  @override
  String get settingsShowGroupNameInSearch =>
      'Gruppennamen in Suchergebnissen anzeigen';

  @override
  String get settingsShowGroupInEntry => 'Gruppe in Eintragsdetails anzeigen';

  @override
  String get settingsListTextSize => 'Textgröße in Listen';

  @override
  String get settingsSizeSmall => 'Klein';

  @override
  String get settingsSizeMedium => 'Mittel';

  @override
  String get settingsSizeLarge => 'Groß';

  @override
  String get entryGroup => 'Gruppe';

  @override
  String get entryCreated => 'Erstellt';

  @override
  String get entryModified => 'Zuletzt geändert';

  @override
  String get settingsShowUserName => 'Benutzernamen in Listen anzeigen';

  @override
  String get settingsTheme => 'Design';

  @override
  String get settingsThemeSystem => 'System';

  @override
  String get settingsThemeLight => 'Hell';

  @override
  String get settingsThemeDark => 'Dunkel';

  @override
  String get settingsRememberRecentFiles => 'Zuletzt verwendete Dateien merken';

  @override
  String get settingsRememberKeyFile => 'Schlüsseldatei merken';

  @override
  String get createDatabaseTitle => 'Neue Datenbank';

  @override
  String get createDatabaseConfirm => 'Passwort bestätigen';

  @override
  String get createDatabaseButton => 'Datenbank erstellen';

  @override
  String get createDatabaseInProgress => 'Wird erstellt…';

  @override
  String get createDatabaseKeyRequired =>
      'Gib ein Passwort ein oder wähle eine Schlüsseldatei.';

  @override
  String get createDatabaseMismatch => 'Die Passwörter stimmen nicht überein.';

  @override
  String get createDatabaseInfo =>
      'Die Datenbank verwendet KDBX 4, AES-256 und Argon2id (64 MiB). Wähle als Nächstes den Speicherort.';

  @override
  String get errorCreateFailed =>
      'Die Datenbank konnte nicht erstellt werden. Es wurde keine Datei geöffnet.';

  @override
  String get groupMore => 'Weitere Aktionen';

  @override
  String get groupSort => 'Sortieren';

  @override
  String get groupSortAscending => 'Name: A–Z';

  @override
  String get groupSortDescending => 'Name: Z–A';

  @override
  String get groupSortDatabase => 'Reihenfolge der Datenbank';

  @override
  String get groupSortModification => 'Änderung: neueste zuerst';

  @override
  String get groupSortCreation => 'Erstellung: älteste zuerst';

  @override
  String get dbSettingsTitle => 'Datenbankeinstellungen';

  @override
  String get dbSettingsTemplatesGroup => 'Gruppe für Eintragsvorlagen';

  @override
  String get dbSettingsTemplatesNone => 'Keine';

  @override
  String get dbSettingsName => 'Datenbankname';

  @override
  String get dbSettingsRootGroupName => 'Name der Stammgruppe';

  @override
  String get dbSettingsDefaultUserName => 'Standardbenutzername';

  @override
  String get dbSettingsRecycleBin => 'Papierkorb';

  @override
  String get dbSettingsHistoryMaxItems => 'Versionen im Eintragsverlauf';

  @override
  String get dbSettingsHistoryMaxSize =>
      'Maximale Größe des Eintragsverlaufs (MiB)';

  @override
  String get dbSettingsEmptyUnlimited => 'Leer lassen für unbegrenzt';

  @override
  String dbSettingsEncryption(int version) {
    return 'Verschlüsselung (KDBX $version)';
  }

  @override
  String get dbSettingsCipher => 'Verschlüsselungsverfahren';

  @override
  String get dbSettingsKdf => 'Schlüsselableitung';

  @override
  String get dbSettingsRounds => 'Transformationsrunden';

  @override
  String get dbSettingsMemory => 'Speicher (MiB)';

  @override
  String get dbSettingsIterations => 'Iterationen';

  @override
  String get dbSettingsParallelism => 'Parallelität (Threads)';

  @override
  String get dbSettingsMeasure => 'Öffnungsdauer messen';

  @override
  String dbSettingsMeasured(String seconds) {
    return 'Das Öffnen dauert auf diesem Gerät etwa $seconds s.';
  }

  @override
  String dbSettingsRange(int min, int max) {
    return 'Gib einen Wert zwischen $min und $max ein.';
  }

  @override
  String get dbSettingsSaved => 'Datenbankeinstellungen gespeichert.';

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
  String get changeKeyTitle => 'Hauptschlüssel ändern';

  @override
  String get changeKeyNewPassword => 'Neues Master-Passwort';

  @override
  String get changeKeyButton => 'Schlüssel ändern';

  @override
  String get changeKeyInProgress => 'Schlüssel wird geändert…';

  @override
  String get changeKeyInfo =>
      'Nach der Änderung lässt sich die Datenbank nur mit dem neuen Schlüssel öffnen.';

  @override
  String get changeKeyDone => 'Hauptschlüssel geändert.';

  @override
  String get exportTitle => 'Kopie exportieren';

  @override
  String exportDone(String name) {
    return 'Verschlüsselte Kopie exportiert: $name';
  }

  @override
  String get entryEditTotpSetup => 'TOTP einrichten';

  @override
  String get entryEditTotpUri => 'otpauth://-URI';

  @override
  String get entryEditTotpHint =>
      'Füge die otpauth://-Adresse des Dienstes ein (sie steht oft neben dem QR-Code). Sie ersetzt die TOTP-Einstellungen des Eintrags.';

  @override
  String get entryEditTotpInvalid => 'Ungültiger otpauth://-URI.';

  @override
  String get entryEditTotpApply => 'Anwenden';

  @override
  String get generatorSaveProfile => 'Als Profil speichern';

  @override
  String get generatorRemoveProfile => 'Profil entfernen';

  @override
  String get generatorProfileName => 'Profilname';

  @override
  String get generatorProfileReserved =>
      'Dieser Name gehört zu einem integrierten Profil.';

  @override
  String get fileSelectNotPersistent =>
      'Diese Datei bleibt nur zugänglich, solange die App geöffnet ist. Später musst du sie erneut auswählen.';

  @override
  String get deviceBlockedTitle => 'Unsicheres Gerät';

  @override
  String get deviceBlockedBody =>
      'KeePassMobile kann auf Geräten mit Root-Zugriff, Jailbreak oder unsicherer Konfiguration nicht verwendet werden. Zum Schutz deiner Datenbanken bleibt die App gesperrt.';

  @override
  String get entryIcon => 'Symbol';

  @override
  String get entryEditChooseIcon => 'Symbol auswählen';

  @override
  String entryEditIconNumber(int number) {
    return 'Symbol $number';
  }

  @override
  String get entryExpires => 'Läuft ab';

  @override
  String entryExpiresOn(String date) {
    return 'Läuft am $date ab';
  }

  @override
  String entryExpiredOn(String date) {
    return 'Am $date abgelaufen';
  }

  @override
  String get entryEditExpiryDate => 'Ablaufdatum';

  @override
  String get entryTags => 'Schlagwörter';

  @override
  String get entryEditTagsHint => 'Durch Komma oder Semikolon trennen';

  @override
  String get entryHistory => 'Verlauf';

  @override
  String entryHistoryVersion(String date) {
    return 'Version vom $date';
  }

  @override
  String entryHistoryReadOnly(String version) {
    return '$version, schreibgeschützt.';
  }

  @override
  String get entryHistoryRestore => 'Wiederherstellen';

  @override
  String get entryHistoryDelete => 'Version löschen';

  @override
  String get entryHistoryRestoreConfirm =>
      'Diese Version wiederherstellen? Die aktuelle Version bleibt im Verlauf erhalten.';

  @override
  String get entryHistoryDeleteConfirm =>
      'Diese Version aus dem Verlauf löschen? Dies lässt sich nicht rückgängig machen.';

  @override
  String get entryHistoryUndated => 'Version ohne Datum';

  @override
  String get close => 'Schließen';

  @override
  String get entryAttachments => 'Anhänge';

  @override
  String get entryEditAttachmentAdd => 'Anhang hinzufügen';

  @override
  String get entryEditAttachmentRemove => 'Anhang entfernen';

  @override
  String get entryEditAttachmentUnreadable =>
      'Die ausgewählte Datei konnte nicht gelesen werden.';

  @override
  String entryEditAttachmentTooLarge(String size) {
    return 'Die Datei überschreitet die maximale Größe von $size.';
  }

  @override
  String get entryEditAttachmentExistsTitle => 'Anhang bereits vorhanden';

  @override
  String entryEditAttachmentExists(String name) {
    return 'Dieser Eintrag enthält bereits einen Anhang namens „$name“. Ersetzen oder beide behalten?';
  }

  @override
  String get entryEditAttachmentReplace => 'Ersetzen';

  @override
  String get entryEditAttachmentRename => 'Beide behalten';

  @override
  String get entryAttachmentNoPreview =>
      'Für diesen Dateityp ist keine Vorschau verfügbar.';

  @override
  String entryAttachmentSave(String name) {
    return '$name speichern';
  }

  @override
  String entryAttachmentSaveWarning(String name) {
    return '„$name“ wird ohne die Verschlüsselung der Datenbank gespeichert. Wer Zugriff auf die Datei hat, kann sie lesen. Fortfahren?';
  }

  @override
  String get entryAttachmentSaveConfirm => 'Speichern';

  @override
  String entryAttachmentSaved(String name) {
    return 'Anhang gespeichert: $name';
  }

  @override
  String get entryAttachmentSaveFailed =>
      'Der Anhang konnte nicht gespeichert werden.';

  @override
  String get entryUrlOpen => 'Im Browser öffnen';

  @override
  String get entryUrlNotSupported =>
      'Nur http- und https-Adressen können geöffnet werden.';

  @override
  String get entryUrlNoApp => 'Keine App kann diese Adresse öffnen.';

  @override
  String get unlockBiometric => 'Biometrisch entsperren';

  @override
  String get biometricPromptTitle => 'Datenbank entsperren';

  @override
  String get biometricPromptCancel => 'Passwort verwenden';

  @override
  String get biometricEnableTitle => 'Biometrisches Entsperren aktivieren';

  @override
  String get biometricUpdateTitle => 'Biometrisches Entsperren aktualisieren';

  @override
  String get errorBiometricUnavailable =>
      'Biometrie nicht verfügbar. Hinterlege einen Fingerabdruck oder dein Gesicht und richte eine Bildschirmsperre ein.';

  @override
  String get errorBiometricFailed =>
      'Biometrisches Entsperren fehlgeschlagen. Verwende das Passwort.';

  @override
  String get errorBiometricInvalidated =>
      'Die biometrischen Daten des Geräts haben sich geändert. Das biometrische Entsperren wurde deaktiviert. Entsperre mit dem Passwort und aktiviere es in den Datenbankeinstellungen erneut.';

  @override
  String get errorBiometricStale =>
      'Die Datenbank wurde anderweitig geändert oder ihr Schlüssel hat sich geändert. Entsperre sie mit dem Passwort, um das biometrische Entsperren zu aktualisieren.';

  @override
  String get dbSettingsBiometric => 'Biometrisches Entsperren';

  @override
  String get dbSettingsBiometricInfo =>
      'Öffne diese Datenbank per Fingerabdruck oder Gesichtserkennung. Auf dem Gerät bleibt nur der abgeleitete Schlüssel, biometrisch geschützt.';

  @override
  String get dbSettingsKdfLocked =>
      'Bei biometrischem Entsperren ist die Schlüsselableitung festgelegt. Zum Ändern deaktiviere das biometrische Entsperren, sperre die Datenbank und öffne sie erneut mit dem Passwort.';

  @override
  String get errorSaveKdfLocked =>
      'Die Schlüsselableitung kann in dieser Sitzung nicht geändert werden. Öffne die Datenbank mit dem Passwort.';

  @override
  String get changeKeyDoneBiometricOff =>
      'Hauptschlüssel geändert. Das biometrische Entsperren wurde deaktiviert. Aktiviere es in den Datenbankeinstellungen erneut.';

  @override
  String get biometricOfferTitle => 'Biometrisches Entsperren';

  @override
  String get biometricOfferBody =>
      'Diese Datenbank per Fingerabdruck oder Gesichtserkennung öffnen? Der abgeleitete Schlüssel bleibt biometrisch geschützt auf diesem Gerät. Wähle „Nie“, um für diese Datenbank nicht mehr gefragt zu werden. Unter Einstellungen → Datenbankeinstellungen kannst du die Funktion aktivieren.';

  @override
  String get biometricOfferEnable => 'Aktivieren';

  @override
  String get biometricOfferNever => 'Nie';

  @override
  String get biometricOfferEnabled => 'Biometrisches Entsperren aktiviert.';

  @override
  String get externalChangeTitle => 'Datei anderweitig geändert';

  @override
  String externalChangeBody(String name) {
    return 'Eine andere App oder ein anderes Gerät hat „$name“ seit dem Öffnen geändert. „Synchronisieren“ führt beide Versionen zusammen. „Überschreiben“ ersetzt die Datei durch diese Version. Die externen Änderungen gehen dabei verloren.';
  }

  @override
  String get externalChangeSynchronize => 'Synchronisieren';

  @override
  String get externalChangeOverwrite => 'Überschreiben';

  @override
  String get externalChangeCancel => 'Abbrechen';

  @override
  String get errorSaveExternalCanceled =>
      'Speichern abgebrochen, da die Datei anderweitig geändert wurde. Deine Änderungen wurden nicht gespeichert.';

  @override
  String get errorSyncKeyMismatch =>
      'Synchronisierung nicht möglich. Die anderweitig geänderte Datei hat einen anderen Hauptschlüssel. Es wurden keine Daten geschrieben.';

  @override
  String get errorSyncNeedsPassword =>
      'Synchronisierung ohne Passwort nicht möglich. Sperre die Datenbank und öffne sie erneut mit dem Master-Passwort. Es wurden keine Daten geschrieben.';

  @override
  String get errorSyncDifferentDatabase =>
      'Synchronisierung nicht möglich. Die Datei wurde durch eine andere Datenbank ersetzt. Es wurden keine Daten geschrieben.';

  @override
  String get syncNow => 'Jetzt synchronisieren';

  @override
  String get syncInProgress => 'Wird synchronisiert…';

  @override
  String get syncUnchanged =>
      'Die Datei ist unverändert. Es gibt nichts zu synchronisieren.';

  @override
  String get syncDone =>
      'Die Datenbank wurde mit den externen Änderungen synchronisiert.';

  @override
  String get remoteServerSftp => 'SFTP';

  @override
  String get remoteAddressHintSftp => 'sftp://server:22/ordner/';

  @override
  String get sshUseKey => 'Privaten SSH-Schlüssel verwenden';

  @override
  String get sshPrivateKey => 'Privater OpenSSH-Schlüssel';

  @override
  String get sshChooseKey => 'Private Schlüsseldatei auswählen';

  @override
  String get sshPassphrase => 'Passphrase des privaten Schlüssels';

  @override
  String get sshHostTitle => 'SSH-Server überprüfen';

  @override
  String sshHostBody(String server) {
    return 'Erste Verbindung zu $server. Vergleiche diesen Fingerabdruck vor dem Akzeptieren mit dem von der Serververwaltung angegebenen Fingerabdruck.';
  }

  @override
  String get errorSshHostChanged =>
      'Der SSH-Schlüssel des Servers hat sich geändert. Die Verbindung wurde blockiert. Kläre die Identität des Servers mit der Serververwaltung.';

  @override
  String get errorSshKey =>
      'Privater Schlüssel ungültig oder Passphrase falsch.';

  @override
  String get errorSftp =>
      'SFTP-Vorgang fehlgeschlagen. Prüfe die Berechtigungen und ob der Server das Umbenennen von Dateien unterstützt.';

  @override
  String get errorRemoteConflict =>
      'Die Serverdatei wurde während des Speicherns geändert. Auf den Server wurden keine Daten geschrieben. Synchronisiere und versuche es erneut.';

  @override
  String get settingsRemoteCache => 'Lokaler Cache für entfernte Datenbanken';

  @override
  String get settingsRemoteCacheHint =>
      'Eine verschlüsselte KDBX-Kopie wird lokal aufbewahrt und von Backups ausgeschlossen. Beim Ausschalten bleiben Änderungen erhalten, die noch hochgeladen werden müssen.';

  @override
  String get settingsRemoteCacheClear =>
      'Synchronisierte lokale Kopien löschen';

  @override
  String get settingsRemoteCacheClearConfirm =>
      'Änderungen, die noch hochgeladen werden müssen, bleiben erhalten. Zum erneuten Erstellen lokaler Kopien ist eine Serververbindung nötig.';

  @override
  String get settingsRemoteCacheClearDone =>
      'Bereinigung der synchronisierten Kopien abgeschlossen.';

  @override
  String get settingsRemoteCacheClearIncomplete =>
      'Einige Kopien konnten nicht überprüft werden oder haben sich beim Bereinigen geändert.';

  @override
  String get cacheOffline =>
      'Offline. Die verschlüsselte lokale Kopie wird verwendet.';

  @override
  String get cachePending =>
      'Die Änderungen sind auf diesem Gerät gespeichert und warten auf den Upload zum Server.';

  @override
  String get cacheUnavailable =>
      'Lokaler Cache nicht verfügbar. Eine Offlinekopie ist nicht gewährleistet.';

  @override
  String get cacheChanged =>
      'Die lokale Kopie wurde in einer anderen Sitzung geändert. Öffne die Datenbank vor dem Synchronisieren erneut. Keine Kopie wurde überschrieben.';

  @override
  String get unlockFromCache => 'Lokale Kopie ohne Serververbindung öffnen';

  @override
  String get cacheSyncFailed =>
      'Synchronisierung fehlgeschlagen. Die lokale Kopie bleibt erhalten.';

  @override
  String get unlockChooseAgain => 'Datei erneut auswählen';

  @override
  String get groupCreate => 'Neue Gruppe';

  @override
  String get groupEdit => 'Gruppe bearbeiten';

  @override
  String get iconImport => 'Bild importieren';

  @override
  String get iconCustom => 'Eigenes Symbol';

  @override
  String get databasesClose => 'Datenbank schließen';

  @override
  String get databasesMove => 'In andere Datenbank verschieben';

  @override
  String get databasesMoveIncomplete =>
      'Kopie gespeichert. Das Original konnte jedoch nicht entfernt werden.';

  @override
  String get databasesCopy => 'In andere Datenbank kopieren';

  @override
  String get linkedDatabaseFailure =>
      'Eine verknüpfte Datenbank konnte nicht geöffnet werden. Liegt sie auf einem Server, öffne sie zuerst manuell und speichere die Zugangsdaten.';

  @override
  String get linkedDatabaseAdd => 'Verknüpfte Datenbank hinzufügen';

  @override
  String get linkedDatabaseAddHint =>
      'Verknüpft eine andere geöffnete Datenbank, damit sie zusammen mit dieser automatisch entsperrt wird.';

  @override
  String get linkedDatabasePassword =>
      'Passwort der verknüpften Datenbank (wird in dieser Datenbank gespeichert)';

  @override
  String get linkedDatabaseDeviceWarning =>
      'Diese Verknüpfung enthält gerätespezifische Regeln. Mit deiner Zustimmung wird sie auf diesem Gerät aktiviert.';

  @override
  String get linkedDatabaseTitle => 'Verknüpfte Datenbank öffnen?';

  @override
  String linkedDatabaseBody(String database, String keyFile) {
    return 'Zugriff auf $database erlauben? Schlüsseldatei: $keyFile. Die Freigabe wird für diese Verknüpfung gespeichert.';
  }

  @override
  String get linkedDatabaseAllow => 'Erlauben';

  @override
  String get databasesTitle => 'Offene Datenbanken';

  @override
  String get databasesOpenAnother => 'Weitere Datenbank öffnen';

  @override
  String get searchGoToGroup => 'Zur Gruppe wechseln';

  @override
  String get groupName => 'Gruppenname';

  @override
  String get groupNameRequired => 'Gib einen Gruppennamen ein.';

  @override
  String get groupDelete => 'Gruppe löschen';

  @override
  String get groupDeleteToBin =>
      'Diese Gruppe samt Inhalt in den Papierkorb verschieben?';

  @override
  String get groupDeletePermanent =>
      'Diese Gruppe samt Inhalt endgültig löschen? Dies lässt sich nicht rückgängig machen.';

  @override
  String get itemMoveTitle => 'Verschieben';

  @override
  String get itemNoDestination => 'Keine Zielgruppe verfügbar.';

  @override
  String get itemRestore => 'Wiederherstellen';

  @override
  String get itemDuplicate => 'Duplizieren';

  @override
  String get itemDuplicateSuffix => 'Kopie';

  @override
  String get errorItemOperation =>
      'Dieser Vorgang ist für das Element oder die Zielgruppe nicht zulässig.';

  @override
  String get errorFieldReference =>
      'Der Feldverweis konnte nicht aufgelöst werden.';

  @override
  String get searchOptions => 'Suchoptionen';

  @override
  String get searchFieldTitle => 'Titel';

  @override
  String get searchFieldUserName => 'Benutzername';

  @override
  String get searchFieldUrl => 'URL';

  @override
  String get searchFieldPassword => 'Passwort';

  @override
  String get searchFieldNotes => 'Notizen';

  @override
  String get searchFieldOther => 'Weitere Felder';

  @override
  String get searchFieldTags => 'Schlagwörter';

  @override
  String get searchFieldGroup => 'Gruppenname';

  @override
  String get searchCaseSensitive => 'Groß-/Kleinschreibung beachten';

  @override
  String get searchExcludeExpired => 'Abgelaufene Einträge ausschließen';

  @override
  String get searchRegex => 'Regulärer Ausdruck';

  @override
  String get searchRegexError =>
      'Ausdruck ungültig oder Zeitlimit der Suche überschritten.';

  @override
  String get searchRegexSubmit =>
      'Starte die Suche, um den Ausdruck auszuwerten.';

  @override
  String get autofillSaveTitle => 'Zugangsdaten speichern';

  @override
  String get autofillSaveDescription =>
      'Prüfe diese Angaben, bevor du einen neuen Eintrag erstellst.';

  @override
  String get autofillSaveTarget => 'Website oder App';

  @override
  String get autofillSaveUser => 'Benutzername';

  @override
  String get autofillSaveDatabase => 'Datenbank';

  @override
  String get autofillSavePassword => 'Passwort';

  @override
  String get autofillSaveConfirm => 'Eintrag erstellen';

  @override
  String get autofillSaveRetry =>
      'Schließe diese Ansicht und sende die Anmeldung erneut ab, um es noch einmal zu versuchen.';

  @override
  String get groupAddTitle => 'Hinzufügen';

  @override
  String get templatesInstall => 'Standardvorlagen hinzufügen';

  @override
  String get templatesInstallHint =>
      'Erstellt die Gruppe „Vorlagen“ mit Beispielen für Karten, WLAN und Ausweise.';

  @override
  String get templateShowAllFields => 'Alle Felder anzeigen';

  @override
  String get templatesInstallConfirm =>
      'Fehlende Standardvorlagen zur Datenbank hinzufügen?';

  @override
  String get templatesInstallSuccess =>
      'Die Standardvorlagen sind einsatzbereit.';

  @override
  String get templateGroup => 'Vorlagen';

  @override
  String get templateIdCard => 'Ausweis';

  @override
  String get templateWlan => 'WLAN';

  @override
  String get templateNote => 'Sichere Notiz';

  @override
  String get templateCreditCard => 'Kreditkarte';

  @override
  String get templateMembership => 'Mitgliedschaft';

  @override
  String get templateNumber => 'Nummer';

  @override
  String get templateName => 'Name';

  @override
  String get templatePlace => 'Ausstellungsort';

  @override
  String get templateIssueDate => 'Ausstellungsdatum';

  @override
  String get templateHolder => 'Karteninhaber';

  @override
  String get entryTemplateEmpty => 'Neuer Eintrag';

  @override
  String get entryMoreTemplates => 'Weitere Vorlagen...';

  @override
  String get settingsExpireTan => 'TAN-Einträge beim Öffnen ablaufen lassen';

  @override
  String get settingsExpireTanHint =>
      'Markiert eine TAN als verwendet, sobald du ihre Details öffnest.';

  @override
  String get entryEditTotpScan => 'QR-Code scannen';

  @override
  String get entryEditTotpScanError =>
      'Kamera nicht verfügbar. Prüfe die Berechtigungen und versuche es erneut.';

  @override
  String get entryColor => 'Farbe';

  @override
  String get entryColorNone => 'Keine';

  @override
  String entryColorIndicator(String color) {
    return 'Farbe: $color';
  }

  @override
  String get entryColorRed => 'Rot';

  @override
  String get entryColorOrange => 'Orange';

  @override
  String get entryColorYellow => 'Gelb';

  @override
  String get entryColorGreen => 'Grün';

  @override
  String get entryColorTeal => 'Blaugrün';

  @override
  String get entryColorBlue => 'Blau';

  @override
  String get entryColorPurple => 'Violett';

  @override
  String get entryColorPink => 'Rosa';

  @override
  String get entryColorBrown => 'Braun';

  @override
  String get entryColorGray => 'Grau';

  @override
  String get settingsLockInBackground => 'Im Hintergrund sperren';

  @override
  String get settingsLockInBackgroundHint =>
      'Sperrt die Datenbank beim Wechsel zu einer anderen App. Von der App gestartete Systemaktivitäten sind ausgenommen.';

  @override
  String get generatorSaveAsEntry => 'Als neuen Eintrag speichern';

  @override
  String get generatorChooseGroup => 'Zielgruppe auswählen';

  @override
  String get checkAllGood => 'Alles in Ordnung';

  @override
  String get checkImprove => 'Verbesserung möglich';

  @override
  String get checkAttention => 'Handlungsbedarf';

  @override
  String get checkEmpty => 'Keine Passwörter zum Prüfen';

  @override
  String checkSummary(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Passwörter geprüft',
      one: '$count Passwort geprüft',
    );
    return '$_temp0. Die Prüfung erfolgt lokal und ausschließlich im Arbeitsspeicher.';
  }

  @override
  String get checkDuplicates => 'Mehrfach verwendet';

  @override
  String get checkWeak => 'Schwach';

  @override
  String get checkOtherProtected => 'Weitere geschützte Felder';

  @override
  String checkExclusions(String references) {
    return 'Ausgenommen sind Papierkorbeinträge, Vorlagen, leere Felder, TOTP und Verweise $references.';
  }

  @override
  String checkSharedCount(int count) {
    return 'In $count Einträgen verwendet';
  }

  @override
  String get checkVeryWeak => 'Sehr schwach';

  @override
  String get checkWeakLevel => 'Schwach';

  @override
  String get checkTooShort => 'Zu kurz';

  @override
  String get checkDigitsOnly => 'Nur Ziffern';

  @override
  String get checkLowVariety => 'Wenig Vielfalt oder Wiederholungen';

  @override
  String get checkCommonPattern => 'Häufiges Muster oder Wort';

  @override
  String get checkLimitedComplexity => 'Geringe Komplexität';

  @override
  String get checkProtectedExplanation =>
      'Dienste schreiben für PINs, CVVs und zusätzliche Codes oft eine bestimmte Länge oder ein Zahlenformat vor. Ändere sie nur, wenn längere oder eindeutige Werte zulässig sind.';

  @override
  String get checkReused => 'Mehrfach verwendeter Wert';

  @override
  String get changeKeyCurrentPassword => 'Aktuelles Master-Passwort';

  @override
  String get changeKeyCurrentRequired => 'Gib das aktuelle Passwort ein.';

  @override
  String get changeKeyWrongCurrentPassword =>
      'Das aktuelle Passwort ist falsch.';

  @override
  String get autofillNoFillableFields =>
      'Dieser Eintrag enthält keine Werte für die von der App oder Website angeforderten Felder. Ergänze einen Benutzernamen oder ein Passwort und versuche es erneut.';

  @override
  String get dialogSaveUnencryptedTitle => 'Unverschlüsselt speichern';

  @override
  String get dialogRestoreVersionTitle => 'Version wiederherstellen';

  @override
  String get dialogDeleteVersionTitle => 'Version löschen';

  @override
  String get dialogDiscardBody =>
      'Wenn du die Ansicht ohne Speichern verlässt, gehen deine Änderungen verloren.';

  @override
  String get dialogGroupBody =>
      'Wähle einen Namen und ein Symbol für die Gruppe.';

  @override
  String get dialogLinkedDatabaseBody =>
      'Wähle die zu verknüpfende Datenbank und gib ihr Passwort ein.';

  @override
  String get dialogRemoteCredentialsBody =>
      'Gib deine Zugangsdaten ein, um dich mit dem Server zu verbinden.';

  @override
  String get dialogProfileBody =>
      'Wähle einen Namen, unter dem diese Optionen gespeichert werden.';

  @override
  String get dialogFill => 'Ausfüllen';

  @override
  String get dialogAdd => 'Hinzufügen';

  @override
  String get iconImportTooLarge =>
      'Das Quellbild überschreitet die Grenze von 15 MB. Wähle eine kleinere Datei.';

  @override
  String get iconImportUnsupported =>
      'Die Datei kann nicht als Rasterbild gelesen werden. Wähle eine PNG-, JPEG- oder WebP-Datei.';

  @override
  String get iconImportReadError =>
      'Die Datei konnte nicht gelesen werden. Sie ist möglicherweise nicht verfügbar oder der Anbieter hat den Zugriff verweigert. Wähle sie erneut aus.';

  @override
  String get iconImportOutputError =>
      'Das PNG-Symbol konnte nicht erstellt werden (96 × 96, maximal 1 MB). Versuche es mit einem anderen Bild.';

  @override
  String get iconCropTitle => 'Symbol zuschneiden';

  @override
  String get iconCropBody =>
      'Verschiebe und zoome das Bild, um ein quadratisches Symbol zuzuschneiden.';

  @override
  String get iconCropConfirm => 'Ausschnitt verwenden';

  @override
  String get iconCropZoomIn => 'Vergrößern';

  @override
  String get iconCropZoomOut => 'Verkleinern';

  @override
  String get generatorCombined => 'Kombiniert';

  @override
  String get generatorSuffix => 'Zufälliges Suffix';

  @override
  String get generatorAdvanced => 'Erweiterte Optionen';

  @override
  String get generatorStrengthLow => 'Niedrige Entropie';

  @override
  String get generatorStrengthMedium => 'Mittlere Entropie';

  @override
  String get generatorStrengthHigh => 'Hohe Entropie';

  @override
  String get generatorProfileSimple => '12 Zeichen: Buchstaben und Ziffern';

  @override
  String get generatorProfileSpecial =>
      '12 Zeichen mit Sonderzeichen und Klammern';

  @override
  String get generatorProfileLong => '64 Zeichen aus allen Gruppen';

  @override
  String get generatorProfileWords => '7 kleingeschriebene EFF-Wörter';

  @override
  String get generatorProfileCombined =>
      '5 Wörter mit großem Anfangsbuchstaben + 2 Zeichen';

  @override
  String get generatorRequiredCharacters => 'Pflichtzeichen';

  @override
  String get generatorRequiredCharactersHint =>
      'Jedes unterschiedliche Zeichen wird eingefügt, auch wenn es einem anderen ähnelt.';

  @override
  String get generatorCustomSeparator => 'Eigenes Trennzeichen';

  @override
  String get recycleBinEmpty => 'Papierkorb leeren';

  @override
  String get recycleBinEmptyDescription =>
      'Alle Einträge und Untergruppen im Papierkorb werden endgültig gelöscht. Dies lässt sich nicht rückgängig machen.';

  @override
  String get recycleBinEmptyConfirm => 'Leeren';

  @override
  String get errorSaveRecovery =>
      'Die Originaldatei ist möglicherweise unvollständig oder beschädigt. Exportiere jetzt vor dem Schließen die geprüfte verschlüsselte Kopie. Unter Android bleibt eine private Wiederherstellungskopie bis zum nächsten geprüften Speichern erhalten.';
}
