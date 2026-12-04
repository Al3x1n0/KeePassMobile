// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Arabic (`ar`).
class AppLocalizationsAr extends AppLocalizations {
  AppLocalizationsAr([String locale = 'ar']) : super(locale);

  @override
  String get templatesEmpty =>
      'لا توجد قوالب. أنشئ قالبًا باستخدام + أو أضف القوالب الافتراضية من الإعدادات.';

  @override
  String get generateKeyFile => 'إنشاء ملف مفتاح';

  @override
  String get errorCreateKeyFile => 'تعذّر حفظ ملف المفتاح والتحقق منه.';

  @override
  String get settingsLanguage => 'اللغة';

  @override
  String get settingsLanguageSystem => 'لغة النظام';

  @override
  String get appTitle => 'KeePassMobile';

  @override
  String get navigationHome => 'الرئيسية';

  @override
  String get navigationGenerate => 'توليد';

  @override
  String get navigationCheck => 'فحص';

  @override
  String get demoDatabaseSubtitle =>
      'قاعدة بيانات تجريبية · كلمة المرور: demo1234';

  @override
  String get demoDatabasePassword => 'كلمة المرور التجريبية: demo1234';

  @override
  String get demoDatabaseRemoveTitle => 'إزالة قاعدة البيانات التجريبية';

  @override
  String get demoDatabaseRemoveMessage =>
      'هل تريد إزالة قاعدة البيانات التجريبية؟ لن تتمكن من استعادتها.';

  @override
  String get demoDatabaseRemoveWithRecents =>
      'سيؤدي إيقاف «تذكّر الملفات الأخيرة» إلى إزالة قاعدة البيانات التجريبية أيضًا، ولن تتمكن من استعادتها. هل تريد المتابعة؟';

  @override
  String get demoDatabaseRemoveConfirm => 'تأكيد';

  @override
  String get fileSelectTitle => 'فتح قاعدة بيانات';

  @override
  String get fileSelectOpenMenu => 'إجراءات قاعدة البيانات';

  @override
  String get fileSelectOpenFile => 'فتح ملف';

  @override
  String get fileSelectNewDatabase => 'قاعدة جديدة';

  @override
  String get fileSelectRecentFiles => 'الملفات الأخيرة';

  @override
  String get fileSelectNoRecent =>
      'لا توجد ملفات حديثة. افتح قاعدة بيانات KeePass ‏(.kdbx) للبدء.';

  @override
  String get fileSelectRemove => 'إزالة من الملفات الأخيرة';

  @override
  String get remoteOpenTitle => 'فتح من خادم';

  @override
  String get remoteServerType => 'نوع الخادم';

  @override
  String get remoteServerWebDav => 'WebDAV';

  @override
  String get remoteServerNextcloud => 'Nextcloud';

  @override
  String get remoteServerOwnCloud => 'ownCloud';

  @override
  String get remoteAddress => 'العنوان';

  @override
  String get remoteAddressHintWebDav => 'https://server/folder/';

  @override
  String get remoteAddressHintCloud => 'https://server';

  @override
  String get remoteUserName => 'اسم المستخدم';

  @override
  String get remotePassword => 'كلمة المرور';

  @override
  String get remoteRemember => 'تذكّر بيانات الدخول';

  @override
  String get remoteRememberHint =>
      'تُحفظ البيانات في مساحة التخزين الآمنة على الجهاز. وإلا فستُطلب عند كل فتح للملف.';

  @override
  String get remoteConnect => 'اتصال';

  @override
  String get remoteUp => 'المجلد الأعلى';

  @override
  String get remoteEmptyFolder => 'مجلد فارغ';

  @override
  String get remoteCancel => 'إلغاء';

  @override
  String get remoteSignIn => 'تسجيل الدخول';

  @override
  String remoteCredentialsTitle(String server) {
    return 'تسجيل الدخول إلى $server';
  }

  @override
  String get remoteCredentialsFailed =>
      'رفض الخادم اسم المستخدم أو كلمة المرور.';

  @override
  String get remoteCertificateTitle => 'شهادة غير معروفة';

  @override
  String remoteCertificateBody(String server) {
    return 'لا يتعرف النظام على شهادة $server. لا تقبلها إلا إذا تطابقت بصمة SHA-256 التالية مع بصمة خادمك:';
  }

  @override
  String get remoteCertificateAccept => 'قبول';

  @override
  String get errorRemoteAuth => 'رفض الخادم اسم المستخدم أو كلمة المرور.';

  @override
  String get errorRemoteUnreachable =>
      'تعذّر الوصول إلى الخادم. تحقّق من الاتصال والعنوان.';

  @override
  String get errorRemoteNotFound => 'لم يُعثر على الملف أو المجلد على الخادم.';

  @override
  String errorRemoteServer(int status) {
    return 'أعاد الخادم خطأً ($status).';
  }

  @override
  String get errorRemoteInsecure =>
      'استخدم عنوانًا يبدأ بـ https://، إذ يجب أن يكون الاتصال مشفّرًا.';

  @override
  String get errorRemoteCanceled => 'أُلغي الوصول إلى الخادم.';

  @override
  String get errorRemoteAddress => 'العنوان غير صالح.';

  @override
  String get unlockPassword => 'كلمة المرور الرئيسية';

  @override
  String get unlockShowPassword => 'إظهار كلمة المرور';

  @override
  String get unlockHidePassword => 'إخفاء كلمة المرور';

  @override
  String get unlockKeyFile => 'ملف المفتاح';

  @override
  String get unlockNoKeyFile => 'بلا ملف مفتاح';

  @override
  String get unlockChooseKeyFile => 'اختيار ملف مفتاح';

  @override
  String get unlockRemoveKeyFile => 'إزالة ملف المفتاح';

  @override
  String get unlockButton => 'إلغاء القفل';

  @override
  String get unlockInProgress => 'جارٍ إلغاء القفل…';

  @override
  String get errorInvalidCredentials => 'كلمة المرور أو ملف المفتاح غير صحيح.';

  @override
  String get errorFileCorrupted => 'الملف تالف أو ليس قاعدة بيانات KeePass.';

  @override
  String get errorUnsupported =>
      'تنسيق قاعدة البيانات أو الخوارزمية غير مدعوم.';

  @override
  String get errorFileTooLarge =>
      'يتجاوز حجم الملف الحد الأقصى البالغ 128 MiB.';

  @override
  String get errorDatabasePayloadTooLarge =>
      'يتجاوز حجم قاعدة البيانات الحد المسموح بعد فك الضغط.';

  @override
  String get errorDatabaseKdfTooCostly =>
      'تتجاوز إعدادات اشتقاق المفتاح حدود الذاكرة أو المعالجة المدعومة.';

  @override
  String get errorKeyFileUnavailable =>
      'تعذّرت قراءة ملف المفتاح. اختره مجددًا.';

