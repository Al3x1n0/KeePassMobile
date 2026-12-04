// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Urdu (`ur`).
class AppLocalizationsUr extends AppLocalizations {
  AppLocalizationsUr([String locale = 'ur']) : super(locale);

  @override
  String get templatesEmpty =>
      'کوئی سانچہ نہیں ہے۔ + سے نیا بنائیں یا ترتیبات سے طے شدہ سانچے شامل کریں۔';

  @override
  String get generateKeyFile => 'کلید کی فائل بنائیں';

  @override
  String get errorCreateKeyFile =>
      'کلید کی فائل محفوظ کر کے اس کی تصدیق نہیں ہو سکی۔';

  @override
  String get settingsLanguage => 'زبان';

  @override
  String get settingsLanguageSystem => 'سسٹم';

  @override
  String get appTitle => 'KeePassMobile';

  @override
  String get navigationHome => 'ہوم';

  @override
  String get navigationGenerate => 'بنائیں';

  @override
  String get navigationCheck => 'جانچ';

  @override
  String get demoDatabaseSubtitle => 'نمونہ ڈیٹابیس · پاس ورڈ: demo1234';

  @override
  String get demoDatabasePassword => 'نمونے کا پاس ورڈ: demo1234';

  @override
  String get demoDatabaseRemoveTitle => 'نمونہ ڈیٹابیس ہٹائیں';

  @override
  String get demoDatabaseRemoveMessage =>
      'نمونہ ڈیٹابیس ہٹا دیں؟ اسے دوبارہ بحال نہیں کیا جا سکے گا۔';

  @override
  String get demoDatabaseRemoveWithRecents =>
      '”حالیہ فائلیں یاد رکھیں“ بند کرنے سے نمونہ ڈیٹابیس بھی ہٹ جائے گا اور بحال نہیں ہو سکے گا۔ جاری رکھیں؟';

  @override
  String get demoDatabaseRemoveConfirm => 'تصدیق کریں';

  @override
  String get fileSelectTitle => 'ڈیٹابیس کھولیں';

  @override
  String get fileSelectOpenMenu => 'ڈیٹابیس کے اقدامات';

  @override
  String get fileSelectOpenFile => 'فائل کھولیں';

  @override
  String get fileSelectNewDatabase => 'نیا ڈیٹابیس';

  @override
  String get fileSelectRecentFiles => 'حالیہ فائلیں';

  @override
  String get fileSelectNoRecent =>
      'کوئی حالیہ فائل نہیں۔ شروع کرنے کے لیے KeePass ڈیٹابیس (.kdbx) کھولیں۔';

  @override
  String get fileSelectRemove => 'حالیہ فائلوں سے ہٹائیں';

  @override
  String get remoteOpenTitle => 'سرور سے کھولیں';

  @override
  String get remoteServerType => 'سرور کی قسم';

  @override
  String get remoteServerWebDav => 'WebDAV';

  @override
  String get remoteServerNextcloud => 'Nextcloud';

  @override
  String get remoteServerOwnCloud => 'ownCloud';

  @override
  String get remoteAddress => 'پتہ';

  @override
  String get remoteAddressHintWebDav => 'https://server/folder/';

  @override
  String get remoteAddressHintCloud => 'https://server';

  @override
  String get remoteUserName => 'صارف نام';

  @override
  String get remotePassword => 'پاس ورڈ';

  @override
  String get remoteRemember => 'لاگ اِن کی تفصیلات یاد رکھیں';

  @override
  String get remoteRememberHint =>
      'یہ تفصیلات آلے کے محفوظ ذخیرے میں رکھی جائیں گی، ورنہ ہر بار فائل کھولنے پر پوچھی جائیں گی۔';

  @override
  String get remoteConnect => 'منسلک کریں';

  @override
  String get remoteUp => 'بالائی فولڈر';

  @override
  String get remoteEmptyFolder => 'خالی فولڈر';

  @override
  String get remoteCancel => 'منسوخ کریں';

  @override
  String get remoteSignIn => 'سائن اِن کریں';

  @override
  String remoteCredentialsTitle(String server) {
    return '$server پر سائن اِن کریں';
  }

  @override
  String get remoteCredentialsFailed =>
      'سرور نے صارف نام یا پاس ورڈ مسترد کر دیا۔';

  @override
  String get remoteCertificateTitle => 'نامعلوم سرٹیفکیٹ';

  @override
  String remoteCertificateBody(String server) {
    return 'سسٹم $server کا سرٹیفکیٹ نہیں پہچانتا۔ اسے صرف تب قبول کریں جب درج ذیل SHA-256 فنگرپرنٹ آپ کے سرور کے سرٹیفکیٹ کے فنگرپرنٹ سے ملتا ہو:';
  }

  @override
  String get remoteCertificateAccept => 'قبول کریں';

  @override
  String get errorRemoteAuth => 'سرور نے صارف نام یا پاس ورڈ مسترد کر دیا۔';

  @override
  String get errorRemoteUnreachable =>
      'سرور تک رسائی نہیں ہو سکی۔ کنکشن اور پتہ چیک کریں۔';

  @override
  String get errorRemoteNotFound => 'سرور پر فائل یا فولڈر نہیں ملا۔';

  @override
  String errorRemoteServer(int status) {
    return 'سرور نے خرابی کی اطلاع دی ($status)۔';
  }

  @override
  String get errorRemoteInsecure =>
      'https:// والا پتہ استعمال کریں۔ کنکشن کا مرموز ہونا ضروری ہے۔';

  @override
  String get errorRemoteCanceled => 'سرور تک رسائی منسوخ کر دی گئی۔';

  @override
  String get errorRemoteAddress => 'پتہ درست نہیں۔';

  @override
  String get unlockPassword => 'مرکزی پاس ورڈ';

  @override
  String get unlockShowPassword => 'پاس ورڈ دکھائیں';

  @override
  String get unlockHidePassword => 'پاس ورڈ چھپائیں';

  @override
  String get unlockKeyFile => 'کلید کی فائل';

  @override
  String get unlockNoKeyFile => 'کلید کی کوئی فائل نہیں';

  @override
  String get unlockChooseKeyFile => 'کلید کی فائل چنیں';

  @override
  String get unlockRemoveKeyFile => 'کلید کی فائل ہٹائیں';

  @override
  String get unlockButton => 'قفل کھولیں';

  @override
  String get unlockInProgress => 'قفل کھل رہا ہے…';

  @override
  String get errorInvalidCredentials => 'پاس ورڈ یا کلید کی فائل غلط ہے۔';

  @override
  String get errorFileCorrupted => 'فائل خراب ہے یا KeePass ڈیٹابیس نہیں ہے۔';

  @override
  String get errorUnsupported =>
      'ڈیٹابیس کا فارمیٹ یا الگورتھم قابلِ استعمال نہیں۔';

  @override
  String get errorFileTooLarge => 'فائل کا حجم 128 MiB کی حد سے زیادہ ہے۔';

  @override
  String get errorDatabasePayloadTooLarge =>
      'ڈیٹابیس کا حجم ڈی کمپریس کرنے کے بعد حد سے بڑھ جاتا ہے۔';

  @override
  String get errorDatabaseKdfTooCostly =>
      'کلید اخذ کرنے کی ترتیبات کے لیے دستیاب حد سے زیادہ میموری یا حسابی طاقت درکار ہے۔';

  @override
  String get errorKeyFileUnavailable =>
      'کلید کی فائل پڑھی نہیں جا سکی۔ دوبارہ چنیں۔';

