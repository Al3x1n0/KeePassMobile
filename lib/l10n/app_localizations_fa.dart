// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Persian (`fa`).
class AppLocalizationsFa extends AppLocalizations {
  AppLocalizationsFa([String locale = 'fa']) : super(locale);

  @override
  String get templatesEmpty =>
      'الگویی وجود ندارد. با + یک الگو بسازید یا الگوهای پیش‌فرض را از تنظیمات اضافه کنید.';

  @override
  String get generateKeyFile => 'ساخت فایل کلید';

  @override
  String get errorCreateKeyFile => 'ذخیره و تأیید فایل کلید ممکن نشد.';

  @override
  String get settingsLanguage => 'زبان';

  @override
  String get settingsLanguageSystem => 'زبان سیستم';

  @override
  String get appTitle => 'KeePassMobile';

  @override
  String get navigationHome => 'خانه';

  @override
  String get navigationGenerate => 'تولید';

  @override
  String get navigationCheck => 'بررسی';

  @override
  String get demoDatabaseSubtitle => 'پایگاه دادهٔ نمونه · گذرواژه: demo1234';

  @override
  String get demoDatabasePassword => 'گذرواژهٔ نمونه: demo1234';

  @override
  String get demoDatabaseRemoveTitle => 'حذف پایگاه دادهٔ نمونه';

  @override
  String get demoDatabaseRemoveMessage =>
      'پایگاه دادهٔ نمونه حذف شود؟ پس از حذف امکان بازیابی آن وجود ندارد.';

  @override
  String get demoDatabaseRemoveWithRecents =>
      'با خاموش کردن «به خاطر سپردن فایل‌های اخیر»، پایگاه دادهٔ نمونه هم حذف می‌شود و قابل بازیابی نیست. ادامه می‌دهید؟';

  @override
  String get demoDatabaseRemoveConfirm => 'تأیید';

  @override
  String get fileSelectTitle => 'باز کردن پایگاه داده';

  @override
  String get fileSelectOpenMenu => 'عملیات پایگاه داده';

  @override
  String get fileSelectOpenFile => 'باز کردن فایل';

  @override
  String get fileSelectNewDatabase => 'پایگاه جدید';

  @override
  String get fileSelectRecentFiles => 'فایل‌های اخیر';

  @override
  String get fileSelectNoRecent =>
      'فایل اخیری وجود ندارد. برای شروع یک پایگاه دادهٔ KeePass ‏(.kdbx) باز کنید.';

  @override
  String get fileSelectRemove => 'حذف از فایل‌های اخیر';

  @override
  String get remoteOpenTitle => 'باز کردن از سرور';

  @override
  String get remoteServerType => 'نوع سرور';

  @override
  String get remoteServerWebDav => 'WebDAV';

  @override
  String get remoteServerNextcloud => 'Nextcloud';

  @override
  String get remoteServerOwnCloud => 'ownCloud';

  @override
  String get remoteAddress => 'نشانی';

  @override
  String get remoteAddressHintWebDav => 'https://server/folder/';

  @override
  String get remoteAddressHintCloud => 'https://server';

  @override
  String get remoteUserName => 'نام کاربری';

  @override
  String get remotePassword => 'گذرواژه';

  @override
  String get remoteRemember => 'به خاطر سپردن اطلاعات ورود';

  @override
  String get remoteRememberHint =>
      'اطلاعات در فضای امن دستگاه ذخیره می‌شود. در غیر این صورت هر بار که فایل را باز کنید از شما خواسته می‌شود.';

  @override
  String get remoteConnect => 'اتصال';

  @override
  String get remoteUp => 'پوشهٔ بالاتر';

  @override
  String get remoteEmptyFolder => 'پوشهٔ خالی';

  @override
  String get remoteCancel => 'لغو';

  @override
  String get remoteSignIn => 'ورود';

  @override
  String remoteCredentialsTitle(String server) {
    return 'ورود به $server';
  }

  @override
  String get remoteCredentialsFailed =>
      'سرور نام کاربری یا گذرواژه را نپذیرفت.';

  @override
  String get remoteCertificateTitle => 'گواهی ناشناخته';

  @override
  String remoteCertificateBody(String server) {
    return 'سیستم گواهی $server را نمی‌شناسد. تنها در صورتی آن را بپذیرید که اثر انگشت SHA-256 زیر با اثر انگشت سرور شما مطابقت داشته باشد:';
  }

  @override
  String get remoteCertificateAccept => 'پذیرفتن';

  @override
  String get errorRemoteAuth => 'سرور نام کاربری یا گذرواژه را نپذیرفت.';

  @override
  String get errorRemoteUnreachable =>
      'دسترسی به سرور ممکن نیست. اتصال و نشانی را بررسی کنید.';

  @override
  String get errorRemoteNotFound => 'فایل یا پوشه در سرور پیدا نشد.';

  @override
  String errorRemoteServer(int status) {
    return 'سرور خطایی برگرداند ($status).';
  }

  @override
  String get errorRemoteInsecure =>
      'از نشانی با پیشوند https:// استفاده کنید. اتصال باید رمزگذاری شده باشد.';

  @override
  String get errorRemoteCanceled => 'دسترسی به سرور لغو شد.';

  @override
  String get errorRemoteAddress => 'نشانی نامعتبر است.';

  @override
  String get unlockPassword => 'گذرواژهٔ اصلی';

  @override
  String get unlockShowPassword => 'نمایش گذرواژه';

  @override
  String get unlockHidePassword => 'پنهان کردن گذرواژه';

  @override
  String get unlockKeyFile => 'فایل کلید';

  @override
  String get unlockNoKeyFile => 'بدون فایل کلید';

  @override
  String get unlockChooseKeyFile => 'انتخاب فایل کلید';

  @override
  String get unlockRemoveKeyFile => 'حذف فایل کلید';

  @override
  String get unlockButton => 'باز کردن قفل';

  @override
  String get unlockInProgress => 'در حال باز کردن قفل…';

  @override
  String get errorInvalidCredentials => 'گذرواژه یا فایل کلید اشتباه است.';

  @override
  String get errorFileCorrupted =>
      'فایل آسیب دیده یا پایگاه دادهٔ KeePass نیست.';

  @override
  String get errorUnsupported =>
      'قالب پایگاه داده یا الگوریتم آن پشتیبانی نمی‌شود.';

  @override
  String get errorFileTooLarge => 'حجم فایل از حد 128 MiB بیشتر است.';

  @override
  String get errorDatabasePayloadTooLarge =>
      'حجم پایگاه داده پس از باز کردن فایل فشرده از حد مجاز بیشتر است.';

  @override
  String get errorDatabaseKdfTooCostly =>
      'تنظیمات مشتق‌سازی کلید از محدودیت حافظه یا توان پردازشی پشتیبانی‌شده فراتر می‌رود.';

  @override
  String get errorKeyFileUnavailable =>
      'خواندن فایل کلید ممکن نشد. دوباره آن را انتخاب کنید.';