  @override
  String get errorFileUnavailable =>
      'تعذّرت قراءة قاعدة البيانات. افتح الملف مجددًا.';

  @override
  String get errorGeneric => 'تعذّر فتح قاعدة البيانات.';

  @override
  String get groupLock => 'قفل قاعدة البيانات';

  @override
  String get groupEmpty => 'هذه المجموعة فارغة.';

  @override
  String get entryUntitled => '(بلا عنوان)';

  @override
  String get cancel => 'إلغاء';

  @override
  String get saving => 'جارٍ الحفظ…';

  @override
  String get searchTitle => 'بحث';

  @override
  String get searchHint => 'البحث عن إدخالات';

  @override
  String get searchClear => 'مسح البحث';

  @override
  String get searchNoResults => 'لم يُعثر على أي إدخالات.';

  @override
  String get favoritesTitle => 'المفضلة';

  @override
  String get recentPasswordsTitle => 'كلمات المرور الأخيرة';

  @override
  String get settingsRecentPasswordsHint =>
      'إظهار الإدخال في الرئيسية عند نسخ حقل أو رمز OTP منه.';

  @override
  String get settingsRecentPasswordLimit => 'عدد كلمات المرور الأخيرة';

  @override
  String get favoritesEmpty => 'لا توجد إدخالات مفضلة.';

  @override
  String get entryFavoriteAdd => 'إضافة إلى المفضلة';

  @override
  String get entryFavoriteRemove => 'إزالة من المفضلة';

  @override
  String get groupAddEntry => 'إضافة إدخال أو مجموعة';

  @override
  String get entryTitle => 'العنوان';

  @override
  String get entryUserName => 'اسم المستخدم';

  @override
  String get entryPassword => 'كلمة المرور';

  @override
  String get entryUrl => 'URL';

  @override
  String get entryOverrideUrl => 'عنوان URL بديل';

  @override
  String get entryNotes => 'ملاحظات';

  @override
  String entryCopy(String field) {
    return 'نسخ $field';
  }

  @override
  String get entryShow => 'إظهار';

  @override
  String get entryHide => 'إخفاء';

  @override
  String get entryHiddenValue => 'قيمة مخفية';

  @override
  String entryCopied(int seconds) {
    String _temp0 = intl.Intl.pluralLogic(
      seconds,
      locale: localeName,
      other: 'تم النسخ. ستُمسح الحافظة بعد $seconds ثانية.',
      many: 'تم النسخ. ستُمسح الحافظة بعد $seconds ثانية.',
      few: 'تم النسخ. ستُمسح الحافظة بعد $seconds ثوانٍ.',
      two: 'تم النسخ. ستُمسح الحافظة بعد ثانيتين.',
      one: 'تم النسخ. ستُمسح الحافظة بعد ثانية واحدة.',
      zero: 'تم النسخ. ستُمسح الحافظة فورًا.',
    );
    return '$_temp0';
  }

  @override
  String get entryEdit => 'تعديل';

  @override
  String get entryDelete => 'حذف';

  @override
  String itemsSelected(int count) {
    return 'المحدد: $count';
  }

  @override
  String get itemsSelectAll => 'تحديد الكل';

  @override
  String get itemsSelectAllShort => 'تحديد الكل';

  @override
  String get itemsDeleteRecycle =>
      'هل تريد نقل العناصر المحددة ومحتوياتها إلى سلة المحذوفات؟';

  @override
  String get itemsDeletePermanent =>
      'هل تريد حذف العناصر المحددة ومحتوياتها نهائيًا؟ لا يمكن التراجع عن ذلك.';

  @override
  String get entryDeleteConfirmRecycle =>
      'هل تريد حذف هذا الإدخال؟ سيُنقل إلى سلة المحذوفات.';

  @override
  String get entryDeleteConfirmPermanent =>
      'هل تريد حذف هذا الإدخال نهائيًا؟ لا يمكن التراجع عن ذلك.';

  @override
  String get entryEditTitleNew => 'إدخال جديد';

  @override
  String get entryEditTitle => 'تعديل الإدخال';

  @override
  String get entryEditSave => 'حفظ';

  @override
  String get entryEditAddField => 'إضافة حقل';

  @override
  String get entryEditFieldName => 'اسم الحقل';

  @override
  String get entryEditFieldValue => 'القيمة';

  @override
  String get entryEditFieldProtected => 'محمي';

  @override
  String get entryEditRemoveField => 'إزالة الحقل';

  @override
  String get entryEditFieldNameRequired => 'أدخل اسمًا';

  @override
  String get entryEditFieldNameDuplicate => 'هذا الاسم مستخدم بالفعل';

  @override
  String get entryEditFieldNameReserved => 'هذا الاسم محجوز لحقل قياسي';

  @override
  String get entryEditDiscardTitle => 'هل تريد تجاهل تغييراتك؟';

  @override
  String get entryEditDiscard => 'تجاهل';

  @override
  String get entryEditKeepEditing => 'البقاء';

  @override
  String get errorSaveUnavailable => 'لم يعد الملف متاحًا. لم تُحفظ تغييراتك.';

  @override
  String get errorSaveFailed => 'فشل الحفظ. لم تُحفظ تغييراتك.';

  @override
  String get errorSaveBusy => 'هناك عملية حفظ جارية بالفعل.';

  @override
  String get errorSaveLocked => 'تم قفل قاعدة البيانات.';

  @override
  String get entryEditGenerate => 'توليد كلمة مرور';

  @override
  String get entryTotp => 'TOTP';

  @override
  String entryTotpRemaining(int seconds) {
    return '$seconds ث';
  }

  @override
  String get entryTotpInvalid => 'إعدادات TOTP غير صالحة.';

  @override
  String get generatorTitle => 'مولّد كلمات المرور';

  @override
  String get generatorUse => 'استخدام';

  @override
  String get generatorRegenerate => 'توليد مجددًا';

  @override
  String generatorEntropy(int bits) {
    return 'الإنتروبيا: $bits بت';
  }

  @override
  String get generatorInvalid =>
      'اختر نوعًا واحدًا على الأقل من المحارف أو حدّد عدد الكلمات.';

  @override
  String get generatorNoValue => 'توليد كلمة مرور جديدة';

  @override
  String get generatorProfile => 'ملف الإعدادات';

  @override
  String get generatorProfileCustom => 'مخصص';

  @override
  String get generatorCharacters => 'المحارف';

  @override
  String get generatorLength => 'الطول';

  @override
  String get generatorUpperCase => 'أحرف كبيرة (A-Z)';

  @override
  String get generatorLowerCase => 'أحرف صغيرة (a-z)';

  @override
  String get generatorDigits => 'أرقام (0-9)';

  @override
  String get generatorMinus => 'إشارة الطرح (-)';

  @override
  String get generatorUnderline => 'الشرطة السفلية (_)';

  @override
  String get generatorSpace => 'مسافة';