  @override
  String get errorFileUnavailable =>
      'ڈیٹابیس پڑھا نہیں جا سکا۔ فائل دوبارہ کھولیں۔';

  @override
  String get errorGeneric => 'ڈیٹابیس نہیں کھل سکا۔';

  @override
  String get groupLock => 'ڈیٹابیس مقفل کریں';

  @override
  String get groupEmpty => 'یہ گروپ خالی ہے۔';

  @override
  String get entryUntitled => '(بلا عنوان)';

  @override
  String get cancel => 'منسوخ کریں';

  @override
  String get saving => 'محفوظ ہو رہا ہے…';

  @override
  String get searchTitle => 'تلاش';

  @override
  String get searchHint => 'اندراجات تلاش کریں';

  @override
  String get searchClear => 'تلاش صاف کریں';

  @override
  String get searchNoResults => 'کوئی اندراج نہیں ملا۔';

  @override
  String get favoritesTitle => 'پسندیدہ';

  @override
  String get recentPasswordsTitle => 'حالیہ پاس ورڈ';

  @override
  String get settingsRecentPasswordsHint =>
      'کسی اندراج سے فیلڈ یا OTP کوڈ نقل کرنے پر اسے ہوم پر دکھائیں۔';

  @override
  String get settingsRecentPasswordLimit => 'حالیہ پاس ورڈ کی تعداد';

  @override
  String get favoritesEmpty => 'کوئی پسندیدہ اندراج نہیں۔';

  @override
  String get entryFavoriteAdd => 'پسندیدہ میں شامل کریں';

  @override
  String get entryFavoriteRemove => 'پسندیدہ سے ہٹائیں';

  @override
  String get groupAddEntry => 'اندراج یا گروپ شامل کریں';

  @override
  String get entryTitle => 'عنوان';

  @override
  String get entryUserName => 'صارف نام';

  @override
  String get entryPassword => 'پاس ورڈ';

  @override
  String get entryUrl => 'URL';

  @override
  String get entryOverrideUrl => 'متبادل URL';

  @override
  String get entryNotes => 'نوٹس';

  @override
  String entryCopy(String field) {
    return '$field نقل کریں';
  }

  @override
  String get entryShow => 'دکھائیں';

  @override
  String get entryHide => 'چھپائیں';

  @override
  String get entryHiddenValue => 'پوشیدہ قدر';

  @override
  String entryCopied(int seconds) {
    String _temp0 = intl.Intl.pluralLogic(
      seconds,
      locale: localeName,
      other: 'نقل ہو گیا۔ کلپ بورڈ $seconds سیکنڈ بعد صاف ہو جائے گا۔',
      one: 'نقل ہو گیا۔ کلپ بورڈ ایک سیکنڈ بعد صاف ہو جائے گا۔',
    );
    return '$_temp0';
  }

  @override
  String get entryEdit => 'ترمیم کریں';

  @override
  String get entryDelete => 'حذف کریں';

  @override
  String itemsSelected(int count) {
    return '$count منتخب';
  }

  @override
  String get itemsSelectAll => 'سب منتخب کریں';

  @override
  String get itemsSelectAllShort => 'سب منتخب کریں';

  @override
  String get itemsDeleteRecycle =>
      'منتخب آئٹمز اور ان کے مندرجات ردی کی ٹوکری میں منتقل کریں؟';

  @override
  String get itemsDeletePermanent =>
      'منتخب آئٹمز اور ان کے مندرجات مستقل طور پر حذف کریں؟ یہ عمل واپس نہیں ہو سکتا۔';

  @override
  String get entryDeleteConfirmRecycle =>
      'یہ اندراج حذف کریں؟ اسے ردی کی ٹوکری میں منتقل کر دیا جائے گا۔';

  @override
  String get entryDeleteConfirmPermanent =>
      'یہ اندراج مستقل طور پر حذف کریں؟ یہ عمل واپس نہیں ہو سکتا۔';

  @override
  String get entryEditTitleNew => 'نیا اندراج';

  @override
  String get entryEditTitle => 'اندراج میں ترمیم';

  @override
  String get entryEditSave => 'محفوظ کریں';

  @override
  String get entryEditAddField => 'فیلڈ شامل کریں';

  @override
  String get entryEditFieldName => 'فیلڈ کا نام';

  @override
  String get entryEditFieldValue => 'قدر';

  @override
  String get entryEditFieldProtected => 'محفوظ';

  @override
  String get entryEditRemoveField => 'فیلڈ ہٹائیں';

  @override
  String get entryEditFieldNameRequired => 'نام درج کریں';

  @override
  String get entryEditFieldNameDuplicate => 'یہ نام پہلے سے استعمال ہو رہا ہے';

  @override
  String get entryEditFieldNameReserved =>
      'یہ نام ایک معیاری فیلڈ کے لیے مختص ہے';

  @override
  String get entryEditDiscardTitle => 'اپنی تبدیلیاں ترک کریں؟';

  @override
  String get entryEditDiscard => 'ترک کریں';

  @override
  String get entryEditKeepEditing => 'یہیں رہیں';

  @override
  String get errorSaveUnavailable =>
      'فائل تک اب رسائی نہیں ہے۔ آپ کی تبدیلیاں محفوظ نہیں ہوئیں۔';

  @override
  String get errorSaveFailed =>
      'محفوظ کرنا ناکام رہا۔ آپ کی تبدیلیاں محفوظ نہیں ہوئیں۔';

  @override
  String get errorSaveBusy => 'فائل پہلے ہی محفوظ ہو رہی ہے۔';

  @override
  String get errorSaveLocked => 'ڈیٹابیس مقفل ہو گیا ہے۔';

  @override
  String get entryEditGenerate => 'پاس ورڈ بنائیں';

  @override
  String get entryTotp => 'TOTP';

  @override
  String entryTotpRemaining(int seconds) {
    return '$seconds سیکنڈ';
  }

  @override
  String get entryTotpInvalid => 'TOTP کی ترتیبات درست نہیں۔';

  @override
  String get generatorTitle => 'پاس ورڈ جنریٹر';

  @override
  String get generatorUse => 'استعمال کریں';

  @override
  String get generatorRegenerate => 'دوبارہ بنائیں';

  @override
  String generatorEntropy(int bits) {
    return 'اینٹروپی: $bits بِٹ';
  }

  @override
  String get generatorInvalid =>
      'حروف کی کم از کم ایک قسم یا الفاظ کی تعداد چنیں۔';

  @override
  String get generatorNoValue => 'نیا پاس ورڈ بنائیں';

  @override
  String get generatorProfile => 'پروفائل';

  @override
  String get generatorProfileCustom => 'اپنی مرضی کا';

  @override
  String get generatorCharacters => 'حروف';

  @override
  String get generatorLength => 'لمبائی';

  @override
  String get generatorUpperCase => 'بڑے حروف (A-Z)';

  @override
  String get generatorLowerCase => 'چھوٹے حروف (a-z)';

  @override
  String get generatorDigits => 'ہندسے (0-9)';

  @override
  String get generatorMinus => 'منفی کا نشان (-)';

  @override
  String get generatorUnderline => 'انڈر اسکور (_)';

  @override
  String get generatorSpace => 'خالی جگہ';

  @override
  String get generatorSpecials => 'خصوصی علامات';

  @override
  String get generatorSpecialsExtended => 'اضافی خصوصی علامات';

  @override
  String generatorBrackets(String chars) {
    return 'قوسین ($chars)';
  }

