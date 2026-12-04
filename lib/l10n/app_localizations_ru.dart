// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Russian (`ru`).
class AppLocalizationsRu extends AppLocalizations {
  AppLocalizationsRu([String locale = 'ru']) : super(locale);

  @override
  String get templatesEmpty =>
      'Шаблонов нет. Создайте шаблон с помощью + или добавьте стандартные шаблоны в настройках.';

  @override
  String get generateKeyFile => 'Создать файл ключа';

  @override
  String get errorCreateKeyFile =>
      'Не удалось сохранить и проверить файл ключа.';

  @override
  String get settingsLanguage => 'Язык';

  @override
  String get settingsLanguageSystem => 'Системный';

  @override
  String get appTitle => 'KeePassMobile';

  @override
  String get navigationHome => 'Главная';

  @override
  String get navigationGenerate => 'Генератор';

  @override
  String get navigationCheck => 'Проверка';

  @override
  String get demoDatabaseSubtitle => 'Демонстрационная база · Пароль: demo1234';

  @override
  String get demoDatabasePassword => 'Пароль для примера: demo1234';

  @override
  String get demoDatabaseRemoveTitle => 'Удалить демонстрационную базу';

  @override
  String get demoDatabaseRemoveMessage =>
      'Удалить демонстрационную базу данных? Восстановить её будет невозможно.';

  @override
  String get demoDatabaseRemoveWithRecents =>
      'Если отключить параметр «Запоминать недавние файлы», демонстрационная база также будет безвозвратно удалена. Продолжить?';

  @override
  String get demoDatabaseRemoveConfirm => 'Подтвердить';

  @override
  String get fileSelectTitle => 'Открыть базу данных';

  @override
  String get fileSelectOpenMenu => 'Действия с базой данных';

  @override
  String get fileSelectOpenFile => 'Открыть файл';

  @override
  String get fileSelectNewDatabase => 'Новая база';

  @override
  String get fileSelectRecentFiles => 'Недавние файлы';

  @override
  String get fileSelectNoRecent =>
      'Недавних файлов нет. Для начала откройте базу KeePass (.kdbx).';

  @override
  String get fileSelectRemove => 'Убрать из недавних файлов';

  @override
  String get remoteOpenTitle => 'Открыть с сервера';

  @override
  String get remoteServerType => 'Тип сервера';

  @override
  String get remoteServerWebDav => 'WebDAV';

  @override
  String get remoteServerNextcloud => 'Nextcloud';

  @override
  String get remoteServerOwnCloud => 'ownCloud';

  @override
  String get remoteAddress => 'Адрес';

  @override
  String get remoteAddressHintWebDav => 'https://server/folder/';

  @override
  String get remoteAddressHintCloud => 'https://server';

  @override
  String get remoteUserName => 'Имя пользователя';

  @override
  String get remotePassword => 'Пароль';

  @override
  String get remoteRemember => 'Запомнить учётные данные';

  @override
  String get remoteRememberHint =>
      'Данные сохраняются в защищённом хранилище устройства. Иначе их придётся вводить при каждом открытии файла.';

  @override
  String get remoteConnect => 'Подключиться';

  @override
  String get remoteUp => 'Родительская папка';

  @override
  String get remoteEmptyFolder => 'Папка пуста';

  @override
  String get remoteCancel => 'Отмена';

  @override
  String get remoteSignIn => 'Войти';

  @override
  String remoteCredentialsTitle(String server) {
    return 'Вход на сервер $server';
  }

  @override
  String get remoteCredentialsFailed =>
      'Сервер отклонил имя пользователя или пароль.';

  @override
  String get remoteCertificateTitle => 'Неизвестный сертификат';

  @override
  String remoteCertificateBody(String server) {
    return 'Система не распознаёт сертификат сервера $server. Примите его, только если этот отпечаток SHA-256 совпадает с отпечатком вашего сервера:';
  }

  @override
  String get remoteCertificateAccept => 'Принять';

  @override
  String get errorRemoteAuth => 'Сервер отклонил имя пользователя или пароль.';

  @override
  String get errorRemoteUnreachable =>
      'Сервер недоступен. Проверьте соединение и адрес.';

  @override
  String get errorRemoteNotFound => 'Файл или папка не найдены на сервере.';

  @override
  String errorRemoteServer(int status) {
    return 'Сервер вернул ошибку ($status).';
  }

  @override
  String get errorRemoteInsecure =>
      'Используйте адрес https:// для шифрования соединения.';

  @override
  String get errorRemoteCanceled => 'Доступ к серверу отменён.';

  @override
  String get errorRemoteAddress => 'Недопустимый адрес.';

  @override
  String get unlockPassword => 'Мастер-пароль';

  @override
  String get unlockShowPassword => 'Показать пароль';

  @override
  String get unlockHidePassword => 'Скрыть пароль';

  @override
  String get unlockKeyFile => 'Файл ключа';

  @override
  String get unlockNoKeyFile => 'Без файла ключа';

  @override
  String get unlockChooseKeyFile => 'Выбрать файл ключа';

  @override
  String get unlockRemoveKeyFile => 'Убрать файл ключа';

  @override
  String get unlockButton => 'Разблокировать';

  @override
  String get unlockInProgress => 'Разблокировка…';

  @override
  String get errorInvalidCredentials => 'Неверный пароль или файл ключа.';

  @override
  String get errorFileCorrupted =>
      'Файл повреждён или не является базой KeePass.';

  @override
  String get errorUnsupported =>
      'Формат базы данных или алгоритм не поддерживается.';

  @override
  String get errorFileTooLarge => 'Размер файла превышает 128 МиБ.';

  @override
  String get errorDatabasePayloadTooLarge =>
      'Размер базы после распаковки превышает допустимый предел.';

  @override
  String get errorDatabaseKdfTooCostly =>
      'Параметры формирования ключа требуют больше памяти или вычислений, чем поддерживается.';