  @override
  String get generatorSpecials => 'رموز خاصة';

  @override
  String get generatorSpecialsExtended => 'رموز خاصة إضافية';

  @override
  String generatorBrackets(String chars) {
    return 'أقواس ($chars)';
  }

  @override
  String generatorExcludeLookAlike(String chars) {
    return 'استبعاد المحارف المتشابهة ($chars)';
  }

  @override
  String get generatorAtLeastOne => 'محرف واحد على الأقل من كل مجموعة';

  @override
  String get generatorPassphrase => 'عبارة المرور';

  @override
  String get generatorWordCount => 'عدد الكلمات';

  @override
  String get generatorSeparator => 'الفاصل';

  @override
  String get generatorCaseLower => 'أحرف صغيرة';

  @override
  String get generatorCaseUpper => 'أحرف كبيرة';

  @override
  String get generatorCasePascal => 'الحرف الأول كبير';

  @override
  String get settingsTitle => 'الإعدادات';

  @override
  String get settingsDatabase => 'قاعدة البيانات';

  @override
  String get settingsSecurity => 'الأمان';

  @override
  String get settingsDisplay => 'المظهر';

  @override
  String get settingsFiles => 'الملفات';

  @override
  String get settingsSourceCode => 'الشفرة المصدرية';

  @override
  String get settingsSourceCodeHost => 'GitHub';

  @override
  String get settingsPrivacyPolicy => 'سياسة الخصوصية';

  @override
  String get settingsAbout => 'حول التطبيق';

  @override
  String get settingsAppVersion => 'إصدار التطبيق';

  @override
  String get settingsClipboardTimeout => 'مسح الحافظة بعد';

  @override
  String get settingsLockTimeout => 'القفل بعد فترة خمول';

  @override
  String get settingsLockNever => 'أبدًا';

  @override
  String settingsSeconds(int seconds) {
    String _temp0 = intl.Intl.pluralLogic(
      seconds,
      locale: localeName,
      other: '$seconds ثانية',
      many: '$seconds ثانية',
      few: '$seconds ثوانٍ',
      two: 'ثانيتان',
      one: 'ثانية واحدة',
      zero: 'صفر ثانية',
    );
    return '$_temp0';
  }