  @override
  String get errorFileUnavailable =>
      'خواندن پایگاه داده ممکن نشد. فایل را دوباره باز کنید.';

  @override
  String get errorGeneric => 'باز کردن پایگاه داده ممکن نشد.';

  @override
  String get groupLock => 'قفل کردن پایگاه داده';

  @override
  String get groupEmpty => 'این گروه خالی است.';

  @override
  String get entryUntitled => '(بدون عنوان)';

  @override
  String get cancel => 'لغو';

  @override
  String get saving => 'در حال ذخیره…';

  @override
  String get searchTitle => 'جستجو';

  @override
  String get searchHint => 'جستجوی ورودی‌ها';

  @override
  String get searchClear => 'پاک کردن جستجو';

  @override
  String get searchNoResults => 'ورودی‌ای پیدا نشد.';

  @override
  String get favoritesTitle => 'علاقه‌مندی‌ها';

  @override
  String get recentPasswordsTitle => 'گذرواژه‌های اخیر';

  @override
  String get settingsRecentPasswordsHint =>
      'با کپی کردن یک فیلد یا کد یک‌بارمصرف از هر ورودی، آن ورودی در خانه نمایش داده شود.';

  @override
  String get settingsRecentPasswordLimit => 'تعداد گذرواژه‌های اخیر';

  @override
  String get favoritesEmpty => 'ورودی دلخواهی وجود ندارد.';

  @override
  String get entryFavoriteAdd => 'افزودن به علاقه‌مندی‌ها';

  @override
  String get entryFavoriteRemove => 'حذف از علاقه‌مندی‌ها';

  @override
  String get groupAddEntry => 'افزودن ورودی یا گروه';

  @override
  String get entryTitle => 'عنوان';

  @override
  String get entryUserName => 'نام کاربری';

  @override
  String get entryPassword => 'گذرواژه';

  @override
  String get entryUrl => 'URL';

  @override
  String get entryOverrideUrl => 'نشانی جایگزین';

  @override
  String get entryNotes => 'یادداشت‌ها';

  @override
  String entryCopy(String field) {
    return 'کپی کردن $field';
  }

  @override
  String get entryShow => 'نمایش';

  @override
  String get entryHide => 'پنهان کردن';

  @override
  String get entryHiddenValue => 'مقدار پنهان';

  @override
  String entryCopied(int seconds) {
    String _temp0 = intl.Intl.pluralLogic(
      seconds,
      locale: localeName,
      other: 'کپی شد. کلیپ‌بورد پس از $seconds ثانیه پاک می‌شود.',
      one: 'کپی شد. کلیپ‌بورد پس از $seconds ثانیه پاک می‌شود.',
    );
    return '$_temp0';
  }

  @override
  String get entryEdit => 'ویرایش';

  @override
  String get entryDelete => 'حذف';

  @override
  String itemsSelected(int count) {
    return 'تعداد انتخاب‌شده: $count';
  }

  @override
  String get itemsSelectAll => 'انتخاب همه';

  @override
  String get itemsSelectAllShort => 'انتخاب همه';

  @override
  String get itemsDeleteRecycle =>
      'موارد انتخاب‌شده و محتوای آن‌ها به سطل زباله منتقل شوند؟';

  @override
  String get itemsDeletePermanent =>
      'موارد انتخاب‌شده و محتوای آن‌ها برای همیشه حذف شوند؟ این کار برگشت‌پذیر نیست.';

  @override
  String get entryDeleteConfirmRecycle =>
      'این ورودی حذف شود؟ ورودی به سطل زباله منتقل می‌شود.';

  @override
  String get entryDeleteConfirmPermanent =>
      'این ورودی برای همیشه حذف شود؟ این کار برگشت‌پذیر نیست.';

  @override
  String get entryEditTitleNew => 'ورودی جدید';

  @override
  String get entryEditTitle => 'ویرایش ورودی';

  @override
  String get entryEditSave => 'ذخیره';

  @override
  String get entryEditAddField => 'افزودن فیلد';

  @override
  String get entryEditFieldName => 'نام فیلد';

  @override
  String get entryEditFieldValue => 'مقدار';

  @override
  String get entryEditFieldProtected => 'محافظت‌شده';

  @override
  String get entryEditRemoveField => 'حذف فیلد';

  @override
  String get entryEditFieldNameRequired => 'نامی وارد کنید';

  @override
  String get entryEditFieldNameDuplicate => 'این نام قبلاً استفاده شده است';

  @override
  String get entryEditFieldNameReserved =>
      'این نام برای یک فیلد استاندارد رزرو شده است';

  @override
  String get entryEditDiscardTitle => 'تغییرات نادیده گرفته شوند؟';

  @override
  String get entryEditDiscard => 'نادیده گرفتن';

  @override
  String get entryEditKeepEditing => 'ماندن';

  @override
  String get errorSaveUnavailable =>
      'فایل دیگر در دسترس نیست. تغییرات شما ذخیره نشد.';

  @override
  String get errorSaveFailed => 'ذخیره‌سازی ناموفق بود. تغییرات شما ذخیره نشد.';

  @override
  String get errorSaveBusy => 'ذخیره‌سازی از قبل در حال انجام است.';

  @override
  String get errorSaveLocked => 'پایگاه داده قفل شده است.';

  @override
  String get entryEditGenerate => 'تولید گذرواژه';

  @override
  String get entryTotp => 'TOTP';

  @override
  String entryTotpRemaining(int seconds) {
    return '$seconds ثانیه';
  }

  @override
  String get entryTotpInvalid => 'تنظیمات TOTP نامعتبر است.';

  @override
  String get generatorTitle => 'تولیدکنندهٔ گذرواژه';

  @override
  String get generatorUse => 'استفاده';

  @override
  String get generatorRegenerate => 'تولید دوباره';

  @override
  String generatorEntropy(int bits) {
    return 'آنتروپی: $bits بیت';
  }

  @override
  String get generatorInvalid =>
      'حداقل یک نوع نویسه یا تعداد واژه‌ها را انتخاب کنید.';

  @override
  String get generatorNoValue => 'تولید گذرواژهٔ جدید';

  @override
  String get generatorProfile => 'نمایه';

  @override
  String get generatorProfileCustom => 'سفارشی';

  @override
  String get generatorCharacters => 'نویسه‌ها';

  @override
  String get generatorLength => 'طول';

  @override
  String get generatorUpperCase => 'حروف بزرگ (A-Z)';

  @override
  String get generatorLowerCase => 'حروف کوچک (a-z)';

  @override
  String get generatorDigits => 'رقم‌ها (0-9)';

  @override
  String get generatorMinus => 'علامت منفی (-)';

  @override
  String get generatorUnderline => 'زیرخط (_)';

  @override
  String get generatorSpace => 'فاصله';

  @override
  String get generatorSpecials => 'نمادهای ویژه';

  @override
  String get generatorSpecialsExtended => 'نمادهای ویژهٔ بیشتر';

  @override
  String generatorBrackets(String chars) {
    return 'پرانتز و براکت ($chars)';
  }