  @override
  String generatorExcludeLookAlike(String chars) {
    return 'ملتے جلتے حروف نکال دیں ($chars)';
  }

  @override
  String get generatorAtLeastOne => 'ہر گروپ سے کم از کم ایک حرف';

  @override
  String get generatorPassphrase => 'پاس فریز';

  @override
  String get generatorWordCount => 'الفاظ کی تعداد';

  @override
  String get generatorSeparator => 'جداکار';

  @override
  String get generatorCaseLower => 'چھوٹے حروف';

  @override
  String get generatorCaseUpper => 'بڑے حروف';

  @override
  String get generatorCasePascal => 'پہلا حرف بڑا';

  @override
  String get settingsTitle => 'ترتیبات';

  @override
  String get settingsDatabase => 'ڈیٹابیس';

  @override
  String get settingsSecurity => 'سلامتی';

  @override
  String get settingsDisplay => 'ظاہری شکل';

  @override
  String get settingsFiles => 'فائلیں';

  @override
  String get settingsSourceCode => 'سورس کوڈ';

  @override
  String get settingsSourceCodeHost => 'GitHub';

  @override
  String get settingsPrivacyPolicy => 'رازداری کی پالیسی';

  @override
  String get settingsAbout => 'تعارف';

  @override
  String get settingsAppVersion => 'ایپ کا ورژن';

  @override
  String get settingsClipboardTimeout => 'کلپ بورڈ صاف کرنے کا وقفہ';

  @override
  String get settingsLockTimeout => 'غیر فعال رہنے پر مقفل کریں';

  @override
  String get settingsLockNever => 'کبھی نہیں';

  @override
  String settingsSeconds(int seconds) {
    String _temp0 = intl.Intl.pluralLogic(
      seconds,
      locale: localeName,
      other: '$seconds سیکنڈ',
      one: 'ایک سیکنڈ',
    );
    return '$_temp0';
  }