  @override
  String settingsMinutes(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes دقيقة',
      many: '$minutes دقيقة',
      few: '$minutes دقائق',
      two: 'دقيقتان',
      one: 'دقيقة واحدة',
      zero: 'صفر دقيقة',
    );
    return '$_temp0';
  }

  @override
  String get settingsLockOnScreenOff => 'القفل عند إطفاء الشاشة';

  @override
  String get settingsLockOnScreenOffHint =>
      'على iOS تُقفل قاعدة البيانات عند قفل الجهاز فقط إذا كان رمز دخول الجهاز معيّنًا.';

  @override
  String get settingsSecureScreen => 'حماية الشاشة';

  @override
  String get screenProtectionWarning =>
      'تعذّر تطبيق حماية الشاشة. قد يؤدي الاستمرار إلى ظهور قاعدة بياناتك في لقطات الشاشة أو تسجيلاتها.';

  @override
  String get screenProtectionContinue => 'المتابعة رغم المخاطر';

  @override
  String get settingsSecureScreenHint =>
      'تمنع لقطات الشاشة وتسجيلها وتخفي المعاينة في التطبيقات الأخيرة.';

  @override
  String get settingsOpenNotification => 'إشعار قاعدة البيانات المفتوحة';

  @override
  String get settingsOpenNotificationHint =>
      'يظهر إشعار يتضمن إجراء القفل عندما تكون قاعدة بيانات مفتوحة.';

  @override
  String get settingsAutofill => 'الملء التلقائي';

  @override
  String get settingsAutofillOn => 'KeePassMobile هو خدمة الملء التلقائي';

  @override
  String get settingsAutofillOff =>
      'اضغط لاختيار KeePassMobile في إعدادات النظام';

  @override
  String get autofillChooseDatabase => 'اختيار قاعدة البيانات';

  @override
  String get autofillNoRecentFiles =>
      'لا توجد قواعد بيانات حديثة. افتح قاعدة البيانات في KeePassMobile أولًا.';

  @override
  String get autofillClose => 'إغلاق';

  @override
  String get autofillPickTitle => 'اختيار الإدخال';

  @override
  String autofillFor(String target) {
    return 'لـ $target';
  }

  @override
  String get autofillMatches => 'إدخالات هذا التطبيق أو الموقع';

  @override
  String autofillSiteInApp(String domain, String app) {
    return '$domain في $app';
  }

  @override
  String get autofillApproximateTitle => 'تأكيد الجهة المستلمة';

  @override
  String autofillApproximateBody(String entry, String target) {
    return 'تطابق الإدخال «$entry» مع نطاق ذي صلة أو نص البحث فقط. هل تريد ملء بيانات دخوله في $target؟';
  }

  @override
  String autofillAppIdentityWarning(String entry, String app) {
    return 'يرتبط الإدخال «$entry» بالتطبيق $app. تأكد من أنك تعرف هذا التطبيق المثبّت قبل ملء بيانات الدخول.';
  }

  @override
  String get autofillFillAndRememberApp => 'تذكّر';

  @override
  String get autofillSaveAndRememberApp => 'إنشاء إدخال وتذكّر التطبيق';

  @override
  String get autofillRememberAppSignature =>
      'يؤدي اختيار «تذكّر» إلى ملء البيانات الآن وحفظ شهادة توقيع التطبيق على هذا الجهاز لعمليات الملء المقبلة.';

  @override
  String get autofillNoMatches =>
      'لم يُعثر على إدخالات. ابحث في قاعدة البيانات أدناه.';

  @override
  String get autofillSearchAll => 'البحث في قاعدة البيانات';

  @override
  String get autofillSearchHint => 'بحث';

  @override
  String autofillDomainWarning(String app, String domain) {
    return 'يفيد التطبيق $app بأنه يعرض الموقع $domain. قد يدّعي تطبيق آخر ذلك للحصول على بيانات دخول الموقع. لا تستخدم إدخالات الموقع إلا إذا كنت تثق بالتطبيق.';
  }

  @override
  String get autofillUseDomainOnce => 'استخدام الموقع هذه المرة';

  @override
  String get autofillUseDomainAlways => 'استخدام الموقع دائمًا في هذا التطبيق';

  @override
  String get autofillRememberTitle => 'هل تريد تذكّر الإدخال؟';

  @override
  String autofillRememberBody(String target, String entry, String field) {
    return 'سيُملأ النموذج ببيانات «$entry» ويُحفظ ارتباطه بـ $target. سيُضاف الحقل $field إلى الإدخال وتُحفظ قاعدة البيانات.';
  }

  @override
  String get autofillFillOnly => 'هذه المرة فقط';

  @override
  String get autofillFillAndRemember => 'تذكّر';

  @override
  String get openNotificationChannel => 'قاعدة بيانات مفتوحة';

  @override
  String get openNotificationText => 'قاعدة البيانات مفتوحة';

  @override
  String get openNotificationLock => 'قفل';

  @override
  String get settingsMaskPassword => 'إخفاء كلمات المرور';

  @override
  String get settingsMaskTotp => 'إخفاء رموز TOTP';

  @override
  String get settingsShowGroupNameInSearch =>
      'إظهار اسم المجموعة في نتائج البحث';

  @override
  String get settingsShowGroupInEntry => 'إظهار المجموعة في تفاصيل الإدخال';

  @override
  String get settingsListTextSize => 'حجم النص في القوائم';

  @override
  String get settingsSizeSmall => 'صغير';

  @override
  String get settingsSizeMedium => 'متوسط';

  @override
  String get settingsSizeLarge => 'كبير';

  @override
  String get entryGroup => 'المجموعة';

  @override
  String get entryCreated => 'تاريخ الإنشاء';

  @override
  String get entryModified => 'آخر تعديل';

  @override
  String get settingsShowUserName => 'إظهار اسم المستخدم في القوائم';

  @override
  String get settingsTheme => 'السمة';

  @override
  String get settingsThemeSystem => 'سمة النظام';

  @override
  String get settingsThemeLight => 'فاتحة';

  @override
  String get settingsThemeDark => 'داكنة';

  @override
  String get settingsRememberRecentFiles => 'تذكّر الملفات الأخيرة';

  @override
  String get settingsRememberKeyFile => 'تذكّر ملف المفتاح';

  @override
  String get createDatabaseTitle => 'قاعدة بيانات جديدة';

  @override
  String get createDatabaseConfirm => 'تأكيد كلمة المرور';

  @override
  String get createDatabaseButton => 'إنشاء قاعدة البيانات';

  @override
  String get createDatabaseInProgress => 'جارٍ الإنشاء…';

  @override
  String get createDatabaseKeyRequired => 'أدخل كلمة مرور أو اختر ملف مفتاح.';

  @override
  String get createDatabaseMismatch => 'كلمتا المرور غير متطابقتين.';

  @override
  String get createDatabaseInfo =>
      'تستخدم قاعدة البيانات KDBX 4 وAES-256 وArgon2id ‏(64 MiB). اختر مكان حفظها في الخطوة التالية.';

  @override
  String get errorCreateFailed =>
      'تعذّر إنشاء قاعدة البيانات. لم يُفتح أي ملف.';

  @override
  String get groupMore => 'المزيد من الإجراءات';

  @override
  String get groupSort => 'فرز';

  @override
  String get groupSortAscending => 'الاسم: أ–ي';

  @override
  String get groupSortDescending => 'الاسم: ي–أ';

  @override
  String get groupSortDatabase => 'ترتيب قاعدة البيانات';

  @override
  String get groupSortModification => 'آخر تعديل: الأحدث أولًا';

  @override
  String get groupSortCreation => 'تاريخ الإنشاء: الأقدم أولًا';

  @override
  String get dbSettingsTitle => 'إعدادات قاعدة البيانات';

  @override
  String get dbSettingsTemplatesGroup => 'مجموعة قوالب الإدخالات';

  @override
  String get dbSettingsTemplatesNone => 'لا شيء';

  @override
  String get dbSettingsName => 'اسم قاعدة البيانات';

  @override
  String get dbSettingsRootGroupName => 'اسم المجموعة الجذرية';

  @override
  String get dbSettingsDefaultUserName => 'اسم المستخدم الافتراضي';

  @override
  String get dbSettingsRecycleBin => 'سلة المحذوفات';

  @override
  String get dbSettingsHistoryMaxItems => 'عدد إصدارات الإدخال في السجل';

  @override
  String get dbSettingsHistoryMaxSize => 'الحجم الأقصى لسجل الإدخال (MiB)';

  @override
  String get dbSettingsEmptyUnlimited => 'اتركه فارغًا لإلغاء الحد';

  @override
  String dbSettingsEncryption(int version) {
    return 'التشفير (KDBX $version)';
  }

  @override
  String get dbSettingsCipher => 'خوارزمية التشفير';

  @override
  String get dbSettingsKdf => 'اشتقاق المفتاح';

  @override
  String get dbSettingsRounds => 'جولات التحويل';

  @override
  String get dbSettingsMemory => 'الذاكرة (MiB)';

  @override
  String get dbSettingsIterations => 'عدد التكرارات';

  @override
  String get dbSettingsParallelism => 'التوازي (مسارات التنفيذ)';

  @override
  String get dbSettingsMeasure => 'قياس مدة الفتح';

  @override
  String dbSettingsMeasured(String seconds) {
    return 'يستغرق الفتح على هذا الجهاز نحو $seconds ثانية.';
  }

  @override
  String dbSettingsRange(int min, int max) {
    return 'أدخل قيمة من $min إلى $max.';
  }

  @override
  String get dbSettingsSaved => 'حُفظت إعدادات قاعدة البيانات.';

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
  String get changeKeyTitle => 'تغيير المفتاح الرئيسي';

  @override
  String get changeKeyNewPassword => 'كلمة المرور الرئيسية الجديدة';

  @override
  String get changeKeyButton => 'تغيير المفتاح';

  @override
  String get changeKeyInProgress => 'جارٍ تغيير المفتاح…';

  @override
  String get changeKeyInfo =>
      'بعد التغيير لا يمكن فتح قاعدة البيانات إلا بالمفتاح الجديد.';

  @override
  String get changeKeyDone => 'تغيّر المفتاح الرئيسي.';

  @override
  String get exportTitle => 'تصدير نسخة';

  @override
  String exportDone(String name) {
    return 'صُدّرت نسخة مشفّرة: $name';
  }

  @override
  String get entryEditTotpSetup => 'إعداد TOTP';

  @override
  String get entryEditTotpUri => 'معرّف URI بصيغة otpauth://';

  @override
  String get entryEditTotpHint =>
      'الصق عنوان otpauth:// الذي توفره الخدمة، وغالبًا ما يظهر بجوار رمز QR. سيحل محل إعدادات TOTP للإدخال.';

  @override
  String get entryEditTotpInvalid => 'معرّف otpauth:// غير صالح.';

  @override
  String get entryEditTotpApply => 'تطبيق';

  @override
  String get generatorSaveProfile => 'حفظ كملف إعدادات';

  @override
  String get generatorRemoveProfile => 'إزالة ملف الإعدادات';

  @override
  String get generatorProfileName => 'اسم ملف الإعدادات';

  @override
  String get generatorProfileReserved => 'هذا الاسم خاص بملف إعدادات مضمّن.';

  @override
  String get fileSelectNotPersistent =>
      'يبقى الملف متاحًا ما دام التطبيق مفتوحًا. ستحتاج إلى اختياره مجددًا لاحقًا.';

  @override
  String get deviceBlockedTitle => 'الجهاز غير آمن';

  @override
  String get deviceBlockedBody =>
      'لا يمكن استخدام KeePassMobile على أجهزة بصلاحيات الجذر أو مكسورة الحماية، أو ذات إعدادات غير آمنة. سيبقى التطبيق مقفلًا لحماية قواعد بياناتك.';

  @override
  String get entryIcon => 'الأيقونة';

  @override
  String get entryEditChooseIcon => 'اختيار أيقونة';

  @override
  String entryEditIconNumber(int number) {
    return 'الأيقونة $number';
  }

  @override
  String get entryExpires => 'انتهاء الصلاحية';

  @override
  String entryExpiresOn(String date) {
    return 'تنتهي الصلاحية في $date';
  }

  @override
  String entryExpiredOn(String date) {
    return 'انتهت الصلاحية في $date';
  }

  @override
  String get entryEditExpiryDate => 'تاريخ انتهاء الصلاحية';

  @override
  String get entryTags => 'الوسوم';

  @override
  String get entryEditTagsHint => 'افصل بفاصلة أو فاصلة منقوطة';

  @override
  String get entryHistory => 'السجل';

  @override
  String entryHistoryVersion(String date) {
    return 'إصدار $date';
  }

  @override
  String entryHistoryReadOnly(String version) {
    return '$version، للقراءة فقط.';
  }

  @override
  String get entryHistoryRestore => 'استعادة';

  @override
  String get entryHistoryDelete => 'حذف الإصدار';

  @override
  String get entryHistoryRestoreConfirm =>
      'هل تريد استعادة هذا الإصدار؟ سيظل الإصدار الحالي في السجل.';

  @override
  String get entryHistoryDeleteConfirm =>
      'هل تريد حذف هذا الإصدار من السجل؟ لا يمكن التراجع عن ذلك.';

  @override
  String get entryHistoryUndated => 'إصدار بلا تاريخ';

  @override
  String get close => 'إغلاق';

  @override
  String get entryAttachments => 'المرفقات';

  @override
  String get entryEditAttachmentAdd => 'إضافة مرفق';

  @override
  String get entryEditAttachmentRemove => 'إزالة المرفق';

  @override
  String get entryEditAttachmentUnreadable => 'تعذّرت قراءة الملف المحدد.';

  @override
  String entryEditAttachmentTooLarge(String size) {
    return 'يتجاوز حجم الملف الحد الأقصى وهو $size.';
  }

  @override
  String get entryEditAttachmentExistsTitle => 'المرفق موجود بالفعل';

  @override
  String entryEditAttachmentExists(String name) {
    return 'يتضمن هذا الإدخال مرفقًا باسم «$name». هل تريد استبداله أم الاحتفاظ بكليهما؟';
  }

  @override
  String get entryEditAttachmentReplace => 'استبدال';

  @override
  String get entryEditAttachmentRename => 'الاحتفاظ بكليهما';

  @override
  String get entryAttachmentNoPreview =>
      'لا تتوفر معاينة لهذا النوع من الملفات.';

  @override
  String entryAttachmentSave(String name) {
    return 'حفظ $name';
  }

  @override
  String entryAttachmentSaveWarning(String name) {
    return 'سيُحفظ «$name» ملفًا غير مشفّر. لن يحميه تشفير قاعدة البيانات، وسيتمكن أي شخص لديه وصول إلى الملف من قراءته. هل تريد المتابعة؟';
  }

  @override
  String get entryAttachmentSaveConfirm => 'حفظ';

  @override
  String entryAttachmentSaved(String name) {
    return 'حُفظ المرفق: $name';
  }

  @override
  String get entryAttachmentSaveFailed => 'تعذّر حفظ المرفق.';

  @override
  String get entryUrlOpen => 'فتح في المتصفح';

  @override
  String get entryUrlNotSupported => 'يمكن فتح عناوين http وhttps فقط.';

  @override
  String get entryUrlNoApp => 'لا يوجد تطبيق يمكنه فتح هذا العنوان.';

  @override
  String get unlockBiometric => 'إلغاء القفل بالقياسات الحيوية';

  @override
  String get biometricPromptTitle => 'إلغاء قفل قاعدة البيانات';

  @override
  String get biometricPromptCancel => 'استخدام كلمة المرور';

  @override
  String get biometricEnableTitle => 'تفعيل إلغاء القفل بالقياسات الحيوية';

  @override
  String get biometricUpdateTitle => 'تحديث إلغاء القفل بالقياسات الحيوية';

  @override
  String get errorBiometricUnavailable =>
      'القياسات الحيوية غير متاحة. سجّل بصمة إصبع أو وجهًا وعيّن قفل شاشة على الجهاز.';

  @override
  String get errorBiometricFailed =>
      'فشل إلغاء القفل بالقياسات الحيوية. استخدم كلمة المرور.';

  @override
  String get errorBiometricInvalidated =>
      'أُوقف إلغاء القفل بالقياسات الحيوية لتغيّر بيانات الجهاز الحيوية. افتح القفل بكلمة المرور ثم أعد تفعيل الميزة في إعدادات قاعدة البيانات.';

  @override
  String get errorBiometricStale =>
      'عُدّلت قاعدة البيانات في مكان آخر أو تغيّر مفتاحها. افتح القفل بكلمة المرور لتحديث إلغاء القفل بالقياسات الحيوية.';

  @override
  String get dbSettingsBiometric => 'إلغاء القفل بالقياسات الحيوية';

  @override
  String get dbSettingsBiometricInfo =>
      'افتح قاعدة البيانات ببصمة إصبعك أو وجهك. لا يُحتفظ على الجهاز إلا بالمفتاح المشتق، محميًا بالقياسات الحيوية.';

  @override
  String get dbSettingsKdfLocked =>
      'تبقى إعدادات اشتقاق المفتاح ثابتة عند تفعيل إلغاء القفل بالقياسات الحيوية. لتغييرها، أوقف هذه الميزة ثم اقفل قاعدة البيانات وافتحها مجددًا بكلمة المرور.';

  @override
  String get errorSaveKdfLocked =>
      'لا يمكن تغيير اشتقاق المفتاح في هذه الجلسة. افتح قاعدة البيانات بكلمة المرور.';

  @override
  String get changeKeyDoneBiometricOff =>
      'تغيّر المفتاح الرئيسي وأُوقف إلغاء القفل بالقياسات الحيوية. أعد تفعيله في إعدادات قاعدة البيانات.';

  @override
  String get biometricOfferTitle => 'إلغاء القفل بالقياسات الحيوية';

  @override
  String get biometricOfferBody =>
      'هل تريد فتح قاعدة البيانات ببصمة إصبعك أو وجهك؟ سيبقى المفتاح المشتق محفوظًا على هذا الجهاز ومحميًا بالقياسات الحيوية. اختر «أبدًا» كي لا يظهر هذا الاقتراح مجددًا لهذه القاعدة. يمكنك تفعيله من الإعدادات ← إعدادات قاعدة البيانات.';

  @override
  String get biometricOfferEnable => 'تفعيل';

  @override
  String get biometricOfferNever => 'أبدًا';

  @override
  String get biometricOfferEnabled => 'فُعّل إلغاء القفل بالقياسات الحيوية.';

  @override
  String get externalChangeTitle => 'عُدّل الملف في مكان آخر';

  @override
  String externalChangeBody(String name) {
    return 'عُدّل «$name» في تطبيق أو جهاز آخر بعد فتحه. تدمج المزامنة الإصدارين، أما الكتابة فوق الملف فتستبدله بهذا الإصدار وتفقد التغييرات التي أُجريت في مكان آخر.';
  }

  @override
  String get externalChangeSynchronize => 'مزامنة';

  @override
  String get externalChangeOverwrite => 'الكتابة فوق الملف';

  @override
  String get externalChangeCancel => 'إلغاء';

  @override
  String get errorSaveExternalCanceled =>
      'أُلغي الحفظ لأن الملف عُدّل في مكان آخر. لم تُحفظ تغييراتك.';

  @override
  String get errorSyncKeyMismatch =>
      'تعذّرت المزامنة. للملف الذي عُدّل في مكان آخر مفتاح رئيسي مختلف. لم يُكتب أي شيء.';

  @override
  String get errorSyncNeedsPassword =>
      'تتعذّر المزامنة دون كلمة المرور. اقفل قاعدة البيانات وافتحها مجددًا بكلمة المرور الرئيسية. لم يُكتب أي شيء.';

  @override
  String get errorSyncDifferentDatabase =>
      'تعذّرت المزامنة لأن قاعدة بيانات أخرى حلّت محل الملف. لم يُكتب أي شيء.';

  @override
  String get syncNow => 'المزامنة الآن';

  @override
  String get syncInProgress => 'جارٍ المزامنة…';

  @override
  String get syncUnchanged => 'لم يتغير الملف. لا يوجد ما يمكن مزامنته.';

  @override
  String get syncDone =>
      'تمت مزامنة قاعدة البيانات مع التغييرات التي أُجريت في مكان آخر.';

  @override
  String get remoteServerSftp => 'SFTP';

  @override
  String get remoteAddressHintSftp => 'sftp://server:22/folder/';

  @override
  String get sshUseKey => 'استخدام مفتاح SSH خاص';

  @override
  String get sshPrivateKey => 'مفتاح OpenSSH الخاص';

  @override
  String get sshChooseKey => 'اختيار ملف المفتاح الخاص';

  @override
  String get sshPassphrase => 'عبارة مرور المفتاح الخاص';

  @override
  String get sshHostTitle => 'التحقق من خادم SSH';

  @override
  String sshHostBody(String server) {
    return 'هذا أول اتصال بـ $server. قارن هذه البصمة بالبصمة التي يقدّمها مسؤول الخادم قبل القبول.';
  }

  @override
  String get errorSshHostChanged =>
      'تغيّر مفتاح SSH للخادم فحُظر الاتصال. تحقّق من هوية الخادم مع مسؤوله.';

  @override
  String get errorSshKey => 'المفتاح الخاص غير صالح أو عبارة المرور غير صحيحة.';

  @override
  String get errorSftp =>
      'فشلت عملية SFTP. تحقّق من الأذونات ودعم الخادم لإعادة التسمية.';

  @override
  String get errorRemoteConflict =>
      'تغيّر ملف الخادم أثناء الحفظ. لم يُكتب شيء على الخادم. زامن ثم أعد المحاولة.';

  @override
  String get settingsRemoteCache =>
      'التخزين المؤقت المحلي لقواعد البيانات البعيدة';

  @override
  String get settingsRemoteCacheHint =>
      'احتفظ بنسخة KDBX مشفّرة مستثناة من النسخ الاحتياطي. لن يؤدي إيقاف الخيار إلى حذف التغييرات التي تنتظر الرفع.';

  @override
  String get settingsRemoteCacheClear => 'حذف النسخ المحلية المتزامنة';

  @override
  String get settingsRemoteCacheClearConfirm =>
      'ستُحفظ التغييرات التي تنتظر الرفع. يلزم الاتصال بالخادم لإعادة إنشاء النسخ المحلية.';

  @override
  String get settingsRemoteCacheClearDone => 'اكتمل تنظيف النسخ المتزامنة.';

  @override
  String get settingsRemoteCacheClearIncomplete =>
      'تعذّر التحقق من بعض النسخ أو تغيّرت أثناء التنظيف.';

  @override
  String get cacheOffline => 'دون اتصال: يجري استخدام النسخة المحلية المشفّرة.';

  @override
  String get cachePending =>
      'حُفظت التغييرات على هذا الجهاز وتنتظر الرفع إلى الخادم.';

  @override
  String get cacheUnavailable =>
      'التخزين المؤقت المحلي غير متاح. لا يُضمن توفر نسخة دون اتصال.';

  @override
  String get cacheChanged =>
      'تغيّرت النسخة المحلية في جلسة أخرى. أعد فتح قاعدة البيانات قبل المزامنة. لم تُستبدل أي نسخة.';

  @override
  String get unlockFromCache => 'فتح النسخة المحلية دون الاتصال بالخادم';

  @override
  String get cacheSyncFailed => 'فشلت المزامنة. النسخة المحلية محفوظة.';

  @override
  String get unlockChooseAgain => 'اختيار الملف مجددًا';

  @override
  String get groupCreate => 'مجموعة جديدة';

  @override
  String get groupEdit => 'تعديل المجموعة';

  @override
  String get iconImport => 'استيراد صورة';

  @override
  String get iconCustom => 'أيقونة مخصصة';

  @override
  String get databasesClose => 'إغلاق قاعدة البيانات';

  @override
  String get databasesMove => 'نقل إلى قاعدة بيانات أخرى';

  @override
  String get databasesMoveIncomplete => 'حُفظت النسخة ولكن تعذّرت إزالة الأصل.';

  @override
  String get databasesCopy => 'نسخ إلى قاعدة بيانات أخرى';

  @override
  String get linkedDatabaseFailure =>
      'تعذّر فتح قاعدة بيانات مرتبطة. إذا كانت على خادم فافتحها يدويًا أولًا واحفظ بيانات الدخول.';

  @override
  String get linkedDatabaseAdd => 'إضافة قاعدة بيانات مرتبطة';

  @override
  String get linkedDatabaseAddHint =>
      'تربط قاعدة بيانات أخرى مفتوحة لتُفتح تلقائيًا عند إلغاء قفل هذه القاعدة.';

  @override
  String get linkedDatabasePassword =>
      'كلمة مرور قاعدة البيانات المرتبطة (تُخزّن في هذه القاعدة)';

  @override
  String get linkedDatabaseDeviceWarning =>
      'يتضمن هذا الرابط قواعد خاصة بالأجهزة. سيؤدي السماح به إلى تفعيله على هذا الجهاز.';

  @override
  String get linkedDatabaseTitle => 'هل تريد فتح قاعدة البيانات المرتبطة؟';

  @override
  String linkedDatabaseBody(String database, String keyFile) {
    return 'هل تسمح بالوصول إلى $database؟ ملف المفتاح: $keyFile. سيُحفظ الإذن لهذا الرابط.';
  }

  @override
  String get linkedDatabaseAllow => 'سماح';

  @override
  String get databasesTitle => 'قواعد البيانات المفتوحة';

  @override
  String get databasesOpenAnother => 'فتح قاعدة بيانات أخرى';

  @override
  String get searchGoToGroup => 'الانتقال إلى المجموعة';

  @override
  String get groupName => 'اسم المجموعة';

  @override
  String get groupNameRequired => 'أدخل اسمًا للمجموعة.';

  @override
  String get groupDelete => 'حذف المجموعة';

  @override
  String get groupDeleteToBin =>
      'هل تريد نقل هذه المجموعة وجميع محتوياتها إلى سلة المحذوفات؟';

  @override
  String get groupDeletePermanent =>
      'هل تريد حذف هذه المجموعة وجميع محتوياتها نهائيًا؟ لا يمكن التراجع عن ذلك.';

  @override
  String get itemMoveTitle => 'نقل';

  @override
  String get itemNoDestination => 'لا توجد مجموعة وجهة متاحة.';

  @override
  String get itemRestore => 'استعادة';

  @override
  String get itemDuplicate => 'إنشاء نسخة';

  @override
  String get itemDuplicateSuffix => 'نسخة';

  @override
  String get errorItemOperation =>
      'هذا الإجراء غير مسموح به لهذا العنصر أو للمجموعة الوجهة.';

  @override
  String get errorFieldReference => 'تعذّر تحديد قيمة مرجع الحقل.';

  @override
  String get searchOptions => 'خيارات البحث';

  @override
  String get searchFieldTitle => 'العنوان';

  @override
  String get searchFieldUserName => 'اسم المستخدم';

  @override
  String get searchFieldUrl => 'URL';

  @override
  String get searchFieldPassword => 'كلمة المرور';

  @override
  String get searchFieldNotes => 'ملاحظات';

  @override
  String get searchFieldOther => 'حقول أخرى';

  @override
  String get searchFieldTags => 'الوسوم';

  @override
  String get searchFieldGroup => 'اسم المجموعة';

  @override
  String get searchCaseSensitive => 'تمييز حالة الأحرف';

  @override
  String get searchExcludeExpired => 'استبعاد الإدخالات المنتهية الصلاحية';

  @override
  String get searchRegex => 'تعبير نمطي';

  @override
  String get searchRegexError => 'التعبير غير صالح أو انتهت مهلة البحث.';

  @override
  String get searchRegexSubmit => 'أرسل طلب البحث لتنفيذ التعبير.';

  @override
  String get autofillSaveTitle => 'حفظ بيانات الدخول';

  @override
  String get autofillSaveDescription =>
      'راجع هذه التفاصيل ثم أنشئ إدخالًا جديدًا.';

  @override
  String get autofillSaveTarget => 'الموقع الإلكتروني أو التطبيق';

  @override
  String get autofillSaveUser => 'اسم المستخدم';

  @override
  String get autofillSaveDatabase => 'قاعدة البيانات';

  @override
  String get autofillSavePassword => 'كلمة المرور';

  @override
  String get autofillSaveConfirm => 'إنشاء إدخال';

  @override
  String get autofillSaveRetry =>
      'أغلق هذه الشاشة وأرسل بيانات تسجيل الدخول مجددًا لإعادة المحاولة.';

  @override
  String get groupAddTitle => 'إضافة';

  @override
  String get templatesInstall => 'إضافة القوالب الافتراضية';

  @override
  String get templatesInstallHint =>
      'تنشئ مجموعة قوالب تضم أمثلة جاهزة للبطاقات وشبكات Wi-Fi ووثائق الهوية.';

  @override
  String get templateShowAllFields => 'إظهار جميع الحقول';

  @override
  String get templatesInstallConfirm =>
      'هل تريد إضافة القوالب الافتراضية الناقصة إلى قاعدة البيانات؟';

  @override
  String get templatesInstallSuccess => 'القوالب الافتراضية جاهزة للاستخدام.';

  @override
  String get templateGroup => 'القوالب';

  @override
  String get templateIdCard => 'بطاقة هوية';

  @override
  String get templateWlan => 'شبكة محلية لاسلكية';

  @override
  String get templateNote => 'ملاحظة آمنة';

  @override
  String get templateCreditCard => 'بطاقة ائتمان';

  @override
  String get templateMembership => 'عضوية';

  @override
  String get templateNumber => 'الرقم';

  @override
  String get templateName => 'الاسم';

  @override
  String get templatePlace => 'مكان الإصدار';

  @override
  String get templateIssueDate => 'تاريخ الإصدار';

  @override
  String get templateHolder => 'حامل البطاقة';

  @override
  String get entryTemplateEmpty => 'إدخال جديد';

  @override
  String get entryMoreTemplates => 'المزيد من القوالب...';

  @override
  String get settingsExpireTan => 'إنهاء صلاحية إدخالات TAN عند فتحها';

  @override
  String get settingsExpireTanHint =>
      'وضع علامة على TAN بأنه استُخدم عند فتح تفاصيله.';

  @override
  String get entryEditTotpScan => 'مسح رمز QR';

  @override
  String get entryEditTotpScanError =>
      'الكاميرا غير متاحة. تحقّق من الأذونات وأعد المحاولة.';

  @override
  String get entryColor => 'اللون';

  @override
  String get entryColorNone => 'لا شيء';

  @override
  String entryColorIndicator(String color) {
    return 'اللون: $color';
  }

  @override
  String get entryColorRed => 'أحمر';

  @override
  String get entryColorOrange => 'برتقالي';

  @override
  String get entryColorYellow => 'أصفر';

  @override
  String get entryColorGreen => 'أخضر';

  @override
  String get entryColorTeal => 'أخضر مزرق';

  @override
  String get entryColorBlue => 'أزرق';

  @override
  String get entryColorPurple => 'بنفسجي';

  @override
  String get entryColorPink => 'وردي';

  @override
  String get entryColorBrown => 'بني';

  @override
  String get entryColorGray => 'رمادي';

  @override
  String get settingsLockInBackground => 'القفل في الخلفية';

  @override
  String get settingsLockInBackgroundHint =>
      'قفل قاعدة البيانات عند الانتقال إلى تطبيق آخر، باستثناء أنشطة النظام التي يفتحها التطبيق.';

  @override
  String get generatorSaveAsEntry => 'حفظ كإدخال جديد';

  @override
  String get generatorChooseGroup => 'اختيار المجموعة الوجهة';

  @override
  String get checkAllGood => 'كل شيء سليم';

  @override
  String get checkImprove => 'يمكن تحسينها';

  @override
  String get checkAttention => 'تحتاج إلى اهتمام';

  @override
  String get checkEmpty => 'لا توجد كلمات مرور لتحليلها';

  @override
  String checkSummary(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'حُلّلت $count كلمة مرور',
      many: 'حُلّلت $count كلمة مرور',
      few: 'حُلّلت $count كلمات مرور',
      two: 'حُلّلت كلمتا مرور',
      one: 'حُلّلت كلمة مرور واحدة',
      zero: 'لم تُحلّل أي كلمة مرور',
    );
    return '$_temp0. أُجري الفحص محليًا في الذاكرة فقط.';
  }

  @override
  String get checkDuplicates => 'المكررة';

  @override
  String get checkWeak => 'الضعيفة';

  @override
  String get checkOtherProtected => 'الحقول المحمية الأخرى';

  @override
  String checkExclusions(String references) {
    return 'العناصر المستثناة: إدخالات سلة المحذوفات والقوالب والحقول الفارغة وTOTP والمراجع $references.';
  }

  @override
  String checkSharedCount(int count) {
    return 'مستخدم في $count من الإدخالات';
  }

  @override
  String get checkVeryWeak => 'ضعيفة جدًا';

  @override
  String get checkWeakLevel => 'الضعيفة';

  @override
  String get checkTooShort => 'أقصر من اللازم';

  @override
  String get checkDigitsOnly => 'أرقام فقط';

  @override
  String get checkLowVariety => 'تنوع قليل أو تكرار';

  @override
  String get checkCommonPattern => 'نمط أو كلمة شائعة';

  @override
  String get checkLimitedComplexity => 'تعقيد محدود';

  @override
  String get checkProtectedExplanation =>
      'غالبًا ما تفرض الخدمة طولًا أو تنسيقًا رقميًا محددًا لرموز PIN وCVV والرموز الثانوية. لا تحدّثها إلا حيث يُسمح بقيم أطول أو فريدة.';

  @override
  String get checkReused => 'قيمة معاد استخدامها';

  @override
  String get changeKeyCurrentPassword => 'كلمة المرور الرئيسية الحالية';

  @override
  String get changeKeyCurrentRequired => 'أدخل كلمة المرور الحالية.';

  @override
  String get changeKeyWrongCurrentPassword => 'كلمة المرور الحالية غير صحيحة.';

  @override
  String get autofillNoFillableFields =>
      'لا يتضمن هذا الإدخال قيمًا للحقول التي يطلبها التطبيق أو الموقع. أضف اسم مستخدم أو كلمة مرور ثم أعد المحاولة.';

  @override
  String get dialogSaveUnencryptedTitle => 'حفظ دون تشفير';

  @override
  String get dialogRestoreVersionTitle => 'استعادة الإصدار';

  @override
  String get dialogDeleteVersionTitle => 'حذف الإصدار';

  @override
  String get dialogDiscardBody => 'إذا غادرت دون حفظ فستفقد تغييراتك.';

  @override
  String get dialogGroupBody => 'اختر اسم المجموعة وأيقونتها.';

  @override
  String get dialogLinkedDatabaseBody =>
      'اختر قاعدة البيانات المراد ربطها وأدخل كلمة مرورها.';

  @override
  String get dialogRemoteCredentialsBody =>
      'أدخل بيانات دخولك للاتصال بالخادم.';

  @override
  String get dialogProfileBody => 'اختر اسمًا لحفظ هذه الخيارات.';

  @override
  String get dialogFill => 'ملء';

  @override
  String get dialogAdd => 'إضافة';

  @override
  String get iconImportTooLarge =>
      'تتجاوز الصورة الأصلية حد 15 MB. اختر ملفًا أصغر.';

  @override
  String get iconImportUnsupported =>
      'تعذّر فك ترميز هذا الملف كصورة نقطية. اختر PNG أو JPEG أو WebP.';

  @override
  String get iconImportReadError =>
      'تعذّرت قراءة الملف. ربما لم يعد متاحًا أو أن موفّر الملفات رفض الإذن. اختره مجددًا.';

  @override
  String get iconImportOutputError =>
      'تعذّر إنشاء أيقونة PNG ‏(96 × 96، بحد أقصى 1 MB). جرّب صورة أخرى.';

  @override
  String get iconCropTitle => 'اقتصاص الأيقونة';

  @override
  String get iconCropBody => 'حرّك الصورة واضبط تكبيرها لتأطير أيقونة مربعة.';

  @override
  String get iconCropConfirm => 'استخدام الجزء المقتص';

  @override
  String get iconCropZoomIn => 'تكبير';

  @override
  String get iconCropZoomOut => 'تصغير';

  @override
  String get generatorCombined => 'مدمج';

  @override
  String get generatorSuffix => 'لاحقة عشوائية';

  @override
  String get generatorAdvanced => 'خيارات متقدمة';

  @override
  String get generatorStrengthLow => 'إنتروبيا منخفضة';

  @override
  String get generatorStrengthMedium => 'إنتروبيا متوسطة';

  @override
  String get generatorStrengthHigh => 'إنتروبيا مرتفعة';

  @override
  String get generatorProfileSimple => '12 محرفًا من الأحرف والأرقام';

  @override
  String get generatorProfileSpecial => '12 محرفًا تشمل رموزًا وأقواسًا';

  @override
  String get generatorProfileLong => '64 محرفًا من جميع المجموعات';

  @override
  String get generatorProfileWords => '7 كلمات بأحرف صغيرة من قائمة EFF';

  @override
  String get generatorProfileCombined =>
      '5 كلمات يبدأ كل منها بحرف كبير + محرفان';

  @override
  String get generatorRequiredCharacters => 'المحارف المطلوبة';

  @override
  String get generatorRequiredCharactersHint =>
      'سيُضمّن كل محرف مختلف، حتى إن تشابه شكله مع محرف آخر.';

  @override
  String get generatorCustomSeparator => 'فاصل مخصص';

  @override
  String get recycleBinEmpty => 'إفراغ سلة المحذوفات';

  @override
  String get recycleBinEmptyDescription =>
      'ستُحذف جميع الإدخالات والمجموعات الفرعية في سلة المحذوفات نهائيًا. لا يمكن التراجع عن هذا الإجراء.';

  @override
  String get recycleBinEmptyConfirm => 'إفراغ';

  @override
  String get errorSaveRecovery =>
      'قد يكون الملف الأصلي غير مكتمل أو تالفًا. صدّر النسخة المشفرة التي تم التحقق منها الآن قبل الإغلاق. يحتفظ Android بنسخة استرداد خاصة حتى يتم التحقق من الحفظ.';
}