  @override
  String generatorExcludeLookAlike(String chars) {
    return 'حذف نویسه‌های مشابه ($chars)';
  }

  @override
  String get generatorAtLeastOne => 'حداقل یک نویسه از هر گروه';

  @override
  String get generatorPassphrase => 'عبارت عبور';

  @override
  String get generatorWordCount => 'تعداد واژه‌ها';

  @override
  String get generatorSeparator => 'جداکننده';

  @override
  String get generatorCaseLower => 'حروف کوچک';

  @override
  String get generatorCaseUpper => 'حروف بزرگ';

  @override
  String get generatorCasePascal => 'حرف اول بزرگ';

  @override
  String get settingsTitle => 'تنظیمات';

  @override
  String get settingsDatabase => 'پایگاه داده';

  @override
  String get settingsSecurity => 'امنیت';

  @override
  String get settingsDisplay => 'ظاهر';

  @override
  String get settingsFiles => 'فایل‌ها';

  @override
  String get settingsSourceCode => 'کد منبع';

  @override
  String get settingsSourceCodeHost => 'GitHub';

  @override
  String get settingsPrivacyPolicy => 'سیاست حریم خصوصی';

  @override
  String get settingsAbout => 'درباره';

  @override
  String get settingsAppVersion => 'نسخهٔ برنامه';

  @override
  String get settingsClipboardTimeout => 'پاک کردن کلیپ‌بورد پس از';

  @override
  String get settingsLockTimeout => 'قفل پس از بی‌کاری';

  @override
  String get settingsLockNever => 'هرگز';

  @override
  String settingsSeconds(int seconds) {
    String _temp0 = intl.Intl.pluralLogic(
      seconds,
      locale: localeName,
      other: '$seconds ثانیه',
      one: '$seconds ثانیه',
    );
    return '$_temp0';
  }

