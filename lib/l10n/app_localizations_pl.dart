// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Polish (`pl`).
class AppLocalizationsPl extends AppLocalizations {
  AppLocalizationsPl([String locale = 'pl']) : super(locale);

  @override
  String get templatesEmpty =>
      'Brak szablonów. Utwórz szablon przyciskiem + lub dodaj domyślne szablony w ustawieniach.';

  @override
  String get generateKeyFile => 'Wygeneruj plik klucza';

  @override
  String get errorCreateKeyFile =>
      'Nie udało się zapisać i zweryfikować pliku klucza.';

  @override
  String get settingsLanguage => 'Język';

  @override
  String get settingsLanguageSystem => 'Systemowy';

  @override
  String get appTitle => 'KeePassMobile';

  @override
  String get navigationHome => 'Start';

  @override
  String get navigationGenerate => 'Generuj';

  @override
  String get navigationCheck => 'Sprawdź';

  @override
  String get demoDatabaseSubtitle => 'Baza przykładowa · Hasło: demo1234';

  @override
  String get demoDatabasePassword => 'Hasło przykładowe: demo1234';

  @override
  String get demoDatabaseRemoveTitle => 'Usuń bazę przykładową';

  @override
  String get demoDatabaseRemoveMessage =>
      'Usunąć przykładową bazę danych? Nie będzie można jej przywrócić.';

  @override
  String get demoDatabaseRemoveWithRecents =>
      'Wyłączenie opcji „Zapamiętuj ostatnie pliki” spowoduje też nieodwracalne usunięcie bazy przykładowej. Kontynuować?';

  @override
  String get demoDatabaseRemoveConfirm => 'Potwierdź';

  @override
  String get fileSelectTitle => 'Otwórz bazę danych';

  @override
  String get fileSelectOpenMenu => 'Działania bazy danych';

  @override
  String get fileSelectOpenFile => 'Otwórz plik';

  @override
  String get fileSelectNewDatabase => 'Nowa baza';

  @override
  String get fileSelectRecentFiles => 'Ostatnie pliki';

  @override
  String get fileSelectNoRecent =>
      'Brak ostatnich plików. Aby rozpocząć, otwórz bazę KeePass (.kdbx).';

  @override
  String get fileSelectRemove => 'Usuń z ostatnich plików';

  @override
  String get remoteOpenTitle => 'Otwórz z serwera';

  @override
  String get remoteServerType => 'Typ serwera';

  @override
  String get remoteServerWebDav => 'WebDAV';

  @override
  String get remoteServerNextcloud => 'Nextcloud';

  @override
  String get remoteServerOwnCloud => 'ownCloud';

  @override
  String get remoteAddress => 'Adres';

  @override
  String get remoteAddressHintWebDav => 'https://serwer/folder/';

  @override
  String get remoteAddressHintCloud => 'https://serwer';

  @override
  String get remoteUserName => 'Nazwa użytkownika';

  @override
  String get remotePassword => 'Hasło';

  @override
  String get remoteRemember => 'Zapamiętaj dane logowania';

  @override
  String get remoteRememberHint =>
      'Dane są zapisywane w bezpiecznym magazynie urządzenia. W przeciwnym razie trzeba je podawać przy każdym otwarciu pliku.';

  @override
  String get remoteConnect => 'Połącz';

  @override
  String get remoteUp => 'Folder nadrzędny';

  @override
  String get remoteEmptyFolder => 'Pusty folder';

  @override
  String get remoteCancel => 'Anuluj';

  @override
  String get remoteSignIn => 'Zaloguj się';

  @override
  String remoteCredentialsTitle(String server) {
    return 'Logowanie do $server';
  }

  @override
  String get remoteCredentialsFailed =>
      'Serwer odrzucił nazwę użytkownika lub hasło.';

  @override
  String get remoteCertificateTitle => 'Nierozpoznany certyfikat';

  @override
  String remoteCertificateBody(String server) {
    return 'System nie rozpoznaje certyfikatu serwera $server. Zaakceptuj go tylko wtedy, gdy poniższy odcisk SHA-256 jest zgodny z odciskiem certyfikatu Twojego serwera:';
  }

  @override
  String get remoteCertificateAccept => 'Akceptuj';

  @override
  String get errorRemoteAuth => 'Serwer odrzucił nazwę użytkownika lub hasło.';

  @override
  String get errorRemoteUnreachable =>
      'Serwer jest nieosiągalny. Sprawdź połączenie i adres.';

  @override
  String get errorRemoteNotFound =>
      'Nie znaleziono pliku lub folderu na serwerze.';

  @override
  String errorRemoteServer(int status) {
    return 'Serwer zwrócił błąd ($status).';
  }

  @override
  String get errorRemoteInsecure =>
      'Użyj adresu https://, aby połączenie było szyfrowane.';

  @override
  String get errorRemoteCanceled => 'Anulowano dostęp do serwera.';

  @override
  String get errorRemoteAddress => 'Nieprawidłowy adres.';

  @override
  String get unlockPassword => 'Hasło główne';

  @override
  String get unlockShowPassword => 'Pokaż hasło';

  @override
  String get unlockHidePassword => 'Ukryj hasło';

  @override
  String get unlockKeyFile => 'Plik klucza';

  @override
  String get unlockNoKeyFile => 'Brak pliku klucza';

  @override
  String get unlockChooseKeyFile => 'Wybierz plik klucza';

  @override
  String get unlockRemoveKeyFile => 'Odłącz plik klucza';

  @override
  String get unlockButton => 'Odblokuj';

  @override
  String get unlockInProgress => 'Odblokowywanie…';

  @override
  String get errorInvalidCredentials => 'Nieprawidłowe hasło lub plik klucza.';

  @override
  String get errorFileCorrupted =>
      'Plik jest uszkodzony lub nie jest bazą KeePass.';

  @override
  String get errorUnsupported =>
      'Nieobsługiwany format bazy danych lub algorytm.';

  @override
  String get errorFileTooLarge => 'Plik przekracza limit 128 MiB.';

  @override
  String get errorDatabasePayloadTooLarge =>
      'Baza danych przekracza limit rozmiaru po rozpakowaniu.';

  @override
  String get errorDatabaseKdfTooCostly =>
      'Parametry wyprowadzania klucza przekraczają obsługiwane limity pamięci lub obliczeń.';

  @override
  String get errorKeyFileUnavailable =>
      'Nie udało się odczytać pliku klucza. Wybierz go ponownie.';