  @override
  String get errorKeyFileUnavailable =>
      'Не удалось прочитать файл ключа. Выберите его ещё раз.';

  @override
  String get errorFileUnavailable =>
      'Не удалось прочитать базу данных. Откройте файл ещё раз.';

  @override
  String get errorGeneric => 'Не удалось открыть базу данных.';

  @override
  String get groupLock => 'Заблокировать базу';

  @override
  String get groupEmpty => 'Группа пуста.';

  @override
  String get entryUntitled => '(без названия)';

  @override
  String get cancel => 'Отмена';

  @override
  String get saving => 'Сохранение…';

  @override
  String get searchTitle => 'Поиск';

  @override
  String get searchHint => 'Найти записи';

  @override
  String get searchClear => 'Очистить поиск';

  @override
  String get searchNoResults => 'Записи не найдены.';

  @override
  String get favoritesTitle => 'Избранное';

  @override
  String get recentPasswordsTitle => 'Недавние пароли';

  @override
  String get settingsRecentPasswordsHint =>
      'Показывать на главной записи, из которых вы скопировали поле или одноразовый код.';

  @override
  String get settingsRecentPasswordLimit => 'Количество недавних паролей';

  @override
  String get favoritesEmpty => 'Избранных записей нет.';

  @override
  String get entryFavoriteAdd => 'Добавить в избранное';

  @override
  String get entryFavoriteRemove => 'Убрать из избранного';

  @override
  String get groupAddEntry => 'Добавить запись или группу';

  @override
  String get entryTitle => 'Название';

  @override
  String get entryUserName => 'Имя пользователя';

  @override
  String get entryPassword => 'Пароль';

  @override
  String get entryUrl => 'URL';

  @override
  String get entryOverrideUrl => 'Подмена URL';

  @override
  String get entryNotes => 'Заметки';

  @override
  String entryCopy(String field) {
    return 'Копировать поле «$field»';
  }

  @override
  String get entryShow => 'Показать';

  @override
  String get entryHide => 'Скрыть';

  @override
  String get entryHiddenValue => 'Значение скрыто';

  @override
  String entryCopied(int seconds) {
    String _temp0 = intl.Intl.pluralLogic(
      seconds,
      locale: localeName,
      other: 'Скопировано. Буфер обмена будет очищен через $seconds секунды.',
      many: 'Скопировано. Буфер обмена будет очищен через $seconds секунд.',
      few: 'Скопировано. Буфер обмена будет очищен через $seconds секунды.',
      one: 'Скопировано. Буфер обмена будет очищен через $seconds секунду.',
    );
    return '$_temp0';
  }

  @override
  String get entryEdit => 'Изменить';

  @override
  String get entryDelete => 'Удалить';

  @override
  String itemsSelected(int count) {
    return 'Выбрано: $count';
  }

  @override
  String get itemsSelectAll => 'Выбрать всё';

  @override
  String get itemsSelectAllShort => 'Все';

  @override
  String get itemsDeleteRecycle =>
      'Переместить выбранные элементы и их содержимое в корзину?';

  @override
  String get itemsDeletePermanent =>
      'Удалить выбранные элементы и их содержимое навсегда? Это действие нельзя отменить.';

  @override
  String get entryDeleteConfirmRecycle =>
      'Удалить запись? Она будет перемещена в корзину.';

  @override
  String get entryDeleteConfirmPermanent =>
      'Удалить запись навсегда? Это действие нельзя отменить.';

  @override
  String get entryEditTitleNew => 'Новая запись';

  @override
  String get entryEditTitle => 'Изменить запись';

  @override
  String get entryEditSave => 'Сохранить';

  @override
  String get entryEditAddField => 'Добавить поле';

  @override
  String get entryEditFieldName => 'Имя поля';

  @override
  String get entryEditFieldValue => 'Значение';

  @override
  String get entryEditFieldProtected => 'Защищено';

  @override
  String get entryEditRemoveField => 'Удалить поле';

  @override
  String get entryEditFieldNameRequired => 'Введите имя';

  @override
  String get entryEditFieldNameDuplicate => 'Это имя уже используется';

  @override
  String get entryEditFieldNameReserved =>
      'Это имя зарезервировано для стандартного поля';

  @override
  String get entryEditDiscardTitle => 'Отменить изменения?';

  @override
  String get entryEditDiscard => 'Отменить изменения';

  @override
  String get entryEditKeepEditing => 'Остаться';

  @override
  String get errorSaveUnavailable =>
      'Файл больше недоступен. Изменения не сохранены.';

  @override
  String get errorSaveFailed => 'Не удалось сохранить изменения.';

  @override
  String get errorSaveBusy => 'Сохранение уже выполняется.';

  @override
  String get errorSaveLocked => 'База данных заблокирована.';

  @override
  String get entryEditGenerate => 'Создать пароль';

  @override
  String get entryTotp => 'TOTP';

  @override
  String entryTotpRemaining(int seconds) {
    return '$seconds с';
  }

  @override
  String get entryTotpInvalid => 'Неверные настройки TOTP.';

  @override
  String get generatorTitle => 'Генератор паролей';

  @override
  String get generatorUse => 'Использовать';

  @override
  String get generatorRegenerate => 'Создать ещё раз';

  @override
  String generatorEntropy(int bits) {
    return 'Энтропия: $bits бит';
  }

  @override
  String get generatorInvalid =>
      'Выберите хотя бы один тип символов или укажите количество слов.';

  @override
  String get generatorNoValue => 'Создать новый пароль';

  @override
  String get generatorProfile => 'Профиль';

  @override
  String get generatorProfileCustom => 'Свой вариант';

  @override
  String get generatorCharacters => 'Символы';

  @override
  String get generatorLength => 'Длина';

  @override
  String get generatorUpperCase => 'Заглавные (A-Z)';

  @override
  String get generatorLowerCase => 'Строчные (a-z)';

  @override
  String get generatorDigits => 'Цифры (0-9)';