  @override
  String settingsMinutes(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes دقیقه',
      one: '$minutes دقیقه',
    );
    return '$_temp0';
  }

  @override
  String get settingsLockOnScreenOff => 'قفل با خاموش شدن صفحه';

  @override
  String get settingsLockOnScreenOffHint =>
      'در iOS تنها در صورتی که رمز دستگاه تنظیم شده باشد، با قفل دستگاه پایگاه داده هم قفل می‌شود.';

  @override
  String get settingsSecureScreen => 'محافظت از صفحه';

  @override
  String get screenProtectionWarning =>
      'محافظت از صفحه فعال نشد. اگر ادامه دهید، ممکن است محتوای پایگاه داده در عکس یا فیلم صفحه ثبت شود.';

  @override
  String get screenProtectionContinue => 'ادامه با پذیرش خطر';

  @override
  String get settingsSecureScreenHint =>
      'از ثبت عکس و فیلم صفحه جلوگیری می‌کند و پیش‌نمایش را در برنامه‌های اخیر می‌پوشاند.';

  @override
  String get settingsOpenNotification => 'اعلان پایگاه دادهٔ باز';

  @override
  String get settingsOpenNotificationHint =>
      'تا زمانی که پایگاه داده باز است، اعلانی با گزینهٔ قفل نمایش داده شود.';

  @override
  String get settingsAutofill => 'تکمیل خودکار';

  @override
  String get settingsAutofillOn => 'KeePassMobile سرویس تکمیل خودکار است';

  @override
  String get settingsAutofillOff =>
      'برای انتخاب KeePassMobile در تنظیمات سیستم ضربه بزنید';

  @override
  String get autofillChooseDatabase => 'انتخاب پایگاه داده';

  @override
  String get autofillNoRecentFiles =>
      'پایگاه دادهٔ اخیری وجود ندارد. ابتدا پایگاه داده را در KeePassMobile باز کنید.';

  @override
  String get autofillClose => 'بستن';

  @override
  String get autofillPickTitle => 'انتخاب ورودی';

  @override
  String autofillFor(String target) {
    return 'برای $target';
  }

  @override
  String get autofillMatches => 'ورودی‌های این برنامه یا سایت';

  @override
  String autofillSiteInApp(String domain, String app) {
    return '$domain در $app';
  }

  @override
  String get autofillApproximateTitle => 'تأیید گیرنده';

  @override
  String autofillApproximateBody(String entry, String target) {
    return '«$entry» فقط با دامنه‌ای مرتبط یا با متن جستجو مطابقت دارد. اطلاعات ورود آن در $target وارد شود؟';
  }

  @override
  String autofillAppIdentityWarning(String entry, String app) {
    return '«$entry» به $app پیوند دارد. پیش از وارد کردن اطلاعات ورود، مطمئن شوید که این برنامهٔ نصب‌شده را می‌شناسید.';
  }

  @override
  String get autofillFillAndRememberApp => 'به خاطر سپردن';

  @override
  String get autofillSaveAndRememberApp => 'ایجاد ورودی و به خاطر سپردن برنامه';

  @override
  String get autofillRememberAppSignature =>
      'با انتخاب «به خاطر سپردن»، اطلاعات اکنون وارد می‌شود و گواهی امضای برنامه برای دفعات بعد در این دستگاه ذخیره می‌شود.';

  @override
  String get autofillNoMatches =>
      'ورودی‌ای پیدا نشد. در بخش زیر پایگاه داده را جستجو کنید.';

  @override
  String get autofillSearchAll => 'جستجو در پایگاه داده';

  @override
  String get autofillSearchHint => 'جستجو';

  @override
  String autofillDomainWarning(String app, String domain) {
    return 'برنامهٔ $app اعلام کرده که سایت $domain را نمایش می‌دهد. برنامهٔ دیگری هم می‌تواند برای دریافت اطلاعات ورود سایت چنین ادعایی کند. تنها اگر به برنامه اعتماد دارید از ورودی‌های سایت استفاده کنید.';
  }

  @override
  String get autofillUseDomainOnce => 'استفاده از سایت در این نوبت';

  @override
  String get autofillUseDomainAlways =>
      'همیشه در این برنامه از سایت استفاده شود';

  @override
  String get autofillRememberTitle => 'این ورودی به خاطر سپرده شود؟';

  @override
  String autofillRememberBody(String target, String entry, String field) {
    return 'با «$entry» تکمیل می‌شود و ارتباط آن با $target در خاطر می‌ماند. فیلد $field به ورودی اضافه و پایگاه داده ذخیره می‌شود.';
  }

  @override
  String get autofillFillOnly => 'فقط این بار';

  @override
  String get autofillFillAndRemember => 'به خاطر سپردن';

  @override
  String get openNotificationChannel => 'پایگاه دادهٔ باز';

  @override
  String get openNotificationText => 'پایگاه داده باز است';

  @override
  String get openNotificationLock => 'قفل';

  @override
  String get settingsMaskPassword => 'پنهان کردن گذرواژه‌ها';

  @override
  String get settingsMaskTotp => 'پنهان کردن کدهای TOTP';

  @override
  String get settingsShowGroupNameInSearch => 'نمایش نام گروه در نتایج جستجو';

  @override
  String get settingsShowGroupInEntry => 'نمایش گروه در جزئیات ورودی';

  @override
  String get settingsListTextSize => 'اندازهٔ متن فهرست';

  @override
  String get settingsSizeSmall => 'کوچک';

  @override
  String get settingsSizeMedium => 'متوسط';

  @override
  String get settingsSizeLarge => 'بزرگ';

  @override
  String get entryGroup => 'گروه';

  @override
  String get entryCreated => 'زمان ایجاد';

  @override
  String get entryModified => 'آخرین تغییر';

  @override
  String get settingsShowUserName => 'نمایش نام کاربری در فهرست‌ها';

  @override
  String get settingsTheme => 'پوسته';

  @override
  String get settingsThemeSystem => 'پوستهٔ سیستم';

  @override
  String get settingsThemeLight => 'روشن';

  @override
  String get settingsThemeDark => 'تیره';

  @override
  String get settingsRememberRecentFiles => 'به خاطر سپردن فایل‌های اخیر';

  @override
  String get settingsRememberKeyFile => 'به خاطر سپردن فایل کلید';

  @override
  String get createDatabaseTitle => 'پایگاه دادهٔ جدید';

  @override
  String get createDatabaseConfirm => 'تکرار گذرواژه';

  @override
  String get createDatabaseButton => 'ایجاد پایگاه داده';

  @override
  String get createDatabaseInProgress => 'در حال ایجاد…';

  @override
  String get createDatabaseKeyRequired =>
      'گذرواژه‌ای وارد یا یک فایل کلید انتخاب کنید.';

  @override
  String get createDatabaseMismatch => 'گذرواژه‌ها یکسان نیستند.';

  @override
  String get createDatabaseInfo =>
      'پایگاه داده از KDBX 4، ‏AES-256 و Argon2id ‏(64 MiB) استفاده می‌کند. در مرحلهٔ بعد محل ذخیره را انتخاب کنید.';

  @override
  String get errorCreateFailed => 'ایجاد پایگاه داده ممکن نشد. فایلی باز نشد.';

  @override
  String get groupMore => 'اقدام‌های بیشتر';

  @override
  String get groupSort => 'مرتب‌سازی';

  @override
  String get groupSortAscending => 'نام: الف تا ی';

  @override
  String get groupSortDescending => 'نام: ی تا الف';

  @override
  String get groupSortDatabase => 'ترتیب پایگاه داده';

  @override
  String get groupSortModification => 'آخرین تغییر: تازه‌ترین در ابتدا';

  @override
  String get groupSortCreation => 'زمان ایجاد: قدیمی‌ترین در ابتدا';

  @override
  String get dbSettingsTitle => 'تنظیمات پایگاه داده';

  @override
  String get dbSettingsTemplatesGroup => 'گروه الگوهای ورودی';

  @override
  String get dbSettingsTemplatesNone => 'هیچ‌کدام';

  @override
  String get dbSettingsName => 'نام پایگاه داده';

  @override
  String get dbSettingsRootGroupName => 'نام گروه ریشه';

  @override
  String get dbSettingsDefaultUserName => 'نام کاربری پیش‌فرض';

  @override
  String get dbSettingsRecycleBin => 'سطل زباله';

  @override
  String get dbSettingsHistoryMaxItems => 'تعداد نسخه‌ها در تاریخچهٔ ورودی';

  @override
  String get dbSettingsHistoryMaxSize => 'حداکثر حجم تاریخچهٔ ورودی (MiB)';

  @override
  String get dbSettingsEmptyUnlimited => 'خالی یعنی بدون محدودیت';

  @override
  String dbSettingsEncryption(int version) {
    return 'رمزگذاری (KDBX $version)';
  }

  @override
  String get dbSettingsCipher => 'الگوریتم رمزگذاری';

  @override
  String get dbSettingsKdf => 'مشتق‌سازی کلید';

  @override
  String get dbSettingsRounds => 'دورهای تبدیل';

  @override
  String get dbSettingsMemory => 'حافظه (MiB)';

  @override
  String get dbSettingsIterations => 'تعداد تکرار';

  @override
  String get dbSettingsParallelism => 'موازی‌سازی (رشته‌ها)';

  @override
  String get dbSettingsMeasure => 'اندازه‌گیری زمان باز شدن';

  @override
  String dbSettingsMeasured(String seconds) {
    return 'باز شدن در این دستگاه حدود $seconds ثانیه طول می‌کشد.';
  }

  @override
  String dbSettingsRange(int min, int max) {
    return 'مقداری از $min تا $max وارد کنید.';
  }

  @override
  String get dbSettingsSaved => 'تنظیمات پایگاه داده ذخیره شد.';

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
  String get changeKeyTitle => 'تغییر کلید اصلی';

  @override
  String get changeKeyNewPassword => 'گذرواژهٔ اصلی جدید';

  @override
  String get changeKeyButton => 'تغییر کلید';

  @override
  String get changeKeyInProgress => 'در حال تغییر کلید…';

  @override
  String get changeKeyInfo =>
      'پس از تغییر، پایگاه داده فقط با کلید جدید باز می‌شود.';

  @override
  String get changeKeyDone => 'کلید اصلی تغییر کرد.';

  @override
  String get exportTitle => 'صدور یک نسخه';

  @override
  String exportDone(String name) {
    return 'نسخهٔ رمزگذاری‌شده صادر شد: $name';
  }

  @override
  String get entryEditTotpSetup => 'راه‌اندازی TOTP';

  @override
  String get entryEditTotpUri => 'نشانی URI با پیشوند otpauth://';

  @override
  String get entryEditTotpHint =>
      'نشانی otpauth:// ارائه‌شده از طرف سرویس را بچسبانید. این نشانی معمولاً کنار کد QR نمایش داده می‌شود و جایگزین تنظیمات TOTP ورودی خواهد شد.';

  @override
  String get entryEditTotpInvalid => 'نشانی otpauth:// نامعتبر است.';

  @override
  String get entryEditTotpApply => 'اعمال';

  @override
  String get generatorSaveProfile => 'ذخیره به‌عنوان نمایه';

  @override
  String get generatorRemoveProfile => 'حذف نمایه';

  @override
  String get generatorProfileName => 'نام نمایه';

  @override
  String get generatorProfileReserved =>
      'این نام متعلق به یکی از نمایه‌های داخلی است.';

  @override
  String get fileSelectNotPersistent =>
      'این فایل فقط تا زمانی که برنامه باز است در دسترس خواهد بود. بعداً باید دوباره آن را انتخاب کنید.';

  @override
  String get deviceBlockedTitle => 'دستگاه ناامن است';

  @override
  String get deviceBlockedBody =>
      'KeePassMobile روی دستگاه‌های روت‌شده، جیل‌بریک‌شده یا دارای تنظیمات ناامن قابل استفاده نیست. برنامه برای محافظت از پایگاه‌های دادهٔ شما قفل می‌ماند.';

  @override
  String get entryIcon => 'آیکون';

  @override
  String get entryEditChooseIcon => 'انتخاب آیکون';

  @override
  String entryEditIconNumber(int number) {
    return 'آیکون $number';
  }

  @override
  String get entryExpires => 'انقضا';

  @override
  String entryExpiresOn(String date) {
    return 'در $date منقضی می‌شود';
  }

  @override
  String entryExpiredOn(String date) {
    return 'در $date منقضی شد';
  }

  @override
  String get entryEditExpiryDate => 'تاریخ انقضا';

  @override
  String get entryTags => 'برچسب‌ها';

  @override
  String get entryEditTagsHint => 'با کاما یا نقطه‌ویرگول جدا کنید';

  @override
  String get entryHistory => 'تاریخچه';

  @override
  String entryHistoryVersion(String date) {
    return 'نسخهٔ $date';
  }

  @override
  String entryHistoryReadOnly(String version) {
    return '$version، فقط خواندنی.';
  }

  @override
  String get entryHistoryRestore => 'بازیابی';

  @override
  String get entryHistoryDelete => 'حذف نسخه';

  @override
  String get entryHistoryRestoreConfirm =>
      'این نسخه بازیابی شود؟ نسخهٔ فعلی در تاریخچه باقی می‌ماند.';

  @override
  String get entryHistoryDeleteConfirm =>
      'این نسخه از تاریخچه حذف شود؟ این کار برگشت‌پذیر نیست.';

  @override
  String get entryHistoryUndated => 'نسخهٔ بدون تاریخ';

  @override
  String get close => 'بستن';

  @override
  String get entryAttachments => 'پیوست‌ها';

  @override
  String get entryEditAttachmentAdd => 'افزودن پیوست';

  @override
  String get entryEditAttachmentRemove => 'حذف پیوست';

  @override
  String get entryEditAttachmentUnreadable =>
      'خواندن فایل انتخاب‌شده ممکن نشد.';

  @override
  String entryEditAttachmentTooLarge(String size) {
    return 'حجم فایل از حد مجاز $size بیشتر است.';
  }

  @override
  String get entryEditAttachmentExistsTitle => 'پیوست از قبل موجود است';

  @override
  String entryEditAttachmentExists(String name) {
    return 'این ورودی از قبل پیوستی به نام «$name» دارد. جایگزین شود یا هر دو بمانند؟';
  }

  @override
  String get entryEditAttachmentReplace => 'جایگزینی';

  @override
  String get entryEditAttachmentRename => 'نگه داشتن هر دو';

  @override
  String get entryAttachmentNoPreview =>
      'برای این نوع فایل پیش‌نمایشی در دسترس نیست.';

  @override
  String entryAttachmentSave(String name) {
    return 'ذخیرهٔ $name';
  }

  @override
  String entryAttachmentSaveWarning(String name) {
    return '«$name» به‌صورت رمزگذاری‌نشده ذخیره می‌شود. رمزگذاری پایگاه داده از این فایل محافظت نمی‌کند و هر کسی که به آن دسترسی داشته باشد می‌تواند آن را بخواند. ادامه می‌دهید؟';
  }

  @override
  String get entryAttachmentSaveConfirm => 'ذخیره';

  @override
  String entryAttachmentSaved(String name) {
    return 'پیوست ذخیره شد: $name';
  }

  @override
  String get entryAttachmentSaveFailed => 'ذخیرهٔ پیوست ممکن نشد.';

  @override
  String get entryUrlOpen => 'باز کردن در مرورگر';

  @override
  String get entryUrlNotSupported =>
      'فقط نشانی‌های http و https را می‌توان باز کرد.';

  @override
  String get entryUrlNoApp => 'برنامه‌ای برای باز کردن این نشانی وجود ندارد.';

  @override
  String get unlockBiometric => 'باز کردن قفل با احراز هویت زیستی';

  @override
  String get biometricPromptTitle => 'باز کردن قفل پایگاه داده';

  @override
  String get biometricPromptCancel => 'استفاده از گذرواژه';

  @override
  String get biometricEnableTitle => 'فعال کردن قفل‌گشایی زیستی';

  @override
  String get biometricUpdateTitle => 'به‌روزرسانی قفل‌گشایی زیستی';

  @override
  String get errorBiometricUnavailable =>
      'احراز هویت زیستی در دسترس نیست. اثر انگشت یا چهرهٔ خود را ثبت و قفل صفحه را در دستگاه تنظیم کنید.';

  @override
  String get errorBiometricFailed =>
      'قفل‌گشایی زیستی ناموفق بود. از گذرواژه استفاده کنید.';

  @override
  String get errorBiometricInvalidated =>
      'به دلیل تغییر اطلاعات زیستی دستگاه، قفل‌گشایی زیستی خاموش شد. قفل را با گذرواژه باز کنید و این گزینه را در تنظیمات پایگاه داده دوباره فعال کنید.';

  @override
  String get errorBiometricStale =>
      'پایگاه داده در جای دیگری تغییر کرده یا کلید آن عوض شده است. قفل را با گذرواژه باز کنید تا قفل‌گشایی زیستی به‌روزرسانی شود.';

  @override
  String get dbSettingsBiometric => 'قفل‌گشایی زیستی';

  @override
  String get dbSettingsBiometricInfo =>
      'این پایگاه داده را با اثر انگشت یا چهره باز کنید. فقط کلید مشتق‌شده با محافظت زیستی در دستگاه نگه داشته می‌شود.';

  @override
  String get dbSettingsKdfLocked =>
      'با فعال بودن قفل‌گشایی زیستی، تنظیمات مشتق‌سازی کلید ثابت می‌ماند. برای تغییر آن، قفل‌گشایی زیستی را خاموش کنید، پایگاه داده را قفل کنید و دوباره با گذرواژه باز کنید.';

  @override
  String get errorSaveKdfLocked =>
      'تغییر مشتق‌سازی کلید در این نشست ممکن نیست. پایگاه داده را با گذرواژه باز کنید.';

  @override
  String get changeKeyDoneBiometricOff =>
      'کلید اصلی تغییر کرد و قفل‌گشایی زیستی خاموش شد. آن را در تنظیمات پایگاه داده دوباره فعال کنید.';

  @override
  String get biometricOfferTitle => 'قفل‌گشایی زیستی';

  @override
  String get biometricOfferBody =>
      'این پایگاه داده با اثر انگشت یا چهره باز شود؟ کلید مشتق‌شده در همین دستگاه با محافظت زیستی نگهداری می‌شود. برای این‌که این پیشنهاد برای این پایگاه داده تکرار نشود «هرگز» را انتخاب کنید. می‌توانید این گزینه را از تنظیمات ← تنظیمات پایگاه داده فعال کنید.';

  @override
  String get biometricOfferEnable => 'فعال کردن';

  @override
  String get biometricOfferNever => 'هرگز';

  @override
  String get biometricOfferEnabled => 'قفل‌گشایی زیستی فعال شد.';

  @override
  String get externalChangeTitle => 'فایل در جای دیگری تغییر کرده است';

  @override
  String externalChangeBody(String name) {
    return 'پس از باز شدن «$name»، برنامه یا دستگاه دیگری آن را تغییر داده است. همگام‌سازی دو نسخه را ادغام می‌کند. بازنویسی، فایل را با این نسخه جایگزین می‌کند و تغییرات انجام‌شده در جای دیگر از بین می‌روند.';
  }

  @override
  String get externalChangeSynchronize => 'همگام‌سازی';

  @override
  String get externalChangeOverwrite => 'بازنویسی';

  @override
  String get externalChangeCancel => 'لغو';

  @override
  String get errorSaveExternalCanceled =>
      'به دلیل تغییر فایل در جای دیگر، ذخیره‌سازی لغو شد. تغییرات شما ذخیره نشد.';

  @override
  String get errorSyncKeyMismatch =>
      'همگام‌سازی ممکن نیست. فایل تغییرکرده در جای دیگر کلید اصلی متفاوتی دارد. چیزی نوشته نشد.';

  @override
  String get errorSyncNeedsPassword =>
      'همگام‌سازی بدون گذرواژه ممکن نیست. پایگاه داده را قفل کنید و دوباره با گذرواژهٔ اصلی باز کنید. چیزی نوشته نشد.';

  @override
  String get errorSyncDifferentDatabase =>
      'همگام‌سازی ممکن نیست. یک پایگاه دادهٔ دیگر جایگزین فایل شده است. چیزی نوشته نشد.';

  @override
  String get syncNow => 'همگام‌سازی اکنون';

  @override
  String get syncInProgress => 'در حال همگام‌سازی…';

  @override
  String get syncUnchanged =>
      'فایل تغییر نکرده است. چیزی برای همگام‌سازی وجود ندارد.';

  @override
  String get syncDone =>
      'پایگاه داده با تغییرات انجام‌شده در جای دیگر همگام شد.';

  @override
  String get remoteServerSftp => 'SFTP';

  @override
  String get remoteAddressHintSftp => 'sftp://server:22/folder/';

  @override
  String get sshUseKey => 'استفاده از کلید خصوصی SSH';

  @override
  String get sshPrivateKey => 'کلید خصوصی OpenSSH';

  @override
  String get sshChooseKey => 'انتخاب فایل کلید خصوصی';

  @override
  String get sshPassphrase => 'عبارت عبور کلید خصوصی';

  @override
  String get sshHostTitle => 'تأیید سرور SSH';

  @override
  String sshHostBody(String server) {
    return 'این نخستین اتصال به $server است. پیش از پذیرش، این اثر انگشت را با اثر انگشتی که مدیر سرور ارائه کرده مقایسه کنید.';
  }

  @override
  String get errorSshHostChanged =>
      'کلید SSH سرور تغییر کرده و اتصال مسدود شده است. هویت سرور را با مدیر آن بررسی کنید.';

  @override
  String get errorSshKey => 'کلید خصوصی نامعتبر است یا عبارت عبور اشتباه است.';

  @override
  String get errorSftp =>
      'عملیات SFTP ناموفق بود. مجوزها و پشتیبانی سرور از تغییر نام را بررسی کنید.';

  @override
  String get errorRemoteConflict =>
      'فایل سرور هنگام ذخیره تغییر کرد. چیزی روی سرور نوشته نشد. همگام‌سازی کنید و دوباره تلاش کنید.';

  @override
  String get settingsRemoteCache => 'حافظهٔ نهان محلی پایگاه‌های دادهٔ راه دور';

  @override
  String get settingsRemoteCacheHint =>
      'یک نسخهٔ رمزگذاری‌شدهٔ KDBX نگه می‌دارد که در پشتیبان‌گیری نمی‌آید. خاموش کردن این گزینه تغییرات در انتظار بارگذاری را حذف نمی‌کند.';

  @override
  String get settingsRemoteCacheClear => 'حذف نسخه‌های محلی همگام‌شده';

  @override
  String get settingsRemoteCacheClearConfirm =>
      'تغییرات در انتظار بارگذاری نگه داشته می‌شود. برای ساخت دوبارهٔ نسخه‌های محلی، اتصال به سرور لازم است.';

  @override
  String get settingsRemoteCacheClearDone =>
      'پاک‌سازی نسخه‌های همگام‌شده پایان یافت.';

  @override
  String get settingsRemoteCacheClearIncomplete =>
      'برخی نسخه‌ها قابل تأیید نبودند یا هنگام پاک‌سازی تغییر کردند.';

  @override
  String get cacheOffline =>
      'آفلاین: از نسخهٔ محلی رمزگذاری‌شده استفاده می‌شود.';

  @override
  String get cachePending =>
      'تغییرات در این دستگاه ذخیره شده و در انتظار بارگذاری روی سرور است.';

  @override
  String get cacheUnavailable =>
      'حافظهٔ نهان محلی در دسترس نیست. وجود نسخهٔ آفلاین تضمین نمی‌شود.';

  @override
  String get cacheChanged =>
      'نسخهٔ محلی در نشست دیگری تغییر کرده است. پیش از همگام‌سازی پایگاه داده را دوباره باز کنید. هیچ نسخه‌ای بازنویسی نشد.';

  @override
  String get unlockFromCache => 'باز کردن نسخهٔ محلی بدون تماس با سرور';

  @override
  String get cacheSyncFailed =>
      'همگام‌سازی ناموفق بود. نسخهٔ محلی حفظ شده است.';

  @override
  String get unlockChooseAgain => 'انتخاب دوبارهٔ فایل';

  @override
  String get groupCreate => 'گروه جدید';

  @override
  String get groupEdit => 'ویرایش گروه';

  @override
  String get iconImport => 'وارد کردن تصویر';

  @override
  String get iconCustom => 'آیکون سفارشی';

  @override
  String get databasesClose => 'بستن پایگاه داده';

  @override
  String get databasesMove => 'انتقال به پایگاه دادهٔ دیگر';

  @override
  String get databasesMoveIncomplete =>
      'نسخهٔ کپی ذخیره شد، اما حذف مورد اصلی ممکن نشد.';

  @override
  String get databasesCopy => 'کپی در پایگاه دادهٔ دیگر';

  @override
  String get linkedDatabaseFailure =>
      'باز کردن پایگاه دادهٔ پیوندشده ممکن نشد. اگر روی سرور است، ابتدا آن را دستی باز کنید و اطلاعات ورود را ذخیره کنید.';

  @override
  String get linkedDatabaseAdd => 'افزودن پایگاه دادهٔ پیوندشده';

  @override
  String get linkedDatabaseAddHint =>
      'یک پایگاه دادهٔ باز دیگر را پیوند می‌دهد تا هم‌زمان با این پایگاه داده قفل آن هم خودکار باز شود.';

  @override
  String get linkedDatabasePassword =>
      'گذرواژهٔ پایگاه دادهٔ پیوندشده (در این پایگاه داده ذخیره می‌شود)';

  @override
  String get linkedDatabaseDeviceWarning =>
      'این پیوند شامل قواعد مختص دستگاه است. با دادن اجازه، پیوند در این دستگاه فعال می‌شود.';

  @override
  String get linkedDatabaseTitle => 'پایگاه دادهٔ پیوندشده باز شود؟';

  @override
  String linkedDatabaseBody(String database, String keyFile) {
    return 'اجازهٔ دسترسی به $database داده شود؟ فایل کلید: $keyFile. مجوز این پیوند به خاطر سپرده می‌شود.';
  }

  @override
  String get linkedDatabaseAllow => 'اجازه دادن';

  @override
  String get databasesTitle => 'پایگاه‌های دادهٔ باز';

  @override
  String get databasesOpenAnother => 'باز کردن پایگاه دادهٔ دیگر';

  @override
  String get searchGoToGroup => 'رفتن به گروه';

  @override
  String get groupName => 'نام گروه';

  @override
  String get groupNameRequired => 'نامی برای گروه وارد کنید.';

  @override
  String get groupDelete => 'حذف گروه';

  @override
  String get groupDeleteToBin =>
      'این گروه و تمام محتوای آن به سطل زباله منتقل شوند؟';

  @override
  String get groupDeletePermanent =>
      'این گروه و تمام محتوای آن برای همیشه حذف شوند؟ این کار برگشت‌پذیر نیست.';

  @override
  String get itemMoveTitle => 'انتقال';

  @override
  String get itemNoDestination => 'گروهی برای مقصد در دسترس نیست.';

  @override
  String get itemRestore => 'بازیابی';

  @override
  String get itemDuplicate => 'تکثیر';

  @override
  String get itemDuplicateSuffix => 'کپی';

  @override
  String get errorItemOperation =>
      'انجام این کار برای این مورد یا گروه مقصد مجاز نیست.';

  @override
  String get errorFieldReference => 'یافتن مقدار ارجاع فیلد ممکن نشد.';

  @override
  String get searchOptions => 'گزینه‌های جستجو';

  @override
  String get searchFieldTitle => 'عنوان';

  @override
  String get searchFieldUserName => 'نام کاربری';

  @override
  String get searchFieldUrl => 'URL';

  @override
  String get searchFieldPassword => 'گذرواژه';

  @override
  String get searchFieldNotes => 'یادداشت‌ها';

  @override
  String get searchFieldOther => 'سایر فیلدها';

  @override
  String get searchFieldTags => 'برچسب‌ها';

  @override
  String get searchFieldGroup => 'نام گروه';

  @override
  String get searchCaseSensitive => 'حساس به بزرگی و کوچکی حروف';

  @override
  String get searchExcludeExpired => 'نادیده گرفتن ورودی‌های منقضی‌شده';

  @override
  String get searchRegex => 'عبارت منظم';

  @override
  String get searchRegexError =>
      'عبارت نامعتبر است یا مهلت جستجو به پایان رسید.';

  @override
  String get searchRegexSubmit => 'برای اجرای عبارت، جستجو را ارسال کنید.';

  @override
  String get autofillSaveTitle => 'ذخیرهٔ اطلاعات ورود';

  @override
  String get autofillSaveDescription =>
      'پس از بررسی این جزئیات، یک ورودی جدید بسازید.';

  @override
  String get autofillSaveTarget => 'وب‌سایت یا برنامه';

  @override
  String get autofillSaveUser => 'نام کاربری';

  @override
  String get autofillSaveDatabase => 'پایگاه داده';

  @override
  String get autofillSavePassword => 'گذرواژه';

  @override
  String get autofillSaveConfirm => 'ایجاد ورودی';

  @override
  String get autofillSaveRetry =>
      'برای تلاش دوباره این صفحه را ببندید و فرم ورود را دوباره ارسال کنید.';

  @override
  String get groupAddTitle => 'افزودن';

  @override
  String get templatesInstall => 'افزودن الگوهای پیش‌فرض';

  @override
  String get templatesInstallHint =>
      'گروهی از الگوها با نمونه‌های آماده برای کارت، وای‌فای و مدارک شناسایی ایجاد می‌کند.';

  @override
  String get templateShowAllFields => 'نمایش همهٔ فیلدها';

  @override
  String get templatesInstallConfirm =>
      'الگوهای پیش‌فرضی که هنوز وجود ندارند به پایگاه داده اضافه شوند؟';

  @override
  String get templatesInstallSuccess => 'الگوهای پیش‌فرض آمادهٔ استفاده هستند.';

  @override
  String get templateGroup => 'الگوها';

  @override
  String get templateIdCard => 'کارت شناسایی';

  @override
  String get templateWlan => 'شبکهٔ محلی بی‌سیم';

  @override
  String get templateNote => 'یادداشت امن';

  @override
  String get templateCreditCard => 'کارت اعتباری';

  @override
  String get templateMembership => 'عضویت';

  @override
  String get templateNumber => 'شماره';

  @override
  String get templateName => 'نام';

  @override
  String get templatePlace => 'محل صدور';

  @override
  String get templateIssueDate => 'تاریخ صدور';

  @override
  String get templateHolder => 'دارندهٔ کارت';

  @override
  String get entryTemplateEmpty => 'ورودی جدید';

  @override
  String get entryMoreTemplates => 'الگوهای بیشتر...';

  @override
  String get settingsExpireTan => 'منقضی کردن ورودی‌های TAN هنگام باز کردن';

  @override
  String get settingsExpireTanHint =>
      'با باز شدن جزئیات TAN، آن را به‌عنوان استفاده‌شده علامت بزنید.';

  @override
  String get entryEditTotpScan => 'اسکن کد QR';

  @override
  String get entryEditTotpScanError =>
      'دوربین در دسترس نیست. مجوزها را بررسی کنید و دوباره تلاش کنید.';

  @override
  String get entryColor => 'رنگ';

  @override
  String get entryColorNone => 'هیچ‌کدام';

  @override
  String entryColorIndicator(String color) {
    return 'رنگ: $color';
  }

  @override
  String get entryColorRed => 'قرمز';

  @override
  String get entryColorOrange => 'نارنجی';

  @override
  String get entryColorYellow => 'زرد';

  @override
  String get entryColorGreen => 'سبز';

  @override
  String get entryColorTeal => 'سبزآبی';

  @override
  String get entryColorBlue => 'آبی';

  @override
  String get entryColorPurple => 'بنفش';

  @override
  String get entryColorPink => 'صورتی';

  @override
  String get entryColorBrown => 'قهوه‌ای';

  @override
  String get entryColorGray => 'خاکستری';

  @override
  String get settingsLockInBackground => 'قفل در پس‌زمینه';

  @override
  String get settingsLockInBackgroundHint =>
      'با رفتن به برنامه‌ای دیگر، پایگاه داده قفل شود. فعالیت‌های سیستمی‌ای که خود برنامه باز می‌کند از این قاعده مستثنا هستند.';

  @override
  String get generatorSaveAsEntry => 'ذخیره به‌عنوان ورودی جدید';

  @override
  String get generatorChooseGroup => 'انتخاب گروه مقصد';

  @override
  String get checkAllGood => 'همه‌چیز خوب است';

  @override
  String get checkImprove => 'قابل بهبود است';

  @override
  String get checkAttention => 'نیاز به توجه دارد';

  @override
  String get checkEmpty => 'گذرواژه‌ای برای بررسی وجود ندارد';

  @override
  String checkSummary(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count گذرواژه بررسی شد',
      one: '$count گذرواژه بررسی شد',
    );
    return '$_temp0. بررسی در همین دستگاه و فقط در حافظه انجام شد.';
  }

  @override
  String get checkDuplicates => 'تکراری‌ها';

  @override
  String get checkWeak => 'ضعیف';

  @override
  String get checkOtherProtected => 'سایر فیلدهای محافظت‌شده';

  @override
  String checkExclusions(String references) {
    return 'موارد مستثنا: ورودی‌های سطل زباله، الگوها، فیلدهای خالی، TOTP و ارجاع‌های $references.';
  }

  @override
  String checkSharedCount(int count) {
    return 'در $count ورودی مشترک است';
  }

  @override
  String get checkVeryWeak => 'بسیار ضعیف';

  @override
  String get checkWeakLevel => 'ضعیف';

  @override
  String get checkTooShort => 'بسیار کوتاه';

  @override
  String get checkDigitsOnly => 'فقط رقم';

  @override
  String get checkLowVariety => 'تنوع کم یا تکرار';

  @override
  String get checkCommonPattern => 'الگو یا واژهٔ رایج';

  @override
  String get checkLimitedComplexity => 'پیچیدگی محدود';

  @override
  String get checkProtectedExplanation =>
      'طول یا قالب عددی PIN، ‏CVV و کدهای ثانویه را معمولاً سرویس تعیین می‌کند. فقط در جایی که مقدار بلندتر یا یکتا مجاز است آن‌ها را تغییر دهید.';

  @override
  String get checkReused => 'مقدار تکراری';

  @override
  String get changeKeyCurrentPassword => 'گذرواژهٔ اصلی فعلی';

  @override
  String get changeKeyCurrentRequired => 'گذرواژهٔ فعلی را وارد کنید.';

  @override
  String get changeKeyWrongCurrentPassword => 'گذرواژهٔ فعلی اشتباه است.';

  @override
  String get autofillNoFillableFields =>
      'این ورودی برای فیلدهای درخواستی برنامه یا وب‌سایت مقداری ندارد. نام کاربری یا گذرواژه‌ای اضافه کنید و دوباره تلاش کنید.';

  @override
  String get dialogSaveUnencryptedTitle => 'ذخیره بدون رمزگذاری';

  @override
  String get dialogRestoreVersionTitle => 'بازیابی نسخه';

  @override
  String get dialogDeleteVersionTitle => 'حذف نسخه';

  @override
  String get dialogDiscardBody =>
      'اگر بدون ذخیره خارج شوید، تغییرات شما از بین می‌رود.';

  @override
  String get dialogGroupBody => 'نام و آیکون گروه را انتخاب کنید.';

  @override
  String get dialogLinkedDatabaseBody =>
      'پایگاه دادهٔ موردنظر برای پیوند را انتخاب و گذرواژهٔ آن را وارد کنید.';

  @override
  String get dialogRemoteCredentialsBody =>
      'برای اتصال به سرور اطلاعات ورودتان را وارد کنید.';

  @override
  String get dialogProfileBody => 'نامی برای ذخیرهٔ این گزینه‌ها انتخاب کنید.';

  @override
  String get dialogFill => 'تکمیل';

  @override
  String get dialogAdd => 'افزودن';

  @override
  String get iconImportTooLarge =>
      'حجم تصویر اصلی از حد 15 MB بیشتر است. فایل کوچک‌تری انتخاب کنید.';

  @override
  String get iconImportUnsupported =>
      'این فایل به‌عنوان تصویر پیکسلی قابل رمزگشایی نیست. PNG، ‏JPEG یا WebP انتخاب کنید.';

  @override
  String get iconImportReadError =>
      'خواندن فایل ممکن نشد. شاید فایل در دسترس نباشد یا ارائه‌دهنده اجازهٔ دسترسی نداده باشد. دوباره آن را انتخاب کنید.';

  @override
  String get iconImportOutputError =>
      'ساخت آیکون PNG ‏(96 × 96، حداکثر 1 MB) ممکن نشد. تصویر دیگری را امتحان کنید.';

  @override
  String get iconCropTitle => 'برش آیکون';

  @override
  String get iconCropBody =>
      'برای کادربندی یک آیکون مربعی، تصویر را جابه‌جا و بزرگ‌نمایی کنید.';

  @override
  String get iconCropConfirm => 'استفاده از برش';

  @override
  String get iconCropZoomIn => 'بزرگ‌نمایی';

  @override
  String get iconCropZoomOut => 'کوچک‌نمایی';

  @override
  String get generatorCombined => 'ترکیبی';

  @override
  String get generatorSuffix => 'پسوند تصادفی';

  @override
  String get generatorAdvanced => 'گزینه‌های پیشرفته';

  @override
  String get generatorStrengthLow => 'آنتروپی کم';

  @override
  String get generatorStrengthMedium => 'آنتروپی متوسط';

  @override
  String get generatorStrengthHigh => 'آنتروپی زیاد';

  @override
  String get generatorProfileSimple => '۱۲ نویسه از حروف و رقم‌ها';

  @override
  String get generatorProfileSpecial => '۱۲ نویسه همراه با نماد و پرانتز';

  @override
  String get generatorProfileLong => '۶۴ نویسه از همهٔ گروه‌ها';

  @override
  String get generatorProfileWords => '۷ واژه با حروف کوچک از فهرست EFF';

  @override
  String get generatorProfileCombined => '۵ واژه با حرف آغازین بزرگ + ۲ نویسه';

  @override
  String get generatorRequiredCharacters => 'نویسه‌های الزامی';

  @override
  String get generatorRequiredCharactersHint =>
      'هر نویسهٔ متمایز گنجانده می‌شود، حتی اگر شبیه نویسهٔ دیگری باشد.';

  @override
  String get generatorCustomSeparator => 'جداکنندهٔ سفارشی';

  @override
  String get recycleBinEmpty => 'خالی کردن سطل زباله';

  @override
  String get recycleBinEmptyDescription =>
      'همهٔ ورودی‌ها و زیرگروه‌های سطل زباله برای همیشه حذف می‌شوند. این کار برگشت‌پذیر نیست.';

  @override
  String get recycleBinEmptyConfirm => 'خالی کردن';

  @override
  String get errorSaveRecovery =>
      'ممکن است فایل اصلی ناقص یا آسیب‌دیده باشد. پیش از بستن، نسخهٔ رمزگذاری‌شدهٔ تأییدشده را صادر کنید. در Android یک نسخهٔ خصوصی بازیابی تا تأیید ذخیره‌سازی نگه داشته می‌شود.';
}