  @override
  String get errorFileUnavailable =>
      'Nie udało się odczytać bazy danych. Otwórz plik ponownie.';

  @override
  String get errorGeneric => 'Nie udało się otworzyć bazy danych.';

  @override
  String get groupLock => 'Zablokuj bazę';

  @override
  String get groupEmpty => 'Ta grupa jest pusta.';

  @override
  String get entryUntitled => '(bez tytułu)';

  @override
  String get cancel => 'Anuluj';

  @override
  String get saving => 'Zapisywanie…';

  @override
  String get searchTitle => 'Szukaj';

  @override
  String get searchHint => 'Szukaj wpisów';

  @override
  String get searchClear => 'Wyczyść wyszukiwanie';

  @override
  String get searchNoResults => 'Nie znaleziono wpisów.';

  @override
  String get favoritesTitle => 'Ulubione';

  @override
  String get recentPasswordsTitle => 'Ostatnie hasła';

  @override
  String get settingsRecentPasswordsHint =>
      'Pokazuj na ekranie startowym wpisy, z których skopiowano pole lub kod OTP.';

  @override
  String get settingsRecentPasswordLimit => 'Liczba ostatnich haseł';

  @override
  String get favoritesEmpty => 'Brak ulubionych wpisów.';

  @override
  String get entryFavoriteAdd => 'Dodaj do ulubionych';

  @override
  String get entryFavoriteRemove => 'Usuń z ulubionych';

  @override
  String get groupAddEntry => 'Dodaj wpis lub grupę';

  @override
  String get entryTitle => 'Tytuł';

  @override
  String get entryUserName => 'Nazwa użytkownika';

  @override
  String get entryPassword => 'Hasło';

  @override
  String get entryUrl => 'URL';

  @override
  String get entryOverrideUrl => 'Zastępczy URL';

  @override
  String get entryNotes => 'Notatki';

  @override
  String entryCopy(String field) {
    return 'Kopiuj pole „$field”';
  }

  @override
  String get entryShow => 'Pokaż';

  @override
  String get entryHide => 'Ukryj';

  @override
  String get entryHiddenValue => 'Ukryta wartość';

  @override
  String entryCopied(int seconds) {
    String _temp0 = intl.Intl.pluralLogic(
      seconds,
      locale: localeName,
      other: 'Skopiowano. Schowek zostanie wyczyszczony za $seconds sekundy.',
      many: 'Skopiowano. Schowek zostanie wyczyszczony za $seconds sekund.',
      few: 'Skopiowano. Schowek zostanie wyczyszczony za $seconds sekundy.',
      one: 'Skopiowano. Schowek zostanie wyczyszczony za $seconds sekundę.',
    );
    return '$_temp0';
  }

  @override
  String get entryEdit => 'Edytuj';

  @override
  String get entryDelete => 'Usuń';

  @override
  String itemsSelected(int count) {
    return 'Zaznaczono: $count';
  }

  @override
  String get itemsSelectAll => 'Zaznacz wszystko';

  @override
  String get itemsSelectAllShort => 'Wszystkie';

  @override
  String get itemsDeleteRecycle =>
      'Przenieść zaznaczone elementy wraz z zawartością do kosza?';

  @override
  String get itemsDeletePermanent =>
      'Trwale usunąć zaznaczone elementy wraz z zawartością? Tej czynności nie można cofnąć.';

  @override
  String get entryDeleteConfirmRecycle =>
      'Usunąć ten wpis? Zostanie przeniesiony do kosza.';

  @override
  String get entryDeleteConfirmPermanent =>
      'Trwale usunąć ten wpis? Tej czynności nie można cofnąć.';

  @override
  String get entryEditTitleNew => 'Nowy wpis';

  @override
  String get entryEditTitle => 'Edytuj wpis';

  @override
  String get entryEditSave => 'Zapisz';

  @override
  String get entryEditAddField => 'Dodaj pole';

  @override
  String get entryEditFieldName => 'Nazwa pola';

  @override
  String get entryEditFieldValue => 'Wartość';

  @override
  String get entryEditFieldProtected => 'Chronione';

  @override
  String get entryEditRemoveField => 'Usuń pole';

  @override
  String get entryEditFieldNameRequired => 'Podaj nazwę';

  @override
  String get entryEditFieldNameDuplicate => 'Ta nazwa jest już używana';

  @override
  String get entryEditFieldNameReserved =>
      'Ta nazwa jest zarezerwowana dla pola standardowego';

  @override
  String get entryEditDiscardTitle => 'Odrzucić zmiany?';

  @override
  String get entryEditDiscard => 'Odrzuć';

  @override
  String get entryEditKeepEditing => 'Zostań';

  @override
  String get errorSaveUnavailable =>
      'Plik nie jest już dostępny. Zmiany nie zostały zapisane.';

  @override
  String get errorSaveFailed =>
      'Zapis nie powiódł się. Zmiany nie zostały zapisane.';

  @override
  String get errorSaveBusy => 'Zapisywanie już trwa.';

  @override
  String get errorSaveLocked => 'Baza danych została zablokowana.';

  @override
  String get entryEditGenerate => 'Wygeneruj hasło';

  @override
  String get entryTotp => 'TOTP';

  @override
  String entryTotpRemaining(int seconds) {
    return '$seconds s';
  }

  @override
  String get entryTotpInvalid => 'Nieprawidłowe ustawienia TOTP.';

  @override
  String get generatorTitle => 'Generator haseł';

  @override
  String get generatorUse => 'Użyj';

  @override
  String get generatorRegenerate => 'Wygeneruj ponownie';

  @override
  String generatorEntropy(int bits) {
    return 'Entropia w bitach: $bits';
  }

  @override
  String get generatorInvalid =>
      'Wybierz co najmniej jeden rodzaj znaków lub podaj liczbę słów.';

  @override
  String get generatorNoValue => 'Wygeneruj nowe hasło';

  @override
  String get generatorProfile => 'Profil';

  @override
  String get generatorProfileCustom => 'Własny';

  @override
  String get generatorCharacters => 'Znaki';

  @override
  String get generatorLength => 'Długość';

  @override
  String get generatorUpperCase => 'Wielkie litery (A-Z)';

  @override
  String get generatorLowerCase => 'Małe litery (a-z)';

  @override
  String get generatorDigits => 'Cyfry (0-9)';

  @override
  String get generatorMinus => 'Łącznik (-)';

  @override
  String get generatorUnderline => 'Podkreślenie (_)';

  @override
  String get generatorSpace => 'Spacja';