  @override
  String settingsMinutes(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes منٹ',
      one: 'ایک منٹ',
    );
    return '$_temp0';
  }

  @override
  String get settingsLockOnScreenOff => 'اسکرین بند ہونے پر مقفل کریں';

  @override
  String get settingsLockOnScreenOffHint =>
      'iOS پر آلہ مقفل ہونے کے ساتھ ڈیٹابیس صرف تب مقفل ہوتا ہے جب پاس کوڈ مقرر ہو۔';

  @override
  String get settingsSecureScreen => 'اسکرین کا تحفظ';

  @override
  String get screenProtectionWarning =>
      'اسکرین کا تحفظ فعال نہیں ہو سکا۔ جاری رکھنے پر آپ کا ڈیٹابیس اسکرین شاٹ یا اسکرین ریکارڈنگ میں آ سکتا ہے۔';

  @override
  String get screenProtectionContinue => 'خطرہ قبول کر کے جاری رکھیں';

  @override
  String get settingsSecureScreenHint =>
      'اسکرین شاٹس اور ریکارڈنگ روکتا ہے اور حالیہ ایپس میں پیش منظر چھپاتا ہے۔';

  @override
  String get settingsOpenNotification => 'کھلے ڈیٹابیس کی اطلاع';

  @override
  String get settingsOpenNotificationHint =>
      'ڈیٹابیس کھلا ہو تو اسے مقفل کرنے کے اختیار کے ساتھ اطلاع دکھائیں۔';

  @override
  String get settingsAutofill => 'خودکار اندراج';

  @override
  String get settingsAutofillOn => 'KeePassMobile خودکار اندراج کی سروس ہے';

  @override
  String get settingsAutofillOff =>
      'سسٹم کی ترتیبات میں KeePassMobile چننے کے لیے تھپتھپائیں';

  @override
  String get autofillChooseDatabase => 'ڈیٹابیس چنیں';

  @override
  String get autofillNoRecentFiles =>
      'کوئی حالیہ ڈیٹابیس نہیں۔ پہلے KeePassMobile میں ڈیٹابیس کھولیں۔';

  @override
  String get autofillClose => 'بند کریں';

  @override
  String get autofillPickTitle => 'اندراج چنیں';

  @override
  String autofillFor(String target) {
    return '$target کے لیے';
  }

  @override
  String get autofillMatches => 'اس ایپ یا سائٹ کے اندراجات';

  @override
  String autofillSiteInApp(String domain, String app) {
    return '$app میں $domain';
  }

  @override
  String get autofillApproximateTitle => 'وصول کنندہ کی تصدیق کریں';

  @override
  String autofillApproximateBody(String entry, String target) {
    return '”$entry“ صرف متعلقہ ڈومین یا تلاش کے متن سے ملا ہے۔ اس کی لاگ اِن تفصیلات $target میں بھریں؟';
  }

  @override
  String autofillAppIdentityWarning(String entry, String app) {
    return '”$entry“ کا تعلق $app سے ہے۔ اس کی لاگ اِن تفصیلات بھرنے سے پہلے تصدیق کریں کہ آپ اس نصب شدہ ایپ کو پہچانتے ہیں۔';
  }

  @override
  String get autofillFillAndRememberApp => 'یاد رکھیں';

  @override
  String get autofillSaveAndRememberApp => 'اندراج بنائیں اور ایپ یاد رکھیں';

  @override
  String get autofillRememberAppSignature =>
      '”یاد رکھیں“ چننے سے تفصیلات ابھی بھر جائیں گی اور آئندہ استعمال کے لیے ایپ کا دستخطی سرٹیفکیٹ اس آلے پر محفوظ ہو جائے گا۔';

  @override
  String get autofillNoMatches =>
      'کوئی اندراج نہیں ملا۔ نیچے ڈیٹابیس میں تلاش کریں۔';

  @override
  String get autofillSearchAll => 'ڈیٹابیس میں تلاش کریں';

  @override
  String get autofillSearchHint => 'تلاش';

  @override
  String autofillDomainWarning(String app, String domain) {
    return '$app کا کہنا ہے کہ یہ $domain دکھا رہی ہے۔ کوئی دوسری ایپ بھی سائٹ کی لاگ اِن تفصیلات حاصل کرنے کے لیے یہی دعویٰ کر سکتی ہے۔ سائٹ کے اندراجات صرف تب استعمال کریں جب آپ کو ایپ پر بھروسا ہو۔';
  }

  @override
  String get autofillUseDomainOnce => 'اس بار سائٹ استعمال کریں';

  @override
  String get autofillUseDomainAlways => 'اس ایپ میں ہمیشہ سائٹ استعمال کریں';

  @override
  String get autofillRememberTitle => 'اندراج یاد رکھیں؟';

  @override
  String autofillRememberBody(String target, String entry, String field) {
    return '”$entry“ سے تفصیلات بھریں اور $target سے اس کا تعلق یاد رکھیں۔ اندراج میں $field فیلڈ شامل کر کے ڈیٹابیس محفوظ کیا جائے گا۔';
  }

  @override
  String get autofillFillOnly => 'صرف ایک بار';

  @override
  String get autofillFillAndRemember => 'یاد رکھیں';

  @override
  String get openNotificationChannel => 'کھلا ڈیٹابیس';

  @override
  String get openNotificationText => 'ڈیٹابیس کھلا ہے';

  @override
  String get openNotificationLock => 'مقفل کریں';

  @override
  String get settingsMaskPassword => 'پاس ورڈ چھپائیں';

  @override
  String get settingsMaskTotp => 'TOTP کوڈ چھپائیں';

  @override
  String get settingsShowGroupNameInSearch =>
      'تلاش کے نتائج میں گروپ کا نام دکھائیں';

  @override
  String get settingsShowGroupInEntry => 'اندراج کی تفصیل میں گروپ دکھائیں';

  @override
  String get settingsListTextSize => 'فہرست میں متن کا سائز';

  @override
  String get settingsSizeSmall => 'چھوٹا';

  @override
  String get settingsSizeMedium => 'درمیانہ';

  @override
  String get settingsSizeLarge => 'بڑا';

  @override
  String get entryGroup => 'گروپ';

  @override
  String get entryCreated => 'تاریخِ تخلیق';

  @override
  String get entryModified => 'آخری ترمیم';

  @override
  String get settingsShowUserName => 'فہرستوں میں صارف نام دکھائیں';

  @override
  String get settingsTheme => 'تھیم';

  @override
  String get settingsThemeSystem => 'سسٹم';

  @override
  String get settingsThemeLight => 'روشن';

  @override
  String get settingsThemeDark => 'تاریک';

  @override
  String get settingsRememberRecentFiles => 'حالیہ فائلیں یاد رکھیں';

  @override
  String get settingsRememberKeyFile => 'کلید کی فائل یاد رکھیں';

  @override
  String get createDatabaseTitle => 'نیا ڈیٹابیس';

  @override
  String get createDatabaseConfirm => 'پاس ورڈ کی تصدیق کریں';

  @override
  String get createDatabaseButton => 'ڈیٹابیس بنائیں';

  @override
  String get createDatabaseInProgress => 'بن رہا ہے…';

  @override
  String get createDatabaseKeyRequired =>
      'پاس ورڈ درج کریں یا کلید کی فائل چنیں۔';

  @override
  String get createDatabaseMismatch => 'پاس ورڈ ایک جیسے نہیں۔';

  @override
  String get createDatabaseInfo =>
      'ڈیٹابیس میں KDBX 4، AES-256 اور Argon2id (64 MiB) استعمال ہوتے ہیں۔ اگلے مرحلے میں محفوظ کرنے کا مقام چنیں۔';

  @override
  String get errorCreateFailed =>
      'ڈیٹابیس نہیں بن سکا۔ کوئی فائل نہیں کھولی گئی۔';

  @override
  String get groupMore => 'مزید اختیارات';

  @override
  String get groupSort => 'ترتیب دیں';

  @override
  String get groupSortAscending => 'نام: A–Z';

  @override
  String get groupSortDescending => 'نام: Z–A';

  @override
  String get groupSortDatabase => 'ڈیٹابیس کی ترتیب';

  @override
  String get groupSortModification => 'آخری ترمیم: تازہ ترین پہلے';

  @override
  String get groupSortCreation => 'تاریخِ تخلیق: قدیم ترین پہلے';

  @override
  String get dbSettingsTitle => 'ڈیٹابیس کی ترتیبات';

  @override
  String get dbSettingsTemplatesGroup => 'اندراج کے سانچوں کا گروپ';

  @override
  String get dbSettingsTemplatesNone => 'کوئی نہیں';

  @override
  String get dbSettingsName => 'ڈیٹابیس کا نام';

  @override
  String get dbSettingsRootGroupName => 'بنیادی گروپ کا نام';

  @override
  String get dbSettingsDefaultUserName => 'طے شدہ صارف نام';

  @override
  String get dbSettingsRecycleBin => 'ردی کی ٹوکری';

  @override
  String get dbSettingsHistoryMaxItems =>
      'اندراج کی تاریخ میں محفوظ ورژنز کی تعداد';

  @override
  String get dbSettingsHistoryMaxSize =>
      'اندراج کی تاریخ کا زیادہ سے زیادہ حجم (MiB)';

  @override
  String get dbSettingsEmptyUnlimited => 'خالی چھوڑیں تو کوئی حد نہیں';

  @override
  String dbSettingsEncryption(int version) {
    return 'رمزنگاری (KDBX $version)';
  }

  @override
  String get dbSettingsCipher => 'رمزنگاری کا طریقہ';

  @override
  String get dbSettingsKdf => 'کلید اخذ کرنے کا طریقہ';

  @override
  String get dbSettingsRounds => 'تبدیلی کے ادوار';

  @override
  String get dbSettingsMemory => 'میموری (MiB)';

  @override
  String get dbSettingsIterations => 'تکرار کی تعداد';

  @override
  String get dbSettingsParallelism => 'متوازی عمل (تھریڈز)';

  @override
  String get dbSettingsMeasure => 'کھلنے کا وقت ناپیں';

  @override
  String dbSettingsMeasured(String seconds) {
    return 'اس آلے پر کھلنے میں تقریباً $seconds سیکنڈ لگتے ہیں۔';
  }

  @override
  String dbSettingsRange(int min, int max) {
    return '$min سے $max تک کوئی قدر درج کریں۔';
  }

  @override
  String get dbSettingsSaved => 'ڈیٹابیس کی ترتیبات محفوظ ہو گئیں۔';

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
  String get changeKeyTitle => 'مرکزی کلید بدلیں';

  @override
  String get changeKeyNewPassword => 'نیا مرکزی پاس ورڈ';

  @override
  String get changeKeyButton => 'کلید بدلیں';

  @override
  String get changeKeyInProgress => 'کلید بدلی جا رہی ہے…';

  @override
  String get changeKeyInfo => 'تبدیلی کے بعد ڈیٹابیس صرف نئی کلید سے کھلے گا۔';

  @override
  String get changeKeyDone => 'مرکزی کلید بدل گئی۔';

  @override
  String get exportTitle => 'ایک نقل برآمد کریں';

  @override
  String exportDone(String name) {
    return 'مرموز نقل برآمد ہو گئی: $name';
  }

  @override
  String get entryEditTotpSetup => 'TOTP ترتیب دیں';

  @override
  String get entryEditTotpUri => 'otpauth:// کا URI';

  @override
  String get entryEditTotpHint =>
      'سروس کا فراہم کردہ otpauth:// پتہ چسپاں کریں، جو عموماً QR کوڈ کے پاس ہوتا ہے۔ یہ اندراج کی موجودہ TOTP ترتیبات کی جگہ لے لے گا۔';

  @override
  String get entryEditTotpInvalid => 'otpauth:// کا URI درست نہیں۔';

  @override
  String get entryEditTotpApply => 'لاگو کریں';

  @override
  String get generatorSaveProfile => 'پروفائل کے طور پر محفوظ کریں';

  @override
  String get generatorRemoveProfile => 'پروفائل ہٹائیں';

  @override
  String get generatorProfileName => 'پروفائل کا نام';

  @override
  String get generatorProfileReserved =>
      'یہ نام پہلے سے موجود ایک بلٹ اِن پروفائل کا ہے۔';

  @override
  String get fileSelectNotPersistent =>
      'یہ فائل صرف ایپ کھلی رہنے تک دستیاب ہے۔ بعد میں اسے دوبارہ چننا ہو گا۔';

  @override
  String get deviceBlockedTitle => 'آلہ محفوظ نہیں';

  @override
  String get deviceBlockedBody =>
      'روٹ یا جیل بریک کیے گئے یا غیر محفوظ ترتیبات والے آلے پر KeePassMobile استعمال نہیں ہو سکتا۔ آپ کے ڈیٹابیس کی حفاظت کے لیے ایپ مقفل رہے گی۔';

  @override
  String get entryIcon => 'آئیکن';

  @override
  String get entryEditChooseIcon => 'آئیکن چنیں';

  @override
  String entryEditIconNumber(int number) {
    return 'آئیکن $number';
  }

  @override
  String get entryExpires => 'میعاد ختم';

  @override
  String entryExpiresOn(String date) {
    return '$date کو میعاد ختم ہو گی';
  }

  @override
  String entryExpiredOn(String date) {
    return '$date کو میعاد ختم ہو گئی';
  }

  @override
  String get entryEditExpiryDate => 'میعاد ختم ہونے کی تاریخ';

  @override
  String get entryTags => 'ٹیگز';

  @override
  String get entryEditTagsHint => 'کاما یا سیمی کولن سے الگ کریں';

  @override
  String get entryHistory => 'سابقہ ورژن';

  @override
  String entryHistoryVersion(String date) {
    return '$date کا ورژن';
  }

  @override
  String entryHistoryReadOnly(String version) {
    return '$version، صرف پڑھنے کے لیے۔';
  }

  @override
  String get entryHistoryRestore => 'بحال کریں';

  @override
  String get entryHistoryDelete => 'ورژن حذف کریں';

  @override
  String get entryHistoryRestoreConfirm =>
      'یہ ورژن بحال کریں؟ موجودہ ورژن تاریخ میں برقرار رہے گا۔';

  @override
  String get entryHistoryDeleteConfirm =>
      'یہ ورژن تاریخ سے حذف کریں؟ یہ عمل واپس نہیں ہو سکتا۔';

  @override
  String get entryHistoryUndated => 'بغیر تاریخ کا ورژن';

  @override
  String get close => 'بند کریں';

  @override
  String get entryAttachments => 'منسلک فائلیں';

  @override
  String get entryEditAttachmentAdd => 'فائل منسلک کریں';

  @override
  String get entryEditAttachmentRemove => 'منسلک فائل ہٹائیں';

  @override
  String get entryEditAttachmentUnreadable => 'منتخب فائل پڑھی نہیں جا سکی۔';

  @override
  String entryEditAttachmentTooLarge(String size) {
    return 'فائل کا حجم $size کی حد سے زیادہ ہے۔';
  }

  @override
  String get entryEditAttachmentExistsTitle => 'فائل پہلے سے منسلک ہے';

  @override
  String entryEditAttachmentExists(String name) {
    return 'اس اندراج میں ”$name“ کے نام سے فائل پہلے سے منسلک ہے۔ اسے بدلیں یا دونوں رکھیں؟';
  }

  @override
  String get entryEditAttachmentReplace => 'بدلیں';

  @override
  String get entryEditAttachmentRename => 'دونوں رکھیں';

  @override
  String get entryAttachmentNoPreview =>
      'اس قسم کی فائل کا پیش منظر دستیاب نہیں۔';

  @override
  String entryAttachmentSave(String name) {
    return '$name محفوظ کریں';
  }

  @override
  String entryAttachmentSaveWarning(String name) {
    return '”$name“ بغیر رمزنگاری کے محفوظ ہو گی۔ ڈیٹابیس کی رمزنگاری اس فائل کو تحفظ نہیں دے گی اور جسے بھی فائل تک رسائی ہو گی وہ اسے پڑھ سکے گا۔ جاری رکھیں؟';
  }

  @override
  String get entryAttachmentSaveConfirm => 'محفوظ کریں';

  @override
  String entryAttachmentSaved(String name) {
    return 'منسلک فائل محفوظ ہو گئی: $name';
  }

  @override
  String get entryAttachmentSaveFailed => 'منسلک فائل محفوظ نہیں ہو سکی۔';

  @override
  String get entryUrlOpen => 'براؤزر میں کھولیں';

  @override
  String get entryUrlNotSupported =>
      'صرف http اور https پتے کھولے جا سکتے ہیں۔';

  @override
  String get entryUrlNoApp => 'یہ پتہ کھولنے کے لیے کوئی ایپ نہیں۔';

  @override
  String get unlockBiometric => 'بایومیٹرکس سے قفل کھولیں';

  @override
  String get biometricPromptTitle => 'ڈیٹابیس کا قفل کھولیں';

  @override
  String get biometricPromptCancel => 'پاس ورڈ استعمال کریں';

  @override
  String get biometricEnableTitle => 'بایومیٹرک ان لاک فعال کریں';

  @override
  String get biometricUpdateTitle => 'بایومیٹرک ان لاک اپ ڈیٹ کریں';

  @override
  String get errorBiometricUnavailable =>
      'بایومیٹرکس دستیاب نہیں۔ آلے پر انگلی کا نشان یا چہرہ رجسٹر کریں اور اسکرین لاک لگائیں۔';

  @override
  String get errorBiometricFailed =>
      'بایومیٹرک ان لاک ناکام رہا۔ پاس ورڈ استعمال کریں۔';

  @override
  String get errorBiometricInvalidated =>
      'آلے کی بایومیٹرک معلومات بدلنے پر بایومیٹرک ان لاک بند ہو گیا۔ پاس ورڈ سے قفل کھولیں اور ڈیٹابیس کی ترتیبات میں اسے دوبارہ فعال کریں۔';

  @override
  String get errorBiometricStale =>
      'ڈیٹابیس کسی اور جگہ بدلا ہے یا اس کی کلید بدل گئی ہے۔ پاس ورڈ سے قفل کھولیں تاکہ بایومیٹرک ان لاک اپ ڈیٹ ہو جائے۔';

  @override
  String get dbSettingsBiometric => 'بایومیٹرک ان لاک';

  @override
  String get dbSettingsBiometricInfo =>
      'یہ ڈیٹابیس انگلی کے نشان یا چہرے سے کھولیں۔ آلے پر صرف اخذ کردہ کلید رکھی جاتی ہے جو بایومیٹرکس سے محفوظ رہتی ہے۔';

  @override
  String get dbSettingsKdfLocked =>
      'بایومیٹرک ان لاک فعال ہو تو کلید اخذ کرنے کا طریقہ بدل نہیں سکتا۔ اسے بدلنے کے لیے بایومیٹرک ان لاک بند کریں، ڈیٹابیس مقفل کریں اور پاس ورڈ سے دوبارہ کھولیں۔';

  @override
  String get errorSaveKdfLocked =>
      'اس سیشن میں کلید اخذ کرنے کا طریقہ نہیں بدل سکتا۔ ڈیٹابیس پاس ورڈ سے کھولیں۔';

  @override
  String get changeKeyDoneBiometricOff =>
      'مرکزی کلید بدل گئی۔ بایومیٹرک ان لاک بند ہو گیا ہے۔ ڈیٹابیس کی ترتیبات میں اسے دوبارہ فعال کریں۔';

  @override
  String get biometricOfferTitle => 'بایومیٹرک ان لاک';

  @override
  String get biometricOfferBody =>
      'یہ ڈیٹابیس انگلی کے نشان یا چہرے سے کھولیں؟ اخذ کردہ کلید اسی آلے پر بایومیٹرک تحفظ میں رہے گی۔ اس ڈیٹابیس کے لیے یہ پیشکش دوبارہ نہ دیکھنے کے لیے ”کبھی نہیں“ چنیں۔ اسے ترتیبات ← ڈیٹابیس کی ترتیبات سے فعال کر سکتے ہیں۔';

  @override
  String get biometricOfferEnable => 'فعال کریں';

  @override
  String get biometricOfferNever => 'کبھی نہیں';

  @override
  String get biometricOfferEnabled => 'بایومیٹرک ان لاک فعال ہو گیا۔';

  @override
  String get externalChangeTitle => 'فائل کسی اور جگہ بدلی ہے';

  @override
  String externalChangeBody(String name) {
    return '”$name“ کو کھولنے کے بعد کسی اور ایپ یا آلے نے اس میں تبدیلی کی ہے۔ ہم وقت سازی دونوں ورژن یکجا کر دے گی۔ اوور رائٹ کرنے سے موجودہ ورژن لکھا جائے گا اور دوسری جگہ کی گئی تبدیلیاں ضائع ہو جائیں گی۔';
  }

  @override
  String get externalChangeSynchronize => 'ہم وقت سازی کریں';

  @override
  String get externalChangeOverwrite => 'اوور رائٹ کریں';

  @override
  String get externalChangeCancel => 'منسوخ کریں';

  @override
  String get errorSaveExternalCanceled =>
      'فائل دوسری جگہ بدلنے کے باعث محفوظ کرنا منسوخ ہوا۔ آپ کی تبدیلیاں محفوظ نہیں ہوئیں۔';

  @override
  String get errorSyncKeyMismatch =>
      'ہم وقت سازی نہیں ہو سکی۔ دوسری جگہ بدلی گئی فائل کی مرکزی کلید مختلف ہے۔ کچھ نہیں لکھا گیا۔';

  @override
  String get errorSyncNeedsPassword =>
      'پاس ورڈ کے بغیر ہم وقت سازی نہیں ہو سکتی۔ ڈیٹابیس مقفل کریں اور مرکزی پاس ورڈ سے دوبارہ کھولیں۔ کچھ نہیں لکھا گیا۔';

  @override
  String get errorSyncDifferentDatabase =>
      'ہم وقت سازی نہیں ہو سکی۔ فائل کو دوسرے ڈیٹابیس سے بدل دیا گیا ہے۔ کچھ نہیں لکھا گیا۔';

  @override
  String get syncNow => 'ابھی ہم وقت سازی کریں';

  @override
  String get syncInProgress => 'ہم وقت سازی جاری ہے…';

  @override
  String get syncUnchanged => 'فائل نہیں بدلی۔ ہم وقت سازی کے لیے کچھ نہیں۔';

  @override
  String get syncDone =>
      'ڈیٹابیس کو دوسری جگہ کی گئی تبدیلیوں کے ساتھ ہم وقت کر دیا گیا۔';

  @override
  String get remoteServerSftp => 'SFTP';

  @override
  String get remoteAddressHintSftp => 'sftp://server:22/folder/';

  @override
  String get sshUseKey => 'SSH کی نجی کلید استعمال کریں';

  @override
  String get sshPrivateKey => 'OpenSSH کی نجی کلید';

  @override
  String get sshChooseKey => 'نجی کلید کی فائل چنیں';

  @override
  String get sshPassphrase => 'نجی کلید کا پاس فریز';

  @override
  String get sshHostTitle => 'SSH سرور کی تصدیق کریں';

  @override
  String sshHostBody(String server) {
    return '$server سے یہ پہلا کنکشن ہے۔ قبول کرنے سے پہلے اس فنگرپرنٹ کا سرور کے منتظم کے دیے ہوئے فنگرپرنٹ سے موازنہ کریں۔';
  }

  @override
  String get errorSshHostChanged =>
      'سرور کی SSH کلید بدل گئی ہے۔ کنکشن روک دیا گیا ہے۔ سرور کے منتظم سے سرور کی شناخت کی تصدیق کریں۔';

  @override
  String get errorSshKey => 'نجی کلید درست نہیں یا پاس فریز غلط ہے۔';

  @override
  String get errorSftp =>
      'SFTP کارروائی ناکام رہی۔ اجازتیں چیک کریں اور دیکھیں کہ سرور پر فائل کا نام بدلنے کی سہولت ہے۔';

  @override
  String get errorRemoteConflict =>
      'محفوظ کرنے کے دوران سرور کی فائل بدل گئی۔ سرور پر کچھ نہیں لکھا گیا۔ ہم وقت سازی کر کے دوبارہ کوشش کریں۔';

  @override
  String get settingsRemoteCache => 'ریموٹ ڈیٹابیس کا مقامی کیش';

  @override
  String get settingsRemoteCacheHint =>
      'KDBX کی مرموز نقل رکھیں جو بیک اپ میں شامل نہ ہو۔ اسے بند کرنے سے اپ لوڈ کی منتظر تبدیلیاں حذف نہیں ہوں گی۔';

  @override
  String get settingsRemoteCacheClear => 'ہم وقت شدہ مقامی نقول حذف کریں';

  @override
  String get settingsRemoteCacheClearConfirm =>
      'اپ لوڈ کی منتظر تبدیلیاں برقرار رہیں گی۔ مقامی نقول دوبارہ بنانے کے لیے سرور سے کنکشن ضروری ہے۔';

  @override
  String get settingsRemoteCacheClearDone =>
      'ہم وقت شدہ نقول کی صفائی مکمل ہوئی۔';

  @override
  String get settingsRemoteCacheClearIncomplete =>
      'کچھ نقول کی تصدیق نہیں ہو سکی یا وہ صفائی کے دوران بدل گئیں۔';

  @override
  String get cacheOffline => 'آف لائن: مرموز مقامی نقل استعمال ہو رہی ہے۔';

  @override
  String get cachePending =>
      'تبدیلیاں اس آلے پر محفوظ ہیں اور سرور پر اپ لوڈ کی منتظر ہیں۔';

  @override
  String get cacheUnavailable =>
      'مقامی کیش دستیاب نہیں۔ آف لائن نقل کی دستیابی کی ضمانت نہیں۔';

  @override
  String get cacheChanged =>
      'دوسرے سیشن میں مقامی نقل بدل گئی ہے۔ ہم وقت سازی سے پہلے ڈیٹابیس دوبارہ کھولیں۔ کوئی نقل اوور رائٹ نہیں ہوئی۔';

  @override
  String get unlockFromCache => 'سرور سے رابطہ کیے بغیر مقامی نقل کھولیں';

  @override
  String get cacheSyncFailed => 'ہم وقت سازی ناکام رہی۔ مقامی نقل برقرار ہے۔';

  @override
  String get unlockChooseAgain => 'فائل دوبارہ چنیں';

  @override
  String get groupCreate => 'نیا گروپ';

  @override
  String get groupEdit => 'گروپ میں ترمیم';

  @override
  String get iconImport => 'تصویر درآمد کریں';

  @override
  String get iconCustom => 'اپنی مرضی کا آئیکن';

  @override
  String get databasesClose => 'ڈیٹابیس بند کریں';

  @override
  String get databasesMove => 'دوسرے ڈیٹابیس میں منتقل کریں';

  @override
  String get databasesMoveIncomplete =>
      'نقل محفوظ ہو گئی لیکن اصل آئٹم ہٹایا نہیں جا سکا۔';

  @override
  String get databasesCopy => 'دوسرے ڈیٹابیس میں نقل کریں';

  @override
  String get linkedDatabaseFailure =>
      'منسلک ڈیٹابیس نہیں کھل سکا۔ اگر یہ سرور پر ہے تو پہلے اسے خود کھول کر لاگ اِن کی تفصیلات محفوظ کریں۔';

  @override
  String get linkedDatabaseAdd => 'منسلک ڈیٹابیس شامل کریں';

  @override
  String get linkedDatabaseAddHint =>
      'دوسرا کھلا ڈیٹابیس اس سے جوڑیں تاکہ اس کے ساتھ اس کا قفل بھی خود بخود کھل جائے۔';

  @override
  String get linkedDatabasePassword =>
      'منسلک ڈیٹابیس کا پاس ورڈ (اس ڈیٹابیس میں محفوظ ہو گا)';

  @override
  String get linkedDatabaseDeviceWarning =>
      'اس ربط میں آلے کے مخصوص اصول ہیں۔ اجازت دینے پر یہ اس آلے پر فعال ہو جائے گا۔';

  @override
  String get linkedDatabaseTitle => 'منسلک ڈیٹابیس کھولیں؟';

  @override
  String linkedDatabaseBody(String database, String keyFile) {
    return '$database تک رسائی کی اجازت دیں؟ کلید کی فائل: $keyFile۔ اس ربط کے لیے اجازت یاد رکھی جائے گی۔';
  }

  @override
  String get linkedDatabaseAllow => 'اجازت دیں';

  @override
  String get databasesTitle => 'کھلے ڈیٹابیس';

  @override
  String get databasesOpenAnother => 'دوسرا ڈیٹابیس کھولیں';

  @override
  String get searchGoToGroup => 'گروپ پر جائیں';

  @override
  String get groupName => 'گروپ کا نام';

  @override
  String get groupNameRequired => 'گروپ کا نام درج کریں۔';

  @override
  String get groupDelete => 'گروپ حذف کریں';

  @override
  String get groupDeleteToBin =>
      'یہ گروپ اور اس کے تمام مندرجات ردی کی ٹوکری میں منتقل کریں؟';

  @override
  String get groupDeletePermanent =>
      'یہ گروپ اور اس کے تمام مندرجات مستقل طور پر حذف کریں؟ یہ عمل واپس نہیں ہو سکتا۔';

  @override
  String get itemMoveTitle => 'منتقل کریں';

  @override
  String get itemNoDestination => 'منزل کے لیے کوئی گروپ دستیاب نہیں۔';

  @override
  String get itemRestore => 'بحال کریں';

  @override
  String get itemDuplicate => 'نقل بنائیں';

  @override
  String get itemDuplicateSuffix => 'نقل';

  @override
  String get errorItemOperation =>
      'اس آئٹم یا منزل کے گروپ کے لیے یہ کارروائی جائز نہیں۔';

  @override
  String get errorFieldReference => 'فیلڈ کے حوالے سے قدر حاصل نہیں ہو سکی۔';

  @override
  String get searchOptions => 'تلاش کے اختیارات';

  @override
  String get searchFieldTitle => 'عنوان';

  @override
  String get searchFieldUserName => 'صارف نام';

  @override
  String get searchFieldUrl => 'URL';

  @override
  String get searchFieldPassword => 'پاس ورڈ';

  @override
  String get searchFieldNotes => 'نوٹس';

  @override
  String get searchFieldOther => 'دیگر فیلڈز';

  @override
  String get searchFieldTags => 'ٹیگز';

  @override
  String get searchFieldGroup => 'گروپ کا نام';

  @override
  String get searchCaseSensitive => 'بڑے اور چھوٹے حروف میں فرق کریں';

  @override
  String get searchExcludeExpired => 'میعاد ختم شدہ اندراجات نکال دیں';

  @override
  String get searchRegex => 'ریگولر ایکسپریشن';

  @override
  String get searchRegexError =>
      'ایکسپریشن درست نہیں یا تلاش کا وقت ختم ہو گیا۔';

  @override
  String get searchRegexSubmit => 'ایکسپریشن چلانے کے لیے تلاش جمع کرائیں۔';

  @override
  String get autofillSaveTitle => 'لاگ اِن کی تفصیلات محفوظ کریں';

  @override
  String get autofillSaveDescription =>
      'ان تفصیلات کا جائزہ لے کر نیا اندراج بنائیں۔';

  @override
  String get autofillSaveTarget => 'ویب سائٹ یا ایپ';

  @override
  String get autofillSaveUser => 'صارف نام';

  @override
  String get autofillSaveDatabase => 'ڈیٹابیس';

  @override
  String get autofillSavePassword => 'پاس ورڈ';

  @override
  String get autofillSaveConfirm => 'اندراج بنائیں';

  @override
  String get autofillSaveRetry =>
      'دوبارہ کوشش کے لیے یہ اسکرین بند کریں اور لاگ اِن پھر جمع کرائیں۔';

  @override
  String get groupAddTitle => 'شامل کریں';

  @override
  String get templatesInstall => 'طے شدہ سانچے شامل کریں';

  @override
  String get templatesInstallHint =>
      'کارڈ، وائی فائی اور شناختی دستاویزات کی تیار مثالوں پر مشتمل سانچوں کا گروپ بناتا ہے۔';

  @override
  String get templateShowAllFields => 'تمام فیلڈز دکھائیں';

  @override
  String get templatesInstallConfirm =>
      'جو طے شدہ سانچے موجود نہیں، انہیں ڈیٹابیس میں شامل کریں؟';

  @override
  String get templatesInstallSuccess => 'طے شدہ سانچے استعمال کے لیے تیار ہیں۔';

  @override
  String get templateGroup => 'سانچے';

  @override
  String get templateIdCard => 'شناختی کارڈ';

  @override
  String get templateWlan => 'وائرلیس LAN';

  @override
  String get templateNote => 'محفوظ نوٹ';

  @override
  String get templateCreditCard => 'کریڈٹ کارڈ';

  @override
  String get templateMembership => 'رکنیت';

  @override
  String get templateNumber => 'نمبر';

  @override
  String get templateName => 'نام';

  @override
  String get templatePlace => 'اجرا کا مقام';

  @override
  String get templateIssueDate => 'اجرا کی تاریخ';

  @override
  String get templateHolder => 'کارڈ ہولڈر';

  @override
  String get entryTemplateEmpty => 'نیا اندراج';

  @override
  String get entryMoreTemplates => 'مزید ٹیمپلیٹس...';

  @override
  String get settingsExpireTan => 'کھولنے پر TAN اندراجات کی میعاد ختم کریں';

  @override
  String get settingsExpireTanHint =>
      'تفصیلات کھولنے پر TAN کو استعمال شدہ نشان زد کریں۔';

  @override
  String get entryEditTotpScan => 'QR کوڈ اسکین کریں';

  @override
  String get entryEditTotpScanError =>
      'کیمرا دستیاب نہیں۔ اجازتیں چیک کریں اور دوبارہ کوشش کریں۔';

  @override
  String get entryColor => 'رنگ';

  @override
  String get entryColorNone => 'کوئی نہیں';

  @override
  String entryColorIndicator(String color) {
    return 'رنگ: $color';
  }

  @override
  String get entryColorRed => 'سرخ';

  @override
  String get entryColorOrange => 'نارنجی';

  @override
  String get entryColorYellow => 'پیلا';

  @override
  String get entryColorGreen => 'سبز';

  @override
  String get entryColorTeal => 'سبزی مائل نیلا';

  @override
  String get entryColorBlue => 'نیلا';

  @override
  String get entryColorPurple => 'بنفشی';

  @override
  String get entryColorPink => 'گلابی';

  @override
  String get entryColorBrown => 'بھورا';

  @override
  String get entryColorGray => 'سرمئی';

  @override
  String get settingsLockInBackground => 'پس منظر میں مقفل کریں';

  @override
  String get settingsLockInBackgroundHint =>
      'دوسری ایپ پر جانے سے ڈیٹابیس مقفل کریں۔ اس ایپ سے کھولی گئی سسٹم کی سرگرمیاں اس سے مستثنیٰ ہیں۔';

  @override
  String get generatorSaveAsEntry => 'نئے اندراج کے طور پر محفوظ کریں';

  @override
  String get generatorChooseGroup => 'منزل کا گروپ چنیں';

  @override
  String get checkAllGood => 'سب ٹھیک ہے';

  @override
  String get checkImprove => 'بہتری کی گنجائش ہے';

  @override
  String get checkAttention => 'توجہ درکار ہے';

  @override
  String get checkEmpty => 'جانچنے کے لیے کوئی پاس ورڈ نہیں';

  @override
  String checkSummary(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count پاس ورڈز کی جانچ ہوئی',
      one: 'ایک پاس ورڈ کی جانچ ہوئی',
    );
    return '$_temp0۔ جانچ اسی آلے پر صرف میموری میں ہوئی۔';
  }

  @override
  String get checkDuplicates => 'دہرائے گئے';

  @override
  String get checkWeak => 'کمزور';

  @override
  String get checkOtherProtected => 'دیگر محفوظ فیلڈز';

  @override
  String checkExclusions(String references) {
    return 'جانچ سے خارج: ردی کی ٹوکری کے اندراجات، سانچے، خالی فیلڈز، TOTP اور حوالے $references۔';
  }

  @override
  String checkSharedCount(int count) {
    return '$count اندراجات میں استعمال ہوا';
  }

  @override
  String get checkVeryWeak => 'بہت کمزور';

  @override
  String get checkWeakLevel => 'کمزور';

  @override
  String get checkTooShort => 'بہت مختصر';

  @override
  String get checkDigitsOnly => 'صرف ہندسے';

  @override
  String get checkLowVariety => 'کم تنوع یا تکرار';

  @override
  String get checkCommonPattern => 'عام انداز یا لفظ';

  @override
  String get checkLimitedComplexity => 'محدود پیچیدگی';

  @override
  String get checkProtectedExplanation =>
      'سروس اکثر PIN، CVV اور ثانوی کوڈز کی لمبائی یا عددی ساخت طے کرتی ہے۔ انہیں صرف وہاں بدلیں جہاں زیادہ لمبی یا منفرد قدروں کی اجازت ہو۔';

  @override
  String get checkReused => 'دوبارہ استعمال شدہ قدر';

  @override
  String get changeKeyCurrentPassword => 'موجودہ مرکزی پاس ورڈ';

  @override
  String get changeKeyCurrentRequired => 'موجودہ پاس ورڈ درج کریں۔';

  @override
  String get changeKeyWrongCurrentPassword => 'موجودہ پاس ورڈ غلط ہے۔';

  @override
  String get autofillNoFillableFields =>
      'اس اندراج میں ایپ یا ویب سائٹ کی مطلوبہ فیلڈز کے لیے قدریں نہیں ہیں۔ صارف نام یا پاس ورڈ شامل کر کے دوبارہ کوشش کریں۔';

  @override
  String get dialogSaveUnencryptedTitle => 'رمزنگاری کے بغیر محفوظ کریں';

  @override
  String get dialogRestoreVersionTitle => 'ورژن بحال کریں';

  @override
  String get dialogDeleteVersionTitle => 'ورژن حذف کریں';

  @override
  String get dialogDiscardBody =>
      'محفوظ کیے بغیر نکلنے سے آپ کی تبدیلیاں ضائع ہو جائیں گی۔';

  @override
  String get dialogGroupBody => 'گروپ کا نام اور آئیکن چنیں۔';

  @override
  String get dialogLinkedDatabaseBody =>
      'جو ڈیٹابیس جوڑنا ہے وہ چنیں اور اس کا پاس ورڈ درج کریں۔';

  @override
  String get dialogRemoteCredentialsBody =>
      'سرور سے جڑنے کے لیے اپنی لاگ اِن تفصیلات درج کریں۔';

  @override
  String get dialogProfileBody => 'یہ اختیارات محفوظ کرنے کے لیے نام چنیں۔';

  @override
  String get dialogFill => 'بھریں';

  @override
  String get dialogAdd => 'شامل کریں';

  @override
  String get iconImportTooLarge =>
      'اصل تصویر کا حجم 15 MB کی حد سے زیادہ ہے۔ چھوٹی فائل چنیں۔';

  @override
  String get iconImportUnsupported =>
      'یہ فائل راسٹر تصویر کے طور پر پڑھی نہیں جا سکتی۔ PNG، JPEG یا WebP چنیں۔';

  @override
  String get iconImportReadError =>
      'فائل پڑھی نہیں جا سکی۔ شاید یہ دستیاب نہیں یا فراہم کنندہ نے رسائی نہیں دی۔ اسے دوبارہ چنیں۔';

  @override
  String get iconImportOutputError =>
      'آئیکن کی PNG فائل نہیں بن سکی (96 × 96، زیادہ سے زیادہ 1 MB)۔ دوسری تصویر آزمائیں۔';

  @override
  String get iconCropTitle => 'آئیکن تراشیں';

  @override
  String get iconCropBody =>
      'مربع آئیکن کا فریم بنانے کے لیے تصویر کو ہلائیں اور زوم کریں۔';

  @override
  String get iconCropConfirm => 'تراشا ہوا حصہ استعمال کریں';

  @override
  String get iconCropZoomIn => 'بڑا کریں';

  @override
  String get iconCropZoomOut => 'چھوٹا کریں';

  @override
  String get generatorCombined => 'مشترکہ';

  @override
  String get generatorSuffix => 'بے ترتیب لاحقہ';

  @override
  String get generatorAdvanced => 'اعلیٰ اختیارات';

  @override
  String get generatorStrengthLow => 'کم اینٹروپی';

  @override
  String get generatorStrengthMedium => 'درمیانی اینٹروپی';

  @override
  String get generatorStrengthHigh => 'زیادہ اینٹروپی';

  @override
  String get generatorProfileSimple => '12 حروف: حروفِ تہجی اور ہندسے';

  @override
  String get generatorProfileSpecial => 'علامات اور قوسین سمیت 12 حروف';

  @override
  String get generatorProfileLong => 'تمام گروپوں سے 64 حروف';

  @override
  String get generatorProfileWords => 'EFF فہرست کے چھوٹے حروف والے 7 الفاظ';

  @override
  String get generatorProfileCombined =>
      'بڑے حرف سے شروع ہونے والے 5 الفاظ + 2 حروف';

  @override
  String get generatorRequiredCharacters => 'لازمی حروف';

  @override
  String get generatorRequiredCharactersHint =>
      'ہر منفرد حرف شامل ہو گا، چاہے وہ کسی دوسرے جیسا دکھتا ہو۔';

  @override
  String get generatorCustomSeparator => 'اپنی مرضی کا جداکار';

  @override
  String get recycleBinEmpty => 'ردی کی ٹوکری خالی کریں';

  @override
  String get recycleBinEmptyDescription =>
      'ردی کی ٹوکری کے تمام اندراجات اور ذیلی گروپ مستقل طور پر حذف ہو جائیں گے۔ یہ عمل واپس نہیں ہو سکتا۔';

  @override
  String get recycleBinEmptyConfirm => 'خالی کریں';

  @override
  String get errorSaveRecovery =>
      'اصل فائل نامکمل یا خراب ہو سکتی ہے۔ بند کرنے سے پہلے تصدیق شدہ خفیہ نقل ابھی برآمد کریں۔ Android پر نجی بازیابی نقل محفوظ رہتی ہے جب تک محفوظ کرنے کی تصدیق نہ ہو جائے۔';
}