  @override
  String get generatorMinus => 'Дефис (-)';

  @override
  String get generatorUnderline => 'Подчёркивание (_)';

  @override
  String get generatorSpace => 'Пробел';

  @override
  String get generatorSpecials => 'Спецсимволы';

  @override
  String get generatorSpecialsExtended => 'Доп. спецсимволы';

  @override
  String generatorBrackets(String chars) {
    return 'Скобки ($chars)';
  }

  @override
  String generatorExcludeLookAlike(String chars) {
    return 'Исключать похожие символы ($chars)';
  }

  @override
  String get generatorAtLeastOne => 'Не менее одного символа из каждой группы';

  @override
  String get generatorPassphrase => 'Парольная фраза';

  @override
  String get generatorWordCount => 'Количество слов';

  @override
  String get generatorSeparator => 'Разделитель';

  @override
  String get generatorCaseLower => 'строчные';

  @override
  String get generatorCaseUpper => 'ЗАГЛАВНЫЕ';

  @override
  String get generatorCasePascal => 'С заглавной';

  @override
  String get settingsTitle => 'Настройки';

  @override
  String get settingsDatabase => 'База данных';

  @override
  String get settingsSecurity => 'Безопасность';

  @override
  String get settingsDisplay => 'Оформление';

  @override
  String get settingsFiles => 'Файлы';

  @override
  String get settingsSourceCode => 'Исходный код';

  @override
  String get settingsSourceCodeHost => 'GitHub';

  @override
  String get settingsPrivacyPolicy => 'Политика конфиденциальности';

  @override
  String get settingsAbout => 'О приложении';

  @override
  String get settingsAppVersion => 'Версия приложения';

  @override
  String get settingsClipboardTimeout => 'Очищать буфер обмена через';

  @override
  String get settingsLockTimeout => 'Блокировать при бездействии через';

  @override
  String get settingsLockNever => 'Никогда';

  @override
  String settingsSeconds(int seconds) {
    String _temp0 = intl.Intl.pluralLogic(
      seconds,
      locale: localeName,
      other: '$seconds секунды',
      many: '$seconds секунд',
      few: '$seconds секунды',
      one: '$seconds секунда',
    );
    return '$_temp0';
  }