  @override
  String get generatorSpecials => 'Znaki specjalne';

  @override
  String get generatorSpecialsExtended => 'Dodatkowe znaki';

  @override
  String generatorBrackets(String chars) {
    return 'Nawiasy ($chars)';
  }

  @override
  String generatorExcludeLookAlike(String chars) {
    return 'Pomijaj podobne znaki ($chars)';
  }

  @override
  String get generatorAtLeastOne => 'Co najmniej jeden znak z każdej grupy';

  @override
  String get generatorPassphrase => 'Fraza hasłowa';

  @override
  String get generatorWordCount => 'Liczba słów';

  @override
  String get generatorSeparator => 'Separator';

  @override
  String get generatorCaseLower => 'małe';

  @override
  String get generatorCaseUpper => 'WIELKIE';

  @override
  String get generatorCasePascal => 'Od wielkiej';

  @override
  String get settingsTitle => 'Ustawienia';

  @override
  String get settingsDatabase => 'Baza danych';

  @override
  String get settingsSecurity => 'Bezpieczeństwo';

  @override
  String get settingsDisplay => 'Wygląd';

  @override
  String get settingsFiles => 'Pliki';

  @override
  String get settingsSourceCode => 'Kod źródłowy';

  @override
  String get settingsSourceCodeHost => 'GitHub';

  @override
  String get settingsPrivacyPolicy => 'Polityka prywatności';

  @override
  String get settingsAbout => 'O aplikacji';

  @override
  String get settingsAppVersion => 'Wersja aplikacji';

  @override
  String get settingsClipboardTimeout => 'Wyczyść schowek po';

  @override
  String get settingsLockTimeout => 'Blokuj po okresie bezczynności';

  @override
  String get settingsLockNever => 'Nigdy';

  @override
  String settingsSeconds(int seconds) {
    String _temp0 = intl.Intl.pluralLogic(
      seconds,
      locale: localeName,
      other: '$seconds sekundy',
      many: '$seconds sekund',
      few: '$seconds sekundy',
      one: '$seconds sekunda',
    );
    return '$_temp0';
  }

  @override
  String settingsMinutes(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes minuty',
      many: '$minutes minut',
      few: '$minutes minuty',
      one: '$minutes minuta',
    );
    return '$_temp0';
  }

  @override
  String get settingsLockOnScreenOff => 'Blokuj po wyłączeniu ekranu';

  @override
  String get settingsLockOnScreenOffHint =>
      'W iOS baza blokuje się wraz z urządzeniem tylko wtedy, gdy ustawiono kod dostępu.';

  @override
  String get settingsSecureScreen => 'Ochrona ekranu';

  @override
  String get screenProtectionWarning =>
      'Nie udało się włączyć ochrony ekranu. Jeśli zdecydujesz się kontynuować, zawartość bazy może być widoczna na zrzutach lub nagraniach ekranu.';

  @override
  String get screenProtectionContinue => 'Akceptuję ryzyko i kontynuuję';

  @override
  String get settingsSecureScreenHint =>
      'Blokuje zrzuty i nagrywanie ekranu oraz ukrywa podgląd na liście ostatnich aplikacji.';

  @override
  String get settingsOpenNotification => 'Powiadomienie o otwartej bazie';

  @override
  String get settingsOpenNotificationHint =>
      'Gdy baza jest otwarta, wyświetla powiadomienie z opcją blokowania.';

  @override
  String get settingsAutofill => 'Autouzupełnianie';

  @override
  String get settingsAutofillOn => 'KeePassMobile jest usługą autouzupełniania';

  @override
  String get settingsAutofillOff =>
      'Dotknij, aby wybrać KeePassMobile w ustawieniach systemu';

  @override
  String get autofillChooseDatabase => 'Wybierz bazę danych';

  @override
  String get autofillNoRecentFiles =>
      'Brak ostatnich baz. Najpierw otwórz bazę w KeePassMobile.';

  @override
  String get autofillClose => 'Zamknij';

  @override
  String get autofillPickTitle => 'Wybierz wpis';

  @override
  String autofillFor(String target) {
    return 'Dla $target';
  }

  @override
  String get autofillMatches => 'Wpisy dla tej aplikacji lub witryny';

  @override
  String autofillSiteInApp(String domain, String app) {
    return '$domain w $app';
  }

  @override
  String get autofillApproximateTitle => 'Potwierdź odbiorcę';

  @override
  String autofillApproximateBody(String entry, String target) {
    return 'Wpis „$entry” pasuje jedynie na podstawie powiązanej domeny lub wyszukiwanego tekstu. Wprowadzić jego dane logowania w $target?';
  }

  @override
  String autofillAppIdentityWarning(String entry, String app) {
    return 'Wpis „$entry” jest powiązany z $app. Przed wypełnieniem danych potwierdź, że rozpoznajesz tę zainstalowaną aplikację.';
  }

  @override
  String get autofillFillAndRememberApp => 'Zapamiętaj';

  @override
  String get autofillSaveAndRememberApp => 'Utwórz wpis i zapamiętaj aplikację';

  @override
  String get autofillRememberAppSignature =>
      'Wybranie opcji „Zapamiętaj” wypełni pola i zapisze na tym urządzeniu certyfikat podpisu aplikacji na potrzeby kolejnych uzupełnień.';

  @override
  String get autofillNoMatches =>
      'Nie znaleziono wpisów. Przeszukaj bazę danych poniżej.';

  @override
  String get autofillSearchAll => 'Przeszukaj bazę danych';

  @override
  String get autofillSearchHint => 'Szukaj';

  @override
  String autofillDomainWarning(String app, String domain) {
    return 'Aplikacja $app zgłasza, że wyświetla witrynę $domain. Inna aplikacja może zgłosić to samo, aby wyłudzić dane logowania. Używaj wpisów witryny tylko wtedy, gdy ufasz aplikacji.';
  }

  @override
  String get autofillUseDomainOnce => 'Użyj witryny tym razem';

  @override
  String get autofillUseDomainAlways => 'Zawsze używaj witryny w tej aplikacji';

  @override
  String get autofillRememberTitle => 'Zapamiętać wpis?';

  @override
  String autofillRememberBody(String target, String entry, String field) {
    return 'Pola zostaną wypełnione danymi wpisu „$entry”, a powiązanie z $target zostanie zapamiętane. Do wpisu zostanie dodane pole $field, po czym baza zostanie zapisana.';
  }

  @override
  String get autofillFillOnly => 'Tylko tym razem';

  @override
  String get autofillFillAndRemember => 'Zapamiętaj';

  @override
  String get openNotificationChannel => 'Otwarta baza danych';

  @override
  String get openNotificationText => 'Baza danych jest otwarta';

  @override
  String get openNotificationLock => 'Zablokuj';

  @override
  String get settingsMaskPassword => 'Ukrywaj hasła';

  @override
  String get settingsMaskTotp => 'Ukrywaj kody TOTP';

  @override
  String get settingsShowGroupNameInSearch =>
      'Pokazuj nazwę grupy w wynikach wyszukiwania';

  @override
  String get settingsShowGroupInEntry => 'Pokazuj grupę w szczegółach wpisu';

  @override
  String get settingsListTextSize => 'Rozmiar tekstu na listach';

  @override
  String get settingsSizeSmall => 'Mały';

  @override
  String get settingsSizeMedium => 'Średni';

  @override
  String get settingsSizeLarge => 'Duży';

  @override
  String get entryGroup => 'Grupa';

  @override
  String get entryCreated => 'Utworzono';

  @override
  String get entryModified => 'Ostatnia zmiana';

  @override
  String get settingsShowUserName => 'Pokazuj nazwę użytkownika na listach';

  @override
  String get settingsTheme => 'Motyw';

  @override
  String get settingsThemeSystem => 'Systemowy';

  @override
  String get settingsThemeLight => 'Jasny';

  @override
  String get settingsThemeDark => 'Ciemny';

  @override
  String get settingsRememberRecentFiles => 'Zapamiętuj ostatnie pliki';

  @override
  String get settingsRememberKeyFile => 'Zapamiętaj plik klucza';

  @override
  String get createDatabaseTitle => 'Nowa baza danych';

  @override
  String get createDatabaseConfirm => 'Potwierdź hasło';

  @override
  String get createDatabaseButton => 'Utwórz bazę';

  @override
  String get createDatabaseInProgress => 'Tworzenie…';

  @override
  String get createDatabaseKeyRequired =>
      'Wprowadź hasło lub wybierz plik klucza.';

  @override
  String get createDatabaseMismatch => 'Hasła są różne.';

  @override
  String get createDatabaseInfo =>
      'Baza używa KDBX 4, AES-256 i Argon2id (64 MiB). W następnym kroku wybierz miejsce zapisu.';

  @override
  String get errorCreateFailed =>
      'Nie udało się utworzyć bazy danych. Nie otwarto żadnego pliku.';

  @override
  String get groupMore => 'Więcej działań';

  @override
  String get groupSort => 'Sortuj';

  @override
  String get groupSortAscending => 'Nazwa: A–Z';

  @override
  String get groupSortDescending => 'Nazwa: Z–A';

  @override
  String get groupSortDatabase => 'Kolejność w bazie';

  @override
  String get groupSortModification => 'Zmiana: od najnowszych';

  @override
  String get groupSortCreation => 'Utworzenie: od najstarszych';

  @override
  String get dbSettingsTitle => 'Ustawienia bazy danych';

  @override
  String get dbSettingsTemplatesGroup => 'Grupa szablonów wpisów';

  @override
  String get dbSettingsTemplatesNone => 'Brak';

  @override
  String get dbSettingsName => 'Nazwa bazy danych';

  @override
  String get dbSettingsRootGroupName => 'Nazwa grupy głównej';

  @override
  String get dbSettingsDefaultUserName => 'Domyślna nazwa użytkownika';

  @override
  String get dbSettingsRecycleBin => 'Kosz';

  @override
  String get dbSettingsHistoryMaxItems => 'Liczba wersji w historii wpisu';

  @override
  String get dbSettingsHistoryMaxSize =>
      'Maksymalny rozmiar historii wpisu (MiB)';

  @override
  String get dbSettingsEmptyUnlimited =>
      'Pozostaw puste, aby nie ustalać limitu';

  @override
  String dbSettingsEncryption(int version) {
    return 'Szyfrowanie (KDBX $version)';
  }

  @override
  String get dbSettingsCipher => 'Algorytm szyfrowania';

  @override
  String get dbSettingsKdf => 'Wyprowadzanie klucza';

  @override
  String get dbSettingsRounds => 'Liczba rund przekształcenia';

  @override
  String get dbSettingsMemory => 'Pamięć (MiB)';

  @override
  String get dbSettingsIterations => 'Iteracje';

  @override
  String get dbSettingsParallelism => 'Równoległość (wątki)';

  @override
  String get dbSettingsMeasure => 'Zmierz czas otwierania';

  @override
  String dbSettingsMeasured(String seconds) {
    return 'Otwieranie na tym urządzeniu trwa około $seconds s.';
  }

  @override
  String dbSettingsRange(int min, int max) {
    return 'Podaj wartość od $min do $max.';
  }

  @override
  String get dbSettingsSaved => 'Zapisano ustawienia bazy danych.';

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
  String get changeKeyTitle => 'Zmień klucz główny';

  @override
  String get changeKeyNewPassword => 'Nowe hasło główne';

  @override
  String get changeKeyButton => 'Zmień klucz';

  @override
  String get changeKeyInProgress => 'Zmienianie klucza…';

  @override
  String get changeKeyInfo =>
      'Po zmianie bazę będzie można otworzyć tylko nowym kluczem.';

  @override
  String get changeKeyDone => 'Zmieniono klucz główny.';

  @override
  String get exportTitle => 'Eksportuj kopię';

  @override
  String exportDone(String name) {
    return 'Wyeksportowano zaszyfrowaną kopię: $name';
  }

  @override
  String get entryEditTotpSetup => 'Skonfiguruj TOTP';

  @override
  String get entryEditTotpUri => 'Adres URI otpauth://';

  @override
  String get entryEditTotpHint =>
      'Wklej adres otpauth:// podany przez usługę (często obok kodu QR). Zastąpi on ustawienia TOTP wpisu.';

  @override
  String get entryEditTotpInvalid => 'Nieprawidłowy adres URI otpauth://.';

  @override
  String get entryEditTotpApply => 'Zastosuj';

  @override
  String get generatorSaveProfile => 'Zapisz jako profil';

  @override
  String get generatorRemoveProfile => 'Usuń profil';

  @override
  String get generatorProfileName => 'Nazwa profilu';

  @override
  String get generatorProfileReserved =>
      'Ta nazwa należy do wbudowanego profilu.';

  @override
  String get fileSelectNotPersistent =>
      'Plik jest dostępny tylko wtedy, gdy aplikacja jest otwarta. Później trzeba będzie wybrać go ponownie.';

  @override
  String get deviceBlockedTitle => 'Urządzenie nie jest bezpieczne';

  @override
  String get deviceBlockedBody =>
      'Z KeePassMobile nie można korzystać na urządzeniach z dostępem root, po jailbreaku lub z niebezpieczną konfiguracją. Ze względu na ochronę baz danych aplikacja pozostaje zablokowana.';

  @override
  String get entryIcon => 'Ikona';

  @override
  String get entryEditChooseIcon => 'Wybierz ikonę';

  @override
  String entryEditIconNumber(int number) {
    return 'Ikona $number';
  }

  @override
  String get entryExpires => 'Wygasa';

  @override
  String entryExpiresOn(String date) {
    return 'Wygasa $date';
  }

  @override
  String entryExpiredOn(String date) {
    return 'Wygasł $date';
  }

  @override
  String get entryEditExpiryDate => 'Data ważności';

  @override
  String get entryTags => 'Tagi';

  @override
  String get entryEditTagsHint => 'Oddziel przecinkiem lub średnikiem';

  @override
  String get entryHistory => 'Historia';

  @override
  String entryHistoryVersion(String date) {
    return 'Wersja z $date';
  }

  @override
  String entryHistoryReadOnly(String version) {
    return '$version, tylko do odczytu.';
  }

  @override
  String get entryHistoryRestore => 'Przywróć';

  @override
  String get entryHistoryDelete => 'Usuń wersję';

  @override
  String get entryHistoryRestoreConfirm =>
      'Przywrócić tę wersję? Bieżąca wersja pozostanie w historii.';

  @override
  String get entryHistoryDeleteConfirm =>
      'Usunąć tę wersję z historii? Tej czynności nie można cofnąć.';

  @override
  String get entryHistoryUndated => 'Wersja bez daty';

  @override
  String get close => 'Zamknij';

  @override
  String get entryAttachments => 'Załączniki';

  @override
  String get entryEditAttachmentAdd => 'Dodaj załącznik';

  @override
  String get entryEditAttachmentRemove => 'Usuń załącznik';

  @override
  String get entryEditAttachmentUnreadable =>
      'Nie udało się odczytać wybranego pliku.';

  @override
  String entryEditAttachmentTooLarge(String size) {
    return 'Plik przekracza maksymalny rozmiar ($size).';
  }

  @override
  String get entryEditAttachmentExistsTitle => 'Załącznik już istnieje';

  @override
  String entryEditAttachmentExists(String name) {
    return 'Ten wpis zawiera już załącznik o nazwie „$name”. Zastąpić go czy zachować oba?';
  }

  @override
  String get entryEditAttachmentReplace => 'Zastąp';

  @override
  String get entryEditAttachmentRename => 'Zachowaj oba';

  @override
  String get entryAttachmentNoPreview => 'Brak podglądu dla tego typu pliku.';

  @override
  String entryAttachmentSave(String name) {
    return 'Zapisz $name';
  }

  @override
  String entryAttachmentSaveWarning(String name) {
    return 'Plik „$name” zostanie zapisany bez szyfrowania bazy danych. Każdy, kto ma dostęp do pliku, będzie mógł go odczytać. Kontynuować?';
  }

  @override
  String get entryAttachmentSaveConfirm => 'Zapisz';

  @override
  String entryAttachmentSaved(String name) {
    return 'Zapisano załącznik: $name';
  }

  @override
  String get entryAttachmentSaveFailed => 'Nie udało się zapisać załącznika.';

  @override
  String get entryUrlOpen => 'Otwórz w przeglądarce';

  @override
  String get entryUrlNotSupported =>
      'Można otwierać tylko adresy http i https.';

  @override
  String get entryUrlNoApp => 'Żadna aplikacja nie może otworzyć tego adresu.';

  @override
  String get unlockBiometric => 'Odblokuj biometrycznie';

  @override
  String get biometricPromptTitle => 'Odblokuj bazę danych';

  @override
  String get biometricPromptCancel => 'Użyj hasła';

  @override
  String get biometricEnableTitle => 'Włącz odblokowywanie biometryczne';

  @override
  String get biometricUpdateTitle => 'Zaktualizuj odblokowywanie biometryczne';

  @override
  String get errorBiometricUnavailable =>
      'Biometria jest niedostępna. Zarejestruj odcisk palca lub twarz i ustaw blokadę ekranu urządzenia.';

  @override
  String get errorBiometricFailed =>
      'Nie udało się odblokować biometrycznie. Użyj hasła.';

  @override
  String get errorBiometricInvalidated =>
      'Dane biometryczne urządzenia uległy zmianie, więc wyłączono odblokowywanie biometryczne. Odblokuj bazę hasłem i włącz tę opcję ponownie w ustawieniach bazy.';

  @override
  String get errorBiometricStale =>
      'Bazę zmieniono w innym miejscu lub zmienił się jej klucz. Odblokuj ją hasłem, aby zaktualizować odblokowywanie biometryczne.';

  @override
  String get dbSettingsBiometric => 'Odblokowywanie biometryczne';

  @override
  String get dbSettingsBiometricInfo =>
      'Otwieraj bazę odciskiem palca lub za pomocą rozpoznawania twarzy. Na urządzeniu jest przechowywany tylko wyprowadzony klucz, chroniony biometrycznie.';

  @override
  String get dbSettingsKdfLocked =>
      'Przy odblokowywaniu biometrycznym parametry wyprowadzania klucza są stałe. Aby je zmienić, wyłącz odblokowywanie biometryczne, zablokuj bazę i otwórz ją ponownie hasłem.';

  @override
  String get errorSaveKdfLocked =>
      'W tej sesji nie można zmienić parametrów wyprowadzania klucza. Otwórz bazę hasłem.';

  @override
  String get changeKeyDoneBiometricOff =>
      'Zmieniono klucz główny. Odblokowywanie biometryczne zostało wyłączone. Włącz je ponownie w ustawieniach bazy.';

  @override
  String get biometricOfferTitle => 'Odblokowywanie biometryczne';

  @override
  String get biometricOfferBody =>
      'Otwierać tę bazę odciskiem palca lub za pomocą rozpoznawania twarzy? Wyprowadzony klucz pozostanie na urządzeniu pod ochroną biometryczną. Wybierz „Nigdy”, aby nie wyświetlać tej propozycji dla tej bazy. Opcję możesz włączyć w sekcji Ustawienia → Ustawienia bazy danych.';

  @override
  String get biometricOfferEnable => 'Włącz';

  @override
  String get biometricOfferNever => 'Nigdy';

  @override
  String get biometricOfferEnabled => 'Włączono odblokowywanie biometryczne.';

  @override
  String get externalChangeTitle => 'Plik zmieniony w innym miejscu';

  @override
  String externalChangeBody(String name) {
    return 'Od chwili otwarcia plik „$name” został zmieniony przez inną aplikację lub urządzenie. „Synchronizuj” połączy obie wersje. „Nadpisz” zastąpi plik bieżącą wersją, co spowoduje utratę zmian zewnętrznych.';
  }

  @override
  String get externalChangeSynchronize => 'Synchronizuj';

  @override
  String get externalChangeOverwrite => 'Nadpisz';

  @override
  String get externalChangeCancel => 'Anuluj';

  @override
  String get errorSaveExternalCanceled =>
      'Anulowano zapis, ponieważ plik został zmieniony w innym miejscu. Twoje zmiany nie zostały zapisane.';

  @override
  String get errorSyncKeyMismatch =>
      'Nie można zsynchronizować. Plik zmieniony w innym miejscu ma inny klucz główny. Nic nie zapisano.';

  @override
  String get errorSyncNeedsPassword =>
      'Synchronizacja wymaga hasła. Zablokuj bazę i otwórz ją ponownie hasłem głównym. Nic nie zapisano.';

  @override
  String get errorSyncDifferentDatabase =>
      'Nie można zsynchronizować. Plik został zastąpiony inną bazą danych. Nic nie zapisano.';

  @override
  String get syncNow => 'Synchronizuj teraz';

  @override
  String get syncInProgress => 'Synchronizowanie…';

  @override
  String get syncUnchanged =>
      'Plik się nie zmienił. Nie ma czego synchronizować.';

  @override
  String get syncDone =>
      'Baza danych została zsynchronizowana ze zmianami zewnętrznymi.';

  @override
  String get remoteServerSftp => 'SFTP';

  @override
  String get remoteAddressHintSftp => 'sftp://serwer:22/folder/';

  @override
  String get sshUseKey => 'Użyj prywatnego klucza SSH';

  @override
  String get sshPrivateKey => 'Klucz prywatny OpenSSH';

  @override
  String get sshChooseKey => 'Wybierz plik klucza prywatnego';

  @override
  String get sshPassphrase => 'Fraza hasłowa klucza prywatnego';

  @override
  String get sshHostTitle => 'Zweryfikuj serwer SSH';

  @override
  String sshHostBody(String server) {
    return 'Pierwsze połączenie z $server. Przed zaakceptowaniem porównaj ten odcisk z podanym przez administratora serwera.';
  }

  @override
  String get errorSshHostChanged =>
      'Klucz SSH serwera uległ zmianie. Połączenie zablokowano. Potwierdź tożsamość serwera u administratora.';

  @override
  String get errorSshKey =>
      'Nieprawidłowy klucz prywatny lub błędna fraza hasłowa.';

  @override
  String get errorSftp =>
      'Operacja SFTP nie powiodła się. Sprawdź uprawnienia i obsługę zmiany nazw plików na serwerze.';

  @override
  String get errorRemoteConflict =>
      'Plik na serwerze zmienił się podczas zapisu. Nic nie zapisano na serwerze. Zsynchronizuj bazę i spróbuj ponownie.';

  @override
  String get settingsRemoteCache => 'Lokalna pamięć podręczna zdalnych baz';

  @override
  String get settingsRemoteCacheHint =>
      'Zachowuje zaszyfrowaną kopię KDBX wyłączoną z kopii zapasowych. Wyłączenie tej opcji nie usuwa zmian oczekujących na wysłanie.';

  @override
  String get settingsRemoteCacheClear => 'Usuń zsynchronizowane kopie lokalne';

  @override
  String get settingsRemoteCacheClearConfirm =>
      'Zmiany oczekujące na wysłanie zostaną zachowane. Do odtworzenia kopii lokalnych będzie potrzebne połączenie z serwerem.';

  @override
  String get settingsRemoteCacheClearDone =>
      'Zakończono czyszczenie zsynchronizowanych kopii.';

  @override
  String get settingsRemoteCacheClearIncomplete =>
      'Nie udało się zweryfikować niektórych kopii lub zmieniły się one podczas czyszczenia.';

  @override
  String get cacheOffline =>
      'Brak połączenia. Używana jest zaszyfrowana kopia lokalna.';

  @override
  String get cachePending =>
      'Zmiany zapisano na tym urządzeniu. Oczekują na wysłanie na serwer.';

  @override
  String get cacheUnavailable =>
      'Lokalna pamięć podręczna jest niedostępna. Kopia offline może nie być dostępna.';

  @override
  String get cacheChanged =>
      'Kopię lokalną zmieniono w innej sesji. Przed synchronizacją otwórz bazę ponownie. Nie nadpisano żadnej kopii.';

  @override
  String get unlockFromCache =>
      'Otwórz lokalną kopię bez łączenia się z serwerem';

  @override
  String get cacheSyncFailed =>
      'Synchronizacja nie powiodła się. Zachowano kopię lokalną.';

  @override
  String get unlockChooseAgain => 'Wybierz plik ponownie';

  @override
  String get groupCreate => 'Nowa grupa';

  @override
  String get groupEdit => 'Edytuj grupę';

  @override
  String get iconImport => 'Importuj obraz';

  @override
  String get iconCustom => 'Własna ikona';

  @override
  String get databasesClose => 'Zamknij bazę';

  @override
  String get databasesMove => 'Przenieś do innej bazy';

  @override
  String get databasesMoveIncomplete =>
      'Zapisano kopię, ale nie udało się usunąć oryginału.';

  @override
  String get databasesCopy => 'Kopiuj do innej bazy';

  @override
  String get linkedDatabaseFailure =>
      'Nie udało się otworzyć powiązanej bazy. Jeśli znajduje się na serwerze, najpierw otwórz ją ręcznie i zapisz dane logowania.';

  @override
  String get linkedDatabaseAdd => 'Dodaj powiązaną bazę';

  @override
  String get linkedDatabaseAddHint =>
      'Łączy inną otwartą bazę z bieżącą, aby obie odblokowywały się razem.';

  @override
  String get linkedDatabasePassword =>
      'Hasło powiązanej bazy (przechowywane w tej bazie)';

  @override
  String get linkedDatabaseDeviceWarning =>
      'To powiązanie zawiera reguły dotyczące konkretnego urządzenia. Jeśli zezwolisz na dostęp, powiązanie będzie działać na tym urządzeniu.';

  @override
  String get linkedDatabaseTitle => 'Otworzyć powiązaną bazę?';

  @override
  String linkedDatabaseBody(String database, String keyFile) {
    return 'Zezwolić na dostęp do $database? Plik klucza: $keyFile. Zgoda zostanie zapamiętana dla tego powiązania.';
  }

  @override
  String get linkedDatabaseAllow => 'Zezwól';

  @override
  String get databasesTitle => 'Otwarte bazy';

  @override
  String get databasesOpenAnother => 'Otwórz inną bazę';

  @override
  String get searchGoToGroup => 'Przejdź do grupy';

  @override
  String get groupName => 'Nazwa grupy';

  @override
  String get groupNameRequired => 'Podaj nazwę grupy.';

  @override
  String get groupDelete => 'Usuń grupę';

  @override
  String get groupDeleteToBin =>
      'Przenieść tę grupę wraz z całą zawartością do kosza?';

  @override
  String get groupDeletePermanent =>
      'Trwale usunąć tę grupę wraz z całą zawartością? Tej czynności nie można cofnąć.';

  @override
  String get itemMoveTitle => 'Przenieś';

  @override
  String get itemNoDestination => 'Brak dostępnej grupy docelowej.';

  @override
  String get itemRestore => 'Przywróć';

  @override
  String get itemDuplicate => 'Powiel';

  @override
  String get itemDuplicateSuffix => 'kopia';

  @override
  String get errorItemOperation =>
      'Ta operacja jest niedozwolona dla tego elementu lub grupy docelowej.';

  @override
  String get errorFieldReference =>
      'Nie udało się rozpoznać odwołania do pola.';

  @override
  String get searchOptions => 'Opcje wyszukiwania';

  @override
  String get searchFieldTitle => 'Tytuł';

  @override
  String get searchFieldUserName => 'Nazwa użytkownika';

  @override
  String get searchFieldUrl => 'URL';

  @override
  String get searchFieldPassword => 'Hasło';

  @override
  String get searchFieldNotes => 'Notatki';

  @override
  String get searchFieldOther => 'Inne pola';

  @override
  String get searchFieldTags => 'Tagi';

  @override
  String get searchFieldGroup => 'Nazwa grupy';

  @override
  String get searchCaseSensitive => 'Rozróżniaj wielkość liter';

  @override
  String get searchExcludeExpired => 'Pomiń wygasłe wpisy';

  @override
  String get searchRegex => 'Wyrażenie regularne';

  @override
  String get searchRegexError =>
      'Nieprawidłowe wyrażenie lub przekroczony czas wyszukiwania.';

  @override
  String get searchRegexSubmit =>
      'Uruchom wyszukiwanie, aby zastosować wyrażenie.';

  @override
  String get autofillSaveTitle => 'Zapisz dane logowania';

  @override
  String get autofillSaveDescription =>
      'Sprawdź te dane przed utworzeniem wpisu.';

  @override
  String get autofillSaveTarget => 'Witryna lub aplikacja';

  @override
  String get autofillSaveUser => 'Nazwa użytkownika';

  @override
  String get autofillSaveDatabase => 'Baza danych';

  @override
  String get autofillSavePassword => 'Hasło';

  @override
  String get autofillSaveConfirm => 'Utwórz wpis';

  @override
  String get autofillSaveRetry =>
      'Aby spróbować ponownie, zamknij ten ekran i ponownie prześlij formularz logowania.';

  @override
  String get groupAddTitle => 'Dodaj';

  @override
  String get templatesInstall => 'Dodaj domyślne szablony';

  @override
  String get templatesInstallHint =>
      'Tworzy grupę Szablony z przykładami dla kart, sieci Wi-Fi i dokumentów tożsamości.';

  @override
  String get templateShowAllFields => 'Pokaż wszystkie pola';

  @override
  String get templatesInstallConfirm =>
      'Dodać do bazy brakujące szablony domyślne?';

  @override
  String get templatesInstallSuccess =>
      'Domyślne szablony są gotowe do użycia.';

  @override
  String get templateGroup => 'Szablony';

  @override
  String get templateIdCard => 'Dowód osobisty';

  @override
  String get templateWlan => 'Sieć bezprzewodowa';

  @override
  String get templateNote => 'Bezpieczna notatka';

  @override
  String get templateCreditCard => 'Karta kredytowa';

  @override
  String get templateMembership => 'Członkostwo';

  @override
  String get templateNumber => 'Numer';

  @override
  String get templateName => 'Nazwa';

  @override
  String get templatePlace => 'Miejsce wydania';

  @override
  String get templateIssueDate => 'Data wydania';

  @override
  String get templateHolder => 'Posiadacz karty';

  @override
  String get entryTemplateEmpty => 'Nowy wpis';

  @override
  String get entryMoreTemplates => 'Więcej szablonów...';

  @override
  String get settingsExpireTan => 'Oznaczaj wpisy TAN jako wygasłe po otwarciu';

  @override
  String get settingsExpireTanHint =>
      'Oznacza TAN jako użyty po otwarciu jego szczegółów.';

  @override
  String get entryEditTotpScan => 'Zeskanuj kod QR';

  @override
  String get entryEditTotpScanError =>
      'Aparat jest niedostępny. Sprawdź uprawnienia i spróbuj ponownie.';

  @override
  String get entryColor => 'Kolor';

  @override
  String get entryColorNone => 'Brak';

  @override
  String entryColorIndicator(String color) {
    return 'Kolor: $color';
  }

  @override
  String get entryColorRed => 'Czerwony';

  @override
  String get entryColorOrange => 'Pomarańczowy';

  @override
  String get entryColorYellow => 'Żółty';

  @override
  String get entryColorGreen => 'Zielony';

  @override
  String get entryColorTeal => 'Morski';

  @override
  String get entryColorBlue => 'Niebieski';

  @override
  String get entryColorPurple => 'Fioletowy';

  @override
  String get entryColorPink => 'Różowy';

  @override
  String get entryColorBrown => 'Brązowy';

  @override
  String get entryColorGray => 'Szary';

  @override
  String get settingsLockInBackground => 'Blokuj w tle';

  @override
  String get settingsLockInBackgroundHint =>
      'Blokuje bazę po przejściu do innej aplikacji. Nie dotyczy czynności systemowych rozpoczętych przez aplikację.';

  @override
  String get generatorSaveAsEntry => 'Zapisz jako nowy wpis';

  @override
  String get generatorChooseGroup => 'Wybierz grupę docelową';

  @override
  String get checkAllGood => 'Wszystko w porządku';

  @override
  String get checkImprove => 'Można poprawić';

  @override
  String get checkAttention => 'Wymaga uwagi';

  @override
  String get checkEmpty => 'Brak haseł do analizy';

  @override
  String checkSummary(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Przeanalizowano: $count hasła',
      many: 'Przeanalizowano: $count haseł',
      few: 'Przeanalizowano: $count hasła',
      one: 'Przeanalizowano: $count hasło',
    );
    return '$_temp0. Sprawdzanie odbywa się na urządzeniu, wyłącznie w pamięci operacyjnej.';
  }

  @override
  String get checkDuplicates => 'Powtarzające się';

  @override
  String get checkWeak => 'Słabe';

  @override
  String get checkOtherProtected => 'Inne pola chronione';

  @override
  String checkExclusions(String references) {
    return 'Pomijane są wpisy w koszu, szablony, puste pola, kody TOTP i odwołania $references.';
  }

  @override
  String checkSharedCount(int count) {
    return 'Wpisy z tą wartością: $count';
  }

  @override
  String get checkVeryWeak => 'Bardzo słabe';

  @override
  String get checkWeakLevel => 'Słabe';

  @override
  String get checkTooShort => 'Za krótkie';

  @override
  String get checkDigitsOnly => 'Same cyfry';

  @override
  String get checkLowVariety => 'Mała różnorodność lub powtórzenia';

  @override
  String get checkCommonPattern => 'Popularny wzorzec lub słowo';

  @override
  String get checkLimitedComplexity => 'Niska złożoność';

  @override
  String get checkProtectedExplanation =>
      'Usługi często narzucają długość lub format liczbowy kodów PIN, CVV i kodów dodatkowych. Zmieniaj je tylko tam, gdzie dozwolone są dłuższe lub unikatowe wartości.';

  @override
  String get checkReused => 'Wartość użyta wielokrotnie';

  @override
  String get changeKeyCurrentPassword => 'Obecne hasło główne';

  @override
  String get changeKeyCurrentRequired => 'Podaj obecne hasło.';

  @override
  String get changeKeyWrongCurrentPassword =>
      'Obecne hasło jest nieprawidłowe.';

  @override
  String get autofillNoFillableFields =>
      'Ten wpis nie zawiera wartości dla pól wymaganych przez aplikację lub witrynę. Dodaj nazwę użytkownika lub hasło i spróbuj ponownie.';

  @override
  String get dialogSaveUnencryptedTitle => 'Zapisz bez szyfrowania';

  @override
  String get dialogRestoreVersionTitle => 'Przywróć wersję';

  @override
  String get dialogDeleteVersionTitle => 'Usuń wersję';

  @override
  String get dialogDiscardBody =>
      'Jeśli wyjdziesz bez zapisywania, utracisz zmiany.';

  @override
  String get dialogGroupBody => 'Wybierz nazwę i ikonę grupy.';

  @override
  String get dialogLinkedDatabaseBody =>
      'Wybierz bazę do powiązania i podaj jej hasło.';

  @override
  String get dialogRemoteCredentialsBody =>
      'Podaj dane logowania, aby połączyć się z serwerem.';

  @override
  String get dialogProfileBody =>
      'Wybierz nazwę, pod którą chcesz zapisać te opcje.';

  @override
  String get dialogFill => 'Wypełnij';

  @override
  String get dialogAdd => 'Dodaj';

  @override
  String get iconImportTooLarge =>
      'Obraz źródłowy przekracza limit 15 MB. Wybierz mniejszy plik.';

  @override
  String get iconImportUnsupported =>
      'Nie można odczytać pliku jako obrazu rastrowego. Wybierz plik PNG, JPEG lub WebP.';

  @override
  String get iconImportReadError =>
      'Nie udało się odczytać pliku. Może być niedostępny lub dostawca pliku mógł odmówić dostępu. Wybierz plik ponownie.';

  @override
  String get iconImportOutputError =>
      'Nie udało się utworzyć ikony PNG (96 × 96, maksymalnie 1 MB). Spróbuj użyć innego obrazu.';

  @override
  String get iconCropTitle => 'Przytnij ikonę';

  @override
  String get iconCropBody =>
      'Przesuń i przeskaluj obraz, aby wybrać kwadratowy obszar ikony.';

  @override
  String get iconCropConfirm => 'Użyj przycięcia';

  @override
  String get iconCropZoomIn => 'Powiększ';

  @override
  String get iconCropZoomOut => 'Pomniejsz';

  @override
  String get generatorCombined => 'Łączone';

  @override
  String get generatorSuffix => 'Losowy przyrostek';

  @override
  String get generatorAdvanced => 'Opcje zaawansowane';

  @override
  String get generatorStrengthLow => 'Niska entropia';

  @override
  String get generatorStrengthMedium => 'Średnia entropia';

  @override
  String get generatorStrengthHigh => 'Wysoka entropia';

  @override
  String get generatorProfileSimple => '12 znaków: litery i cyfry';

  @override
  String get generatorProfileSpecial => '12 znaków z symbolami i nawiasami';

  @override
  String get generatorProfileLong => '64 znaki ze wszystkich grup';

  @override
  String get generatorProfileWords => '7 słów EFF małymi literami';

  @override
  String get generatorProfileCombined => '5 słów od wielkiej litery + 2 znaki';

  @override
  String get generatorRequiredCharacters => 'Wymagane znaki';

  @override
  String get generatorRequiredCharactersHint =>
      'Każdy podany znak zostanie uwzględniony, nawet jeśli przypomina inny.';

  @override
  String get generatorCustomSeparator => 'Własny separator';

  @override
  String get recycleBinEmpty => 'Opróżnij kosz';

  @override
  String get recycleBinEmptyDescription =>
      'Wszystkie wpisy i podgrupy w koszu zostaną trwale usunięte. Tej czynności nie można cofnąć.';

  @override
  String get recycleBinEmptyConfirm => 'Opróżnij';

  @override
  String get errorSaveRecovery =>
      'Oryginalny plik może być niekompletny lub uszkodzony. Przed zamknięciem wyeksportuj sprawdzoną zaszyfrowaną kopię. W Androidzie prywatna kopia odzyskiwania jest zachowywana do zweryfikowania zapisu.';
}