  @override
  String settingsMinutes(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes минуты',
      many: '$minutes минут',
      few: '$minutes минуты',
      one: '$minutes минута',
    );
    return '$_temp0';
  }

  @override
  String get settingsLockOnScreenOff => 'Блокировать при выключении экрана';

  @override
  String get settingsLockOnScreenOffHint =>
      'В iOS база блокируется вместе с устройством, только если задан код-пароль.';

  @override
  String get settingsSecureScreen => 'Защита экрана';

  @override
  String get screenProtectionWarning =>
      'Не удалось включить защиту экрана. Если продолжить, содержимое базы может попасть на снимки или в записи экрана.';

  @override
  String get screenProtectionContinue => 'Продолжить, приняв риск';

  @override
  String get settingsSecureScreenHint =>
      'Блокирует снимки и запись экрана и скрывает миниатюру в списке недавних приложений.';

  @override
  String get settingsOpenNotification => 'Уведомление об открытой базе';

  @override
  String get settingsOpenNotificationHint =>
      'Пока база открыта, показывается уведомление с действием «Заблокировать».';

  @override
  String get settingsAutofill => 'Автозаполнение';

  @override
  String get settingsAutofillOn =>
      'KeePassMobile используется для автозаполнения';

  @override
  String get settingsAutofillOff =>
      'Нажмите, чтобы выбрать KeePassMobile в настройках системы';

  @override
  String get autofillChooseDatabase => 'Выберите базу данных';

  @override
  String get autofillNoRecentFiles =>
      'Недавних баз нет. Сначала откройте базу в KeePassMobile.';

  @override
  String get autofillClose => 'Закрыть';

  @override
  String get autofillPickTitle => 'Выберите запись';

  @override
  String autofillFor(String target) {
    return 'Для $target';
  }

  @override
  String get autofillMatches => 'Записи для этого приложения или сайта';

  @override
  String autofillSiteInApp(String domain, String app) {
    return '$domain в $app';
  }

  @override
  String get autofillApproximateTitle => 'Подтвердите получателя';

  @override
  String autofillApproximateBody(String entry, String target) {
    return 'Запись «$entry» найдена только по связанному домену или тексту поиска. Подставить её данные в $target?';
  }

  @override
  String autofillAppIdentityWarning(String entry, String app) {
    return 'Запись «$entry» связана с $app. Перед подстановкой данных убедитесь, что вам знакомо это установленное приложение.';
  }

  @override
  String get autofillFillAndRememberApp => 'Запомнить';

  @override
  String get autofillSaveAndRememberApp =>
      'Создать запись и запомнить приложение';

  @override
  String get autofillRememberAppSignature =>
      'При выборе «Запомнить» поля будут заполнены, а сертификат подписи приложения сохранится на устройстве для последующего автозаполнения.';

  @override
  String get autofillNoMatches =>
      'Записей не найдено. Поищите в базе данных ниже.';

  @override
  String get autofillSearchAll => 'Поиск по базе';

  @override
  String get autofillSearchHint => 'Поиск';

  @override
  String autofillDomainWarning(String app, String domain) {
    return 'Приложение $app сообщает, что показывает сайт $domain. Другое приложение может заявить то же самое, чтобы получить данные для входа на сайт. Используйте записи сайта, только если доверяете приложению.';
  }

  @override
  String get autofillUseDomainOnce => 'Использовать сайт в этот раз';

  @override
  String get autofillUseDomainAlways =>
      'Всегда использовать сайт в этом приложении';

  @override
  String get autofillRememberTitle => 'Запомнить запись?';

  @override
  String autofillRememberBody(String target, String entry, String field) {
    return 'Поля будут заполнены данными записи «$entry», а её связь с $target будет сохранена. В запись будет добавлено поле $field, затем база данных будет сохранена.';
  }

  @override
  String get autofillFillOnly => 'Только сейчас';

  @override
  String get autofillFillAndRemember => 'Запомнить';

  @override
  String get openNotificationChannel => 'Открытая база данных';

  @override
  String get openNotificationText => 'База данных открыта';

  @override
  String get openNotificationLock => 'Заблокировать';

  @override
  String get settingsMaskPassword => 'Скрывать пароли';

  @override
  String get settingsMaskTotp => 'Скрывать коды TOTP';

  @override
  String get settingsShowGroupNameInSearch =>
      'Показывать имя группы в результатах поиска';

  @override
  String get settingsShowGroupInEntry =>
      'Показывать группу в сведениях о записи';

  @override
  String get settingsListTextSize => 'Размер текста в списках';

  @override
  String get settingsSizeSmall => 'Мелкий';

  @override
  String get settingsSizeMedium => 'Средний';

  @override
  String get settingsSizeLarge => 'Крупный';

  @override
  String get entryGroup => 'Группа';

  @override
  String get entryCreated => 'Создано';

  @override
  String get entryModified => 'Изменено';

  @override
  String get settingsShowUserName => 'Показывать имя пользователя в списках';

  @override
  String get settingsTheme => 'Тема';

  @override
  String get settingsThemeSystem => 'Системная';

  @override
  String get settingsThemeLight => 'Светлая';

  @override
  String get settingsThemeDark => 'Тёмная';

  @override
  String get settingsRememberRecentFiles => 'Запоминать недавние файлы';

  @override
  String get settingsRememberKeyFile => 'Запоминать файл ключа';

  @override
  String get createDatabaseTitle => 'Новая база данных';

  @override
  String get createDatabaseConfirm => 'Подтвердите пароль';

  @override
  String get createDatabaseButton => 'Создать базу';

  @override
  String get createDatabaseInProgress => 'Создание…';

  @override
  String get createDatabaseKeyRequired =>
      'Введите пароль или выберите файл ключа.';

  @override
  String get createDatabaseMismatch => 'Пароли не совпадают.';

  @override
  String get createDatabaseInfo =>
      'База использует KDBX 4, AES-256 и Argon2id (64 МиБ). На следующем шаге выберите, куда её сохранить.';

  @override
  String get errorCreateFailed =>
      'Не удалось создать базу. Ни один файл не открыт.';

  @override
  String get groupMore => 'Другие действия';

  @override
  String get groupSort => 'Сортировка';

  @override
  String get groupSortAscending => 'По имени: А–Я';

  @override
  String get groupSortDescending => 'По имени: Я–А';

  @override
  String get groupSortDatabase => 'Порядок в базе';

  @override
  String get groupSortModification => 'По изменению: сначала новые';

  @override
  String get groupSortCreation => 'По созданию: сначала старые';

  @override
  String get dbSettingsTitle => 'Настройки базы данных';

  @override
  String get dbSettingsTemplatesGroup => 'Группа шаблонов записей';

  @override
  String get dbSettingsTemplatesNone => 'Нет';

  @override
  String get dbSettingsName => 'Имя базы данных';

  @override
  String get dbSettingsRootGroupName => 'Имя корневой группы';

  @override
  String get dbSettingsDefaultUserName => 'Имя пользователя по умолчанию';

  @override
  String get dbSettingsRecycleBin => 'Корзина';

  @override
  String get dbSettingsHistoryMaxItems => 'Количество версий в истории записи';

  @override
  String get dbSettingsHistoryMaxSize =>
      'Максимальный размер истории записи (МиБ)';

  @override
  String get dbSettingsEmptyUnlimited =>
      'Оставьте пустым для снятия ограничения';

  @override
  String dbSettingsEncryption(int version) {
    return 'Шифрование (KDBX $version)';
  }

  @override
  String get dbSettingsCipher => 'Алгоритм шифрования';

  @override
  String get dbSettingsKdf => 'Формирование ключа';

  @override
  String get dbSettingsRounds => 'Число раундов преобразования';

  @override
  String get dbSettingsMemory => 'Память (МиБ)';

  @override
  String get dbSettingsIterations => 'Итерации';

  @override
  String get dbSettingsParallelism => 'Параллелизм (потоки)';

  @override
  String get dbSettingsMeasure => 'Измерить время открытия';

  @override
  String dbSettingsMeasured(String seconds) {
    return 'Открытие на этом устройстве занимает около $seconds с.';
  }

  @override
  String dbSettingsRange(int min, int max) {
    return 'Введите значение от $min до $max.';
  }

  @override
  String get dbSettingsSaved => 'Настройки базы сохранены.';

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
  String get changeKeyTitle => 'Изменить мастер-ключ';

  @override
  String get changeKeyNewPassword => 'Новый мастер-пароль';

  @override
  String get changeKeyButton => 'Изменить ключ';

  @override
  String get changeKeyInProgress => 'Изменение ключа…';

  @override
  String get changeKeyInfo =>
      'После изменения базу можно будет открыть только с новым ключом.';

  @override
  String get changeKeyDone => 'Мастер-ключ изменён.';

  @override
  String get exportTitle => 'Экспортировать копию';

  @override
  String exportDone(String name) {
    return 'Зашифрованная копия экспортирована: $name';
  }

  @override
  String get entryEditTotpSetup => 'Настроить TOTP';

  @override
  String get entryEditTotpUri => 'URI otpauth://';

  @override
  String get entryEditTotpHint =>
      'Вставьте адрес otpauth://, предоставленный сервисом (обычно рядом с QR-кодом). Он заменит настройки TOTP записи.';

  @override
  String get entryEditTotpInvalid => 'Некорректный URI otpauth://.';

  @override
  String get entryEditTotpApply => 'Применить';

  @override
  String get generatorSaveProfile => 'Сохранить как профиль';

  @override
  String get generatorRemoveProfile => 'Удалить профиль';

  @override
  String get generatorProfileName => 'Имя профиля';

  @override
  String get generatorProfileReserved =>
      'Это имя принадлежит встроенному профилю.';

  @override
  String get fileSelectNotPersistent =>
      'Файл доступен только пока открыто приложение. Позже его потребуется выбрать снова.';

  @override
  String get deviceBlockedTitle => 'Устройство небезопасно';

  @override
  String get deviceBlockedBody =>
      'KeePassMobile нельзя использовать на устройствах с root-доступом, джейлбрейком или небезопасной конфигурацией. Для защиты баз данных приложение останется заблокированным.';

  @override
  String get entryIcon => 'Значок';

  @override
  String get entryEditChooseIcon => 'Выбрать значок';

  @override
  String entryEditIconNumber(int number) {
    return 'Значок $number';
  }

  @override
  String get entryExpires => 'Истекает';

  @override
  String entryExpiresOn(String date) {
    return 'Истекает $date';
  }

  @override
  String entryExpiredOn(String date) {
    return 'Срок истёк $date';
  }

  @override
  String get entryEditExpiryDate => 'Срок действия';

  @override
  String get entryTags => 'Метки';

  @override
  String get entryEditTagsHint => 'Разделяйте запятыми или точками с запятой';

  @override
  String get entryHistory => 'История';

  @override
  String entryHistoryVersion(String date) {
    return 'Версия от $date';
  }

  @override
  String entryHistoryReadOnly(String version) {
    return '$version, только чтение.';
  }

  @override
  String get entryHistoryRestore => 'Восстановить';

  @override
  String get entryHistoryDelete => 'Удалить версию';

  @override
  String get entryHistoryRestoreConfirm =>
      'Восстановить эту версию? Текущая версия останется в истории.';

  @override
  String get entryHistoryDeleteConfirm =>
      'Удалить эту версию из истории? Это действие нельзя отменить.';

  @override
  String get entryHistoryUndated => 'Версия без даты';

  @override
  String get close => 'Закрыть';

  @override
  String get entryAttachments => 'Вложения';

  @override
  String get entryEditAttachmentAdd => 'Добавить вложение';

  @override
  String get entryEditAttachmentRemove => 'Удалить вложение';

  @override
  String get entryEditAttachmentUnreadable =>
      'Не удалось прочитать выбранный файл.';

  @override
  String entryEditAttachmentTooLarge(String size) {
    return 'Размер файла превышает допустимый предел ($size).';
  }

  @override
  String get entryEditAttachmentExistsTitle => 'Вложение уже существует';

  @override
  String entryEditAttachmentExists(String name) {
    return 'В записи уже есть вложение «$name». Заменить его или сохранить оба?';
  }

  @override
  String get entryEditAttachmentReplace => 'Заменить';

  @override
  String get entryEditAttachmentRename => 'Сохранить оба';

  @override
  String get entryAttachmentNoPreview =>
      'Для этого типа файлов предпросмотр недоступен.';

  @override
  String entryAttachmentSave(String name) {
    return 'Сохранить $name';
  }

  @override
  String entryAttachmentSaveWarning(String name) {
    return 'Файл «$name» будет сохранён без шифрования базы данных. Любой, у кого есть доступ к файлу, сможет его прочитать. Продолжить?';
  }

  @override
  String get entryAttachmentSaveConfirm => 'Сохранить';

  @override
  String entryAttachmentSaved(String name) {
    return 'Вложение сохранено: $name';
  }

  @override
  String get entryAttachmentSaveFailed => 'Не удалось сохранить вложение.';

  @override
  String get entryUrlOpen => 'Открыть в браузере';

  @override
  String get entryUrlNotSupported =>
      'Можно открыть только адреса http и https.';

  @override
  String get entryUrlNoApp => 'Нет приложения для открытия этого адреса.';

  @override
  String get unlockBiometric => 'Разблокировать по биометрии';

  @override
  String get biometricPromptTitle => 'Разблокируйте базу';

  @override
  String get biometricPromptCancel => 'Использовать пароль';

  @override
  String get biometricEnableTitle => 'Включить разблокировку по биометрии';

  @override
  String get biometricUpdateTitle => 'Обновить разблокировку по биометрии';

  @override
  String get errorBiometricUnavailable =>
      'Биометрия недоступна. Зарегистрируйте отпечаток пальца или лицо и настройте блокировку экрана.';

  @override
  String get errorBiometricFailed =>
      'Не удалось разблокировать по биометрии. Используйте пароль.';

  @override
  String get errorBiometricInvalidated =>
      'Биометрические данные устройства изменились, поэтому биометрическая разблокировка отключена. Откройте базу по паролю и снова включите эту функцию в настройках базы.';

  @override
  String get errorBiometricStale =>
      'База изменена в другом месте или изменился её ключ. Откройте базу по паролю, чтобы обновить биометрическую разблокировку.';

  @override
  String get dbSettingsBiometric => 'Разблокировка по биометрии';

  @override
  String get dbSettingsBiometricInfo =>
      'Открывайте базу по отпечатку пальца или лицу. На устройстве хранится только производный ключ под биометрической защитой.';

  @override
  String get dbSettingsKdfLocked =>
      'При биометрической разблокировке параметры формирования ключа фиксированы. Чтобы изменить их, отключите биометрическую разблокировку, заблокируйте базу и снова откройте её по паролю.';

  @override
  String get errorSaveKdfLocked =>
      'В этом сеансе нельзя изменить параметры формирования ключа. Откройте базу по паролю.';

  @override
  String get changeKeyDoneBiometricOff =>
      'Мастер-ключ изменён. Биометрическая разблокировка отключена. Включите её снова в настройках базы.';

  @override
  String get biometricOfferTitle => 'Разблокировка по биометрии';

  @override
  String get biometricOfferBody =>
      'Открывать эту базу по отпечатку пальца или лицу? Производный ключ останется на устройстве под биометрической защитой. Выберите «Никогда», чтобы больше не видеть это предложение для этой базы. Функцию можно включить в разделе «Настройки → Настройки базы данных».';

  @override
  String get biometricOfferEnable => 'Включить';

  @override
  String get biometricOfferNever => 'Никогда';

  @override
  String get biometricOfferEnabled => 'Биометрическая разблокировка включена.';

  @override
  String get externalChangeTitle => 'Файл изменён в другом месте';

  @override
  String externalChangeBody(String name) {
    return 'После открытия файл «$name» изменён другим приложением или устройством. «Синхронизировать» объединит обе версии. «Перезаписать» заменит файл текущей версией, и внешние изменения будут потеряны.';
  }

  @override
  String get externalChangeSynchronize => 'Синхронизировать';

  @override
  String get externalChangeOverwrite => 'Перезаписать';

  @override
  String get externalChangeCancel => 'Отмена';

  @override
  String get errorSaveExternalCanceled =>
      'Сохранение отменено, так как файл изменён в другом месте. Ваши изменения не сохранены.';

  @override
  String get errorSyncKeyMismatch =>
      'Синхронизация невозможна: у изменённого в другом месте файла другой мастер-ключ. Данные не записаны.';

  @override
  String get errorSyncNeedsPassword =>
      'Для синхронизации нужен пароль. Заблокируйте базу и снова откройте её с помощью мастер-пароля. Данные не записаны.';

  @override
  String get errorSyncDifferentDatabase =>
      'Синхронизация невозможна: файл заменён другой базой. Данные не записаны.';

  @override
  String get syncNow => 'Синхронизировать сейчас';

  @override
  String get syncInProgress => 'Синхронизация…';

  @override
  String get syncUnchanged => 'Файл не изменился. Синхронизация не требуется.';

  @override
  String get syncDone => 'База данных синхронизирована с внешними изменениями.';

  @override
  String get remoteServerSftp => 'SFTP';

  @override
  String get remoteAddressHintSftp => 'sftp://server:22/folder/';

  @override
  String get sshUseKey => 'Использовать закрытый ключ SSH';

  @override
  String get sshPrivateKey => 'Закрытый ключ OpenSSH';

  @override
  String get sshChooseKey => 'Выбрать файл закрытого ключа';

  @override
  String get sshPassphrase => 'Парольная фраза закрытого ключа';

  @override
  String get sshHostTitle => 'Проверьте SSH-сервер';

  @override
  String sshHostBody(String server) {
    return 'Первое подключение к $server. Перед подтверждением сравните этот отпечаток с полученным от администратора сервера.';
  }

  @override
  String get errorSshHostChanged =>
      'SSH-ключ сервера изменился. Соединение заблокировано. Уточните подлинность сервера у администратора.';

  @override
  String get errorSshKey => 'Неверный закрытый ключ или парольная фраза.';

  @override
  String get errorSftp =>
      'Не удалось выполнить операцию SFTP. Проверьте права доступа и поддержку переименования файлов на сервере.';

  @override
  String get errorRemoteConflict =>
      'Файл на сервере изменился во время сохранения. На сервер ничего не записано. Выполните синхронизацию и повторите попытку.';

  @override
  String get settingsRemoteCache => 'Локальный кеш удалённых баз';

  @override
  String get settingsRemoteCacheHint =>
      'Сохраняет зашифрованную копию KDBX, исключённую из резервного копирования. При отключении изменения, ожидающие отправки, сохраняются.';

  @override
  String get settingsRemoteCacheClear =>
      'Удалить синхронизированные локальные копии';

  @override
  String get settingsRemoteCacheClearConfirm =>
      'Изменения, ожидающие отправки, сохранятся. Для повторного создания локальных копий потребуется подключение к серверу.';

  @override
  String get settingsRemoteCacheClearDone =>
      'Очистка синхронизированных копий завершена.';

  @override
  String get settingsRemoteCacheClearIncomplete =>
      'Некоторые копии не удалось проверить или они изменились во время очистки.';

  @override
  String get cacheOffline =>
      'Нет подключения. Используется зашифрованная локальная копия.';

  @override
  String get cachePending =>
      'Изменения сохранены на устройстве и ожидают отправки на сервер.';

  @override
  String get cacheUnavailable =>
      'Локальный кеш недоступен. Наличие автономной копии не гарантируется.';

  @override
  String get cacheChanged =>
      'Локальная копия изменена в другом сеансе. Снова откройте базу перед синхронизацией. Ни одна копия не перезаписана.';

  @override
  String get unlockFromCache =>
      'Открыть локальную копию без обращения к серверу';

  @override
  String get cacheSyncFailed =>
      'Синхронизация не удалась. Локальная копия сохранена.';

  @override
  String get unlockChooseAgain => 'Выбрать файл ещё раз';

  @override
  String get groupCreate => 'Новая группа';

  @override
  String get groupEdit => 'Изменить группу';

  @override
  String get iconImport => 'Импортировать изображение';

  @override
  String get iconCustom => 'Свой значок';

  @override
  String get databasesClose => 'Закрыть базу';

  @override
  String get databasesMove => 'Переместить в другую базу';

  @override
  String get databasesMoveIncomplete =>
      'Копия сохранена, но удалить оригинал не удалось.';

  @override
  String get databasesCopy => 'Скопировать в другую базу';

  @override
  String get linkedDatabaseFailure =>
      'Не удалось открыть связанную базу. Если она находится на сервере, сначала откройте её вручную и сохраните учётные данные.';

  @override
  String get linkedDatabaseAdd => 'Добавить связанную базу';

  @override
  String get linkedDatabaseAddHint =>
      'Связывает другую открытую базу с текущей, чтобы они разблокировались вместе.';

  @override
  String get linkedDatabasePassword =>
      'Пароль связанной базы (хранится в этой базе)';

  @override
  String get linkedDatabaseDeviceWarning =>
      'Эта связь содержит правила для конкретного устройства. Если вы разрешите доступ, связь начнёт действовать на этом устройстве.';

  @override
  String get linkedDatabaseTitle => 'Открыть связанную базу?';

  @override
  String linkedDatabaseBody(String database, String keyFile) {
    return 'Разрешить доступ к $database? Файл ключа: $keyFile. Разрешение будет сохранено для этой связи.';
  }

  @override
  String get linkedDatabaseAllow => 'Разрешить';

  @override
  String get databasesTitle => 'Открытые базы';

  @override
  String get databasesOpenAnother => 'Открыть другую базу';

  @override
  String get searchGoToGroup => 'Перейти к группе';

  @override
  String get groupName => 'Имя группы';

  @override
  String get groupNameRequired => 'Введите имя группы.';

  @override
  String get groupDelete => 'Удалить группу';

  @override
  String get groupDeleteToBin =>
      'Переместить эту группу и всё её содержимое в корзину?';

  @override
  String get groupDeletePermanent =>
      'Удалить эту группу и всё её содержимое навсегда? Это действие нельзя отменить.';

  @override
  String get itemMoveTitle => 'Переместить';

  @override
  String get itemNoDestination => 'Нет доступной группы назначения.';

  @override
  String get itemRestore => 'Восстановить';

  @override
  String get itemDuplicate => 'Дублировать';

  @override
  String get itemDuplicateSuffix => 'копия';

  @override
  String get errorItemOperation =>
      'Эта операция недопустима для выбранного элемента или группы назначения.';

  @override
  String get errorFieldReference => 'Не удалось разрешить ссылку на поле.';

  @override
  String get searchOptions => 'Параметры поиска';

  @override
  String get searchFieldTitle => 'Название';

  @override
  String get searchFieldUserName => 'Имя пользователя';

  @override
  String get searchFieldUrl => 'URL';

  @override
  String get searchFieldPassword => 'Пароль';

  @override
  String get searchFieldNotes => 'Заметки';

  @override
  String get searchFieldOther => 'Другие поля';

  @override
  String get searchFieldTags => 'Метки';

  @override
  String get searchFieldGroup => 'Имя группы';

  @override
  String get searchCaseSensitive => 'Учитывать регистр';

  @override
  String get searchExcludeExpired => 'Исключать просроченные записи';

  @override
  String get searchRegex => 'Регулярное выражение';

  @override
  String get searchRegexError => 'Неверное выражение или истекло время поиска.';

  @override
  String get searchRegexSubmit => 'Запустите поиск, чтобы применить выражение.';

  @override
  String get autofillSaveTitle => 'Сохранить учётные данные';

  @override
  String get autofillSaveDescription =>
      'Проверьте эти данные перед созданием записи.';

  @override
  String get autofillSaveTarget => 'Сайт или приложение';

  @override
  String get autofillSaveUser => 'Имя пользователя';

  @override
  String get autofillSaveDatabase => 'База данных';

  @override
  String get autofillSavePassword => 'Пароль';

  @override
  String get autofillSaveConfirm => 'Создать запись';

  @override
  String get autofillSaveRetry =>
      'Чтобы повторить попытку, закройте этот экран и снова отправьте форму входа.';

  @override
  String get groupAddTitle => 'Добавить';

  @override
  String get templatesInstall => 'Добавить стандартные шаблоны';

  @override
  String get templatesInstallHint =>
      'Создаёт группу «Шаблоны» с примерами для карт, сетей Wi-Fi и удостоверений личности.';

  @override
  String get templateShowAllFields => 'Показать все поля';

  @override
  String get templatesInstallConfirm =>
      'Добавить недостающие стандартные шаблоны в базу?';

  @override
  String get templatesInstallSuccess =>
      'Стандартные шаблоны готовы к использованию.';

  @override
  String get templateGroup => 'Шаблоны';

  @override
  String get templateIdCard => 'Удостоверение личности';

  @override
  String get templateWlan => 'Беспроводная сеть';

  @override
  String get templateNote => 'Защищённая заметка';

  @override
  String get templateCreditCard => 'Кредитная карта';

  @override
  String get templateMembership => 'Членство';

  @override
  String get templateNumber => 'Номер';

  @override
  String get templateName => 'Имя';

  @override
  String get templatePlace => 'Место выдачи';

  @override
  String get templateIssueDate => 'Дата выдачи';

  @override
  String get templateHolder => 'Держатель карты';

  @override
  String get entryTemplateEmpty => 'Новая запись';

  @override
  String get entryMoreTemplates => 'Другие шаблоны...';

  @override
  String get settingsExpireTan => 'Помечать записи TAN истёкшими при открытии';

  @override
  String get settingsExpireTanHint =>
      'Помечает TAN как использованный при открытии сведений о нём.';

  @override
  String get entryEditTotpScan => 'Сканировать QR-код';

  @override
  String get entryEditTotpScanError =>
      'Камера недоступна. Проверьте разрешения и повторите попытку.';

  @override
  String get entryColor => 'Цвет';

  @override
  String get entryColorNone => 'Нет';

  @override
  String entryColorIndicator(String color) {
    return 'Цвет: $color';
  }

  @override
  String get entryColorRed => 'Красный';

  @override
  String get entryColorOrange => 'Оранжевый';

  @override
  String get entryColorYellow => 'Жёлтый';

  @override
  String get entryColorGreen => 'Зелёный';

  @override
  String get entryColorTeal => 'Сине-зелёный';

  @override
  String get entryColorBlue => 'Синий';

  @override
  String get entryColorPurple => 'Фиолетовый';

  @override
  String get entryColorPink => 'Розовый';

  @override
  String get entryColorBrown => 'Коричневый';

  @override
  String get entryColorGray => 'Серый';

  @override
  String get settingsLockInBackground => 'Блокировать в фоновом режиме';

  @override
  String get settingsLockInBackgroundHint =>
      'Блокирует базу при переходе в другое приложение, за исключением системных действий, запущенных самим приложением.';

  @override
  String get generatorSaveAsEntry => 'Сохранить как новую запись';

  @override
  String get generatorChooseGroup => 'Выберите группу назначения';

  @override
  String get checkAllGood => 'Всё в порядке';

  @override
  String get checkImprove => 'Можно улучшить';

  @override
  String get checkAttention => 'Требуется внимание';

  @override
  String get checkEmpty => 'Нет паролей для проверки';

  @override
  String checkSummary(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count пароля проверено',
      many: '$count паролей проверено',
      few: '$count пароля проверено',
      one: '$count пароль проверен',
    );
    return '$_temp0. Проверка выполнена на устройстве, только в оперативной памяти.';
  }

  @override
  String get checkDuplicates => 'Повторяющиеся';

  @override
  String get checkWeak => 'Слабые';

  @override
  String get checkOtherProtected => 'Другие защищённые поля';

  @override
  String checkExclusions(String references) {
    return 'Исключены записи в корзине, шаблоны, пустые поля, TOTP и ссылки $references.';
  }

  @override
  String checkSharedCount(int count) {
    return 'Записей с этим значением: $count';
  }

  @override
  String get checkVeryWeak => 'Очень слабый';

  @override
  String get checkWeakLevel => 'Слабый';

  @override
  String get checkTooShort => 'Слишком короткий';

  @override
  String get checkDigitsOnly => 'Только цифры';

  @override
  String get checkLowVariety => 'Мало разных символов или есть повторы';

  @override
  String get checkCommonPattern => 'Распространённый шаблон или слово';

  @override
  String get checkLimitedComplexity => 'Низкая сложность';

  @override
  String get checkProtectedExplanation =>
      'Для ПИН-кодов, CVV и дополнительных кодов сервисы часто задают длину или числовой формат. Меняйте их, только если разрешены более длинные или уникальные значения.';

  @override
  String get checkReused => 'Значение используется повторно';

  @override
  String get changeKeyCurrentPassword => 'Текущий мастер-пароль';

  @override
  String get changeKeyCurrentRequired => 'Введите текущий пароль.';

  @override
  String get changeKeyWrongCurrentPassword => 'Неверный текущий пароль.';

  @override
  String get autofillNoFillableFields =>
      'В этой записи нет значений для полей, запрошенных приложением или сайтом. Добавьте имя пользователя или пароль и повторите попытку.';

  @override
  String get dialogSaveUnencryptedTitle => 'Сохранить без шифрования';

  @override
  String get dialogRestoreVersionTitle => 'Восстановить версию';

  @override
  String get dialogDeleteVersionTitle => 'Удалить версию';

  @override
  String get dialogDiscardBody =>
      'При выходе без сохранения изменения будут потеряны.';

  @override
  String get dialogGroupBody => 'Выберите имя и значок группы.';

  @override
  String get dialogLinkedDatabaseBody =>
      'Выберите базу, которую нужно связать, и введите её пароль.';

  @override
  String get dialogRemoteCredentialsBody =>
      'Введите учётные данные для подключения к серверу.';

  @override
  String get dialogProfileBody => 'Укажите имя для сохранения этих настроек.';

  @override
  String get dialogFill => 'Заполнить';

  @override
  String get dialogAdd => 'Добавить';

  @override
  String get iconImportTooLarge =>
      'Исходное изображение превышает предел в 15 МБ. Выберите файл меньшего размера.';

  @override
  String get iconImportUnsupported =>
      'Не удалось распознать файл как растровое изображение. Выберите PNG, JPEG или WebP.';

  @override
  String get iconImportReadError =>
      'Не удалось прочитать файл. Возможно, он недоступен или поставщик файлов отказал в доступе. Выберите файл ещё раз.';

  @override
  String get iconImportOutputError =>
      'Не удалось создать значок PNG (96 × 96, не более 1 МБ). Попробуйте другое изображение.';

  @override
  String get iconCropTitle => 'Обрезать значок';

  @override
  String get iconCropBody =>
      'Переместите изображение и измените масштаб, чтобы выбрать квадратную область для значка.';

  @override
  String get iconCropConfirm => 'Применить обрезку';

  @override
  String get iconCropZoomIn => 'Увеличить';

  @override
  String get iconCropZoomOut => 'Уменьшить';

  @override
  String get generatorCombined => 'Смешанный';

  @override
  String get generatorSuffix => 'Случайный суффикс';

  @override
  String get generatorAdvanced => 'Дополнительные параметры';

  @override
  String get generatorStrengthLow => 'Низкая энтропия';

  @override
  String get generatorStrengthMedium => 'Средняя энтропия';

  @override
  String get generatorStrengthHigh => 'Высокая энтропия';

  @override
  String get generatorProfileSimple => '12 символов: буквы и цифры';

  @override
  String get generatorProfileSpecial =>
      '12 символов со спецсимволами и скобками';

  @override
  String get generatorProfileLong => '64 символа из всех групп';

  @override
  String get generatorProfileWords => '7 слов из списка EFF строчными буквами';

  @override
  String get generatorProfileCombined => '5 слов с заглавной буквы + 2 символа';

  @override
  String get generatorRequiredCharacters => 'Обязательные символы';

  @override
  String get generatorRequiredCharactersHint =>
      'Каждый указанный символ будет включён, даже если он похож на другой.';

  @override
  String get generatorCustomSeparator => 'Свой разделитель';

  @override
  String get recycleBinEmpty => 'Очистить корзину';

  @override
  String get recycleBinEmptyDescription =>
      'Все записи и вложенные группы в корзине будут удалены навсегда. Это действие нельзя отменить.';

  @override
  String get recycleBinEmptyConfirm => 'Очистить';

  @override
  String get errorSaveRecovery =>
      'Исходный файл может быть неполным или повреждённым. Экспортируйте проверенную зашифрованную копию перед закрытием. На Android личная копия для восстановления сохраняется до подтверждённого сохранения.';
}
