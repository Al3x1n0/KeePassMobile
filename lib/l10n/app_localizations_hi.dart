// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Hindi (`hi`).
class AppLocalizationsHi extends AppLocalizations {
  AppLocalizationsHi([String locale = 'hi']) : super(locale);

  @override
  String get templatesEmpty =>
      'कोई टेम्पलेट नहीं है। + से एक बनाएँ या सेटिंग्स से डिफ़ॉल्ट टेम्पलेट जोड़ें।';

  @override
  String get generateKeyFile => 'कुंजी फ़ाइल बनाएँ';

  @override
  String get errorCreateKeyFile =>
      'कुंजी फ़ाइल को सहेजकर सत्यापित नहीं किया जा सका।';

  @override
  String get settingsLanguage => 'भाषा';

  @override
  String get settingsLanguageSystem => 'सिस्टम';

  @override
  String get appTitle => 'KeePassMobile';

  @override
  String get navigationHome => 'होम';

  @override
  String get navigationGenerate => 'बनाएँ';

  @override
  String get navigationCheck => 'जाँच';

  @override
  String get demoDatabaseSubtitle => 'डेमो डेटाबेस · पासवर्ड: demo1234';

  @override
  String get demoDatabasePassword => 'डेमो पासवर्ड: demo1234';

  @override
  String get demoDatabaseRemoveTitle => 'डेमो डेटाबेस हटाएँ';

  @override
  String get demoDatabaseRemoveMessage =>
      'डेमो डेटाबेस हटाएँ? इसे वापस नहीं लाया जा सकेगा।';

  @override
  String get demoDatabaseRemoveWithRecents =>
      '“हाल की फ़ाइलें याद रखें” बंद करने से डेमो डेटाबेस भी हट जाएगा और वापस नहीं लाया जा सकेगा। जारी रखें?';

  @override
  String get demoDatabaseRemoveConfirm => 'पुष्टि करें';

  @override
  String get fileSelectTitle => 'डेटाबेस खोलें';

  @override
  String get fileSelectOpenMenu => 'डेटाबेस की कार्रवाइयाँ';

  @override
  String get fileSelectOpenFile => 'फ़ाइल खोलें';

  @override
  String get fileSelectNewDatabase => 'नया डेटाबेस';

  @override
  String get fileSelectRecentFiles => 'हाल की फ़ाइलें';

  @override
  String get fileSelectNoRecent =>
      'कोई हाल की फ़ाइल नहीं है। शुरू करने के लिए KeePass डेटाबेस (.kdbx) खोलें।';

  @override
  String get fileSelectRemove => 'हाल की फ़ाइलों से हटाएँ';

  @override
  String get remoteOpenTitle => 'सर्वर से खोलें';

  @override
  String get remoteServerType => 'सर्वर का प्रकार';

  @override
  String get remoteServerWebDav => 'WebDAV';

  @override
  String get remoteServerNextcloud => 'Nextcloud';

  @override
  String get remoteServerOwnCloud => 'ownCloud';

  @override
  String get remoteAddress => 'पता';

  @override
  String get remoteAddressHintWebDav => 'https://server/folder/';

  @override
  String get remoteAddressHintCloud => 'https://server';

  @override
  String get remoteUserName => 'उपयोगकर्ता नाम';

  @override
  String get remotePassword => 'पासवर्ड';

  @override
  String get remoteRemember => 'लॉगिन विवरण याद रखें';

  @override
  String get remoteRememberHint =>
      'ये डिवाइस के सुरक्षित स्टोरेज में सहेजे जाते हैं। अन्यथा फ़ाइल खोलते समय हर बार इन्हें दर्ज करना होगा।';

  @override
  String get remoteConnect => 'कनेक्ट करें';

  @override
  String get remoteUp => 'ऊपरी फ़ोल्डर';

  @override
  String get remoteEmptyFolder => 'खाली फ़ोल्डर';

  @override
  String get remoteCancel => 'रद्द करें';

  @override
  String get remoteSignIn => 'साइन इन करें';

  @override
  String remoteCredentialsTitle(String server) {
    return '$server पर साइन इन करें';
  }

  @override
  String get remoteCredentialsFailed =>
      'सर्वर ने उपयोगकर्ता नाम या पासवर्ड अस्वीकार कर दिया।';

  @override
  String get remoteCertificateTitle => 'अपरिचित प्रमाणपत्र';

  @override
  String remoteCertificateBody(String server) {
    return 'सिस्टम $server का प्रमाणपत्र नहीं पहचानता। इसे तभी स्वीकार करें जब नीचे दिया गया SHA-256 फ़िंगरप्रिंट आपके सर्वर के प्रमाणपत्र के फ़िंगरप्रिंट से मेल खाए:';
  }

  @override
  String get remoteCertificateAccept => 'स्वीकार करें';

  @override
  String get errorRemoteAuth =>
      'सर्वर ने उपयोगकर्ता नाम या पासवर्ड अस्वीकार कर दिया।';

  @override
  String get errorRemoteUnreachable =>
      'सर्वर तक पहुँचा नहीं जा सका। कनेक्शन और पता जाँचें।';

  @override
  String get errorRemoteNotFound => 'सर्वर पर फ़ाइल या फ़ोल्डर नहीं मिला।';

  @override
  String errorRemoteServer(int status) {
    return 'सर्वर से त्रुटि मिली ($status)।';
  }

  @override
  String get errorRemoteInsecure =>
      'https:// वाला पता इस्तेमाल करें। कनेक्शन एन्क्रिप्टेड होना चाहिए।';

  @override
  String get errorRemoteCanceled => 'सर्वर से कनेक्ट करना रद्द हुआ।';

  @override
  String get errorRemoteAddress => 'अमान्य पता।';

  @override
  String get unlockPassword => 'मुख्य पासवर्ड';

  @override
  String get unlockShowPassword => 'पासवर्ड दिखाएँ';

  @override
  String get unlockHidePassword => 'पासवर्ड छिपाएँ';

  @override
  String get unlockKeyFile => 'कुंजी फ़ाइल';

  @override
  String get unlockNoKeyFile => 'कोई कुंजी फ़ाइल नहीं';

  @override
  String get unlockChooseKeyFile => 'कुंजी फ़ाइल चुनें';

  @override
  String get unlockRemoveKeyFile => 'कुंजी फ़ाइल हटाएँ';

  @override
  String get unlockButton => 'अनलॉक करें';

  @override
  String get unlockInProgress => 'अनलॉक हो रहा है…';

  @override
  String get errorInvalidCredentials => 'पासवर्ड या कुंजी फ़ाइल ग़लत है।';

  @override
  String get errorFileCorrupted =>
      'फ़ाइल क्षतिग्रस्त है या KeePass डेटाबेस नहीं है।';

  @override
  String get errorUnsupported =>
      'डेटाबेस का फ़ॉर्मैट या एल्गोरिदम समर्थित नहीं है।';

  @override
  String get errorFileTooLarge => 'फ़ाइल 128 MiB की सीमा से बड़ी है।';

  @override
  String get errorDatabasePayloadTooLarge =>
      'डीकंप्रेस करने पर डेटाबेस आकार सीमा से बड़ा हो जाता है।';

  @override
  String get errorDatabaseKdfTooCostly =>
      'कुंजी व्युत्पत्ति की सेटिंग्स के लिए समर्थित सीमा से अधिक मेमोरी या गणना चाहिए।';

  @override
  String get errorKeyFileUnavailable =>
      'कुंजी फ़ाइल पढ़ी नहीं जा सकी। इसे दोबारा चुनें।';

  @override
  String get errorFileUnavailable =>
      'डेटाबेस पढ़ा नहीं जा सका। फ़ाइल दोबारा खोलें।';

  @override
  String get errorGeneric => 'डेटाबेस खोला नहीं जा सका।';

  @override
  String get groupLock => 'डेटाबेस लॉक करें';

  @override
  String get groupEmpty => 'यह समूह खाली है।';

  @override
  String get entryUntitled => '(शीर्षक नहीं है)';

  @override
  String get cancel => 'रद्द करें';

  @override
  String get saving => 'सहेजा जा रहा है…';

  @override
  String get searchTitle => 'खोजें';

  @override
  String get searchHint => 'प्रविष्टियाँ खोजें';

  @override
  String get searchClear => 'खोज साफ़ करें';

  @override
  String get searchNoResults => 'कोई प्रविष्टि नहीं मिली।';

  @override
  String get favoritesTitle => 'पसंदीदा';

  @override
  String get recentPasswordsTitle => 'हाल के पासवर्ड';

  @override
  String get settingsRecentPasswordsHint =>
      'जब आप किसी प्रविष्टि से फ़ील्ड या OTP कोड कॉपी करें, तो उसे होम पर दिखाएँ।';

  @override
  String get settingsRecentPasswordLimit => 'हाल के पासवर्ड की संख्या';

  @override
  String get favoritesEmpty => 'कोई पसंदीदा प्रविष्टि नहीं है।';

  @override
  String get entryFavoriteAdd => 'पसंदीदा में जोड़ें';

  @override
  String get entryFavoriteRemove => 'पसंदीदा से हटाएँ';

  @override
  String get groupAddEntry => 'प्रविष्टि या समूह जोड़ें';

  @override
  String get entryTitle => 'शीर्षक';

  @override
  String get entryUserName => 'उपयोगकर्ता नाम';

  @override
  String get entryPassword => 'पासवर्ड';

  @override
  String get entryUrl => 'URL';

  @override
  String get entryOverrideUrl => 'वैकल्पिक URL';

  @override
  String get entryNotes => 'नोट्स';

  @override
  String entryCopy(String field) {
    return '$field कॉपी करें';
  }

  @override
  String get entryShow => 'दिखाएँ';

  @override
  String get entryHide => 'छिपाएँ';

  @override
  String get entryHiddenValue => 'छिपा हुआ मान';

  @override
  String entryCopied(int seconds) {
    String _temp0 = intl.Intl.pluralLogic(
      seconds,
      locale: localeName,
      other: 'कॉपी हो गया। $seconds सेकंड में क्लिपबोर्ड साफ़ हो जाएगा।',
      one: 'कॉपी हो गया। $seconds सेकंड में क्लिपबोर्ड साफ़ हो जाएगा।',
    );
    return '$_temp0';
  }

  @override
  String get entryEdit => 'बदलें';

  @override
  String get entryDelete => 'मिटाएँ';

  @override
  String itemsSelected(int count) {
    return '$count चुने गए';
  }

  @override
  String get itemsSelectAll => 'सभी चुनें';

  @override
  String get itemsSelectAllShort => 'सभी चुनें';

  @override
  String get itemsDeleteRecycle =>
      'चुने गए आइटम और उनकी सामग्री रीसायकल बिन में भेजें?';

  @override
  String get itemsDeletePermanent =>
      'चुने गए आइटम और उनकी सामग्री हमेशा के लिए मिटाएँ? इसे वापस नहीं किया जा सकता।';

  @override
  String get entryDeleteConfirmRecycle =>
      'यह प्रविष्टि मिटाएँ? इसे रीसायकल बिन में भेज दिया जाएगा।';

  @override
  String get entryDeleteConfirmPermanent =>
      'यह प्रविष्टि हमेशा के लिए मिटाएँ? इसे वापस नहीं किया जा सकता।';

  @override
  String get entryEditTitleNew => 'नई प्रविष्टि';

  @override
  String get entryEditTitle => 'प्रविष्टि बदलें';

  @override
  String get entryEditSave => 'सहेजें';

  @override
  String get entryEditAddField => 'फ़ील्ड जोड़ें';

  @override
  String get entryEditFieldName => 'फ़ील्ड का नाम';

  @override
  String get entryEditFieldValue => 'मान';

  @override
  String get entryEditFieldProtected => 'सुरक्षित';

  @override
  String get entryEditRemoveField => 'फ़ील्ड हटाएँ';

  @override
  String get entryEditFieldNameRequired => 'नाम दर्ज करें';

  @override
  String get entryEditFieldNameDuplicate => 'यह नाम पहले से इस्तेमाल में है';

  @override
  String get entryEditFieldNameReserved =>
      'यह नाम एक मानक फ़ील्ड के लिए आरक्षित है';

  @override
  String get entryEditDiscardTitle => 'अपने बदलाव छोड़ दें?';

  @override
  String get entryEditDiscard => 'बदलाव छोड़ें';

  @override
  String get entryEditKeepEditing => 'यहीं रहें';

  @override
  String get errorSaveUnavailable =>
      'फ़ाइल अब उपलब्ध नहीं है। आपके बदलाव सहेजे नहीं गए।';

  @override
  String get errorSaveFailed => 'सहेजना विफल रहा। आपके बदलाव सहेजे नहीं गए।';

  @override
  String get errorSaveBusy => 'फ़ाइल पहले से सहेजी जा रही है।';

  @override
  String get errorSaveLocked => 'डेटाबेस लॉक कर दिया गया है।';

  @override
  String get entryEditGenerate => 'पासवर्ड बनाएँ';

  @override
  String get entryTotp => 'TOTP';

  @override
  String entryTotpRemaining(int seconds) {
    return '$seconds से.';
  }

  @override
  String get entryTotpInvalid => 'TOTP सेटिंग्स अमान्य हैं।';

  @override
  String get generatorTitle => 'पासवर्ड जनरेटर';

  @override
  String get generatorUse => 'इस्तेमाल करें';

  @override
  String get generatorRegenerate => 'दोबारा बनाएँ';

  @override
  String generatorEntropy(int bits) {
    return 'एंट्रॉपी: $bits बिट';
  }

  @override
  String get generatorInvalid =>
      'कम से कम एक प्रकार का वर्ण या शब्दों की संख्या चुनें।';

  @override
  String get generatorNoValue => 'नया पासवर्ड बनाएँ';

  @override
  String get generatorProfile => 'प्रोफ़ाइल';

  @override
  String get generatorProfileCustom => 'कस्टम';

  @override
  String get generatorCharacters => 'वर्ण';

  @override
  String get generatorLength => 'लंबाई';

  @override
  String get generatorUpperCase => 'बड़े अक्षर (A-Z)';

  @override
  String get generatorLowerCase => 'छोटे अक्षर (a-z)';

  @override
  String get generatorDigits => 'अंक (0-9)';

  @override
  String get generatorMinus => 'ऋण चिह्न (-)';

  @override
  String get generatorUnderline => 'अंडरस्कोर (_)';

  @override
  String get generatorSpace => 'स्पेस';

  @override
  String get generatorSpecials => 'विशेष चिह्न';

  @override
  String get generatorSpecialsExtended => 'अतिरिक्त विशेष चिह्न';

  @override
  String generatorBrackets(String chars) {
    return 'कोष्ठक ($chars)';
  }

  @override
  String generatorExcludeLookAlike(String chars) {
    return 'एक जैसे दिखने वाले वर्ण छोड़ें ($chars)';
  }

  @override
  String get generatorAtLeastOne => 'हर समूह से कम से कम एक वर्ण';

  @override
  String get generatorPassphrase => 'पासफ़्रेज़';

  @override
  String get generatorWordCount => 'शब्दों की संख्या';

  @override
  String get generatorSeparator => 'विभाजक';

  @override
  String get generatorCaseLower => 'छोटे अक्षर';

  @override
  String get generatorCaseUpper => 'बड़े अक्षर';

  @override
  String get generatorCasePascal => 'पहला अक्षर बड़ा';

  @override
  String get settingsTitle => 'सेटिंग्स';

  @override
  String get settingsDatabase => 'डेटाबेस';

  @override
  String get settingsSecurity => 'सुरक्षा';

  @override
  String get settingsDisplay => 'दिखावट';

  @override
  String get settingsFiles => 'फ़ाइलें';

  @override
  String get settingsSourceCode => 'स्रोत कोड';

  @override
  String get settingsSourceCodeHost => 'GitHub';

  @override
  String get settingsPrivacyPolicy => 'गोपनीयता नीति';

  @override
  String get settingsAbout => 'परिचय';

  @override
  String get settingsAppVersion => 'ऐप संस्करण';

  @override
  String get settingsClipboardTimeout => 'क्लिपबोर्ड साफ़ करने का समय';

  @override
  String get settingsLockTimeout => 'निष्क्रिय रहने पर लॉक करें';

  @override
  String get settingsLockNever => 'कभी नहीं';

  @override
  String settingsSeconds(int seconds) {
    String _temp0 = intl.Intl.pluralLogic(
      seconds,
      locale: localeName,
      other: '$seconds सेकंड',
      one: '$seconds सेकंड',
    );
    return '$_temp0';
  }

  @override
  String settingsMinutes(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes मिनट',
      one: '$minutes मिनट',
    );
    return '$_temp0';
  }

  @override
  String get settingsLockOnScreenOff => 'स्क्रीन बंद होने पर लॉक करें';

  @override
  String get settingsLockOnScreenOffHint =>
      'iOS पर डिवाइस लॉक होने के साथ डेटाबेस तभी लॉक होता है जब पासकोड सेट हो।';

  @override
  String get settingsSecureScreen => 'स्क्रीन सुरक्षा';

  @override
  String get screenProtectionWarning =>
      'स्क्रीन सुरक्षा लागू नहीं हो सकी। जारी रखने पर स्क्रीनशॉट या स्क्रीन रिकॉर्डिंग में आपका डेटाबेस दिखाई दे सकता है।';

  @override
  String get screenProtectionContinue => 'जोखिम स्वीकार कर जारी रखें';

  @override
  String get settingsSecureScreenHint =>
      'स्क्रीनशॉट और स्क्रीन रिकॉर्डिंग रोकता है और हाल के ऐप्स में प्रीव्यू छिपाता है।';

  @override
  String get settingsOpenNotification => 'खुले डेटाबेस की सूचना';

  @override
  String get settingsOpenNotificationHint =>
      'डेटाबेस खुला रहने पर उसे लॉक करने के विकल्प के साथ सूचना दिखाएँ।';

  @override
  String get settingsAutofill => 'ऑटोफ़िल';

  @override
  String get settingsAutofillOn => 'KeePassMobile आपकी ऑटोफ़िल सेवा है';

  @override
  String get settingsAutofillOff =>
      'सिस्टम सेटिंग्स में KeePassMobile चुनने के लिए टैप करें';

  @override
  String get autofillChooseDatabase => 'डेटाबेस चुनें';

  @override
  String get autofillNoRecentFiles =>
      'हाल में कोई डेटाबेस नहीं खुला। पहले KeePassMobile में डेटाबेस खोलें।';

  @override
  String get autofillClose => 'बंद करें';

  @override
  String get autofillPickTitle => 'प्रविष्टि चुनें';

  @override
  String autofillFor(String target) {
    return '$target के लिए';
  }

  @override
  String get autofillMatches => 'इस ऐप या साइट की प्रविष्टियाँ';

  @override
  String autofillSiteInApp(String domain, String app) {
    return '$app में $domain';
  }

  @override
  String get autofillApproximateTitle => 'प्राप्तकर्ता की पुष्टि करें';

  @override
  String autofillApproximateBody(String entry, String target) {
    return '“$entry” केवल संबंधित डोमेन या खोज के शब्दों से मेल खाती है। इसका लॉगिन विवरण $target में भरें?';
  }

  @override
  String autofillAppIdentityWarning(String entry, String app) {
    return '“$entry” प्रविष्टि $app से जुड़ी है। इसका लॉगिन विवरण भरने से पहले पुष्टि करें कि आप इंस्टॉल किए गए इस ऐप को पहचानते हैं।';
  }

  @override
  String get autofillFillAndRememberApp => 'याद रखें';

  @override
  String get autofillSaveAndRememberApp => 'प्रविष्टि बनाएँ और ऐप याद रखें';

  @override
  String get autofillRememberAppSignature =>
      '“याद रखें” चुनने से विवरण अभी भर दिए जाएँगे और अगली बार के लिए ऐप का हस्ताक्षर प्रमाणपत्र इस डिवाइस पर सहेज लिया जाएगा।';

  @override
  String get autofillNoMatches =>
      'कोई प्रविष्टि नहीं मिली। नीचे डेटाबेस में खोजें।';

  @override
  String get autofillSearchAll => 'डेटाबेस में खोजें';

  @override
  String get autofillSearchHint => 'खोजें';

  @override
  String autofillDomainWarning(String app, String domain) {
    return '$app का कहना है कि वह $domain साइट दिखा रहा है। कोई दूसरा ऐप भी साइट का लॉगिन विवरण पाने के लिए ऐसा दावा कर सकता है। साइट की प्रविष्टियाँ तभी इस्तेमाल करें जब आपको ऐप पर भरोसा हो।';
  }

  @override
  String get autofillUseDomainOnce => 'इस बार साइट इस्तेमाल करें';

  @override
  String get autofillUseDomainAlways => 'इस ऐप में हमेशा साइट इस्तेमाल करें';

  @override
  String get autofillRememberTitle => 'यह प्रविष्टि याद रखें?';

  @override
  String autofillRememberBody(String target, String entry, String field) {
    return '“$entry” से विवरण भरें और $target से इसका संबंध याद रखें। प्रविष्टि में $field फ़ील्ड जोड़ी जाएगी और डेटाबेस सहेजा जाएगा।';
  }

  @override
  String get autofillFillOnly => 'सिर्फ़ एक बार';

  @override
  String get autofillFillAndRemember => 'याद रखें';

  @override
  String get openNotificationChannel => 'खुला डेटाबेस';

  @override
  String get openNotificationText => 'डेटाबेस खुला है';

  @override
  String get openNotificationLock => 'लॉक करें';

  @override
  String get settingsMaskPassword => 'पासवर्ड छिपाएँ';

  @override
  String get settingsMaskTotp => 'TOTP कोड छिपाएँ';

  @override
  String get settingsShowGroupNameInSearch =>
      'खोज परिणामों में समूह का नाम दिखाएँ';

  @override
  String get settingsShowGroupInEntry => 'प्रविष्टि के विवरण में समूह दिखाएँ';

  @override
  String get settingsListTextSize => 'सूची में टेक्स्ट का आकार';

  @override
  String get settingsSizeSmall => 'छोटा';

  @override
  String get settingsSizeMedium => 'मध्यम';

  @override
  String get settingsSizeLarge => 'बड़ा';

  @override
  String get entryGroup => 'समूह';

  @override
  String get entryCreated => 'बनाया गया';

  @override
  String get entryModified => 'पिछला बदलाव';

  @override
  String get settingsShowUserName => 'सूचियों में उपयोगकर्ता नाम दिखाएँ';

  @override
  String get settingsTheme => 'थीम';

  @override
  String get settingsThemeSystem => 'सिस्टम';

  @override
  String get settingsThemeLight => 'लाइट';

  @override
  String get settingsThemeDark => 'डार्क';

  @override
  String get settingsRememberRecentFiles => 'हाल की फ़ाइलें याद रखें';

  @override
  String get settingsRememberKeyFile => 'कुंजी फ़ाइल याद रखें';

  @override
  String get createDatabaseTitle => 'नया डेटाबेस';

  @override
  String get createDatabaseConfirm => 'पासवर्ड की पुष्टि करें';

  @override
  String get createDatabaseButton => 'डेटाबेस बनाएँ';

  @override
  String get createDatabaseInProgress => 'बनाया जा रहा है…';

  @override
  String get createDatabaseKeyRequired =>
      'पासवर्ड दर्ज करें या कुंजी फ़ाइल चुनें।';

  @override
  String get createDatabaseMismatch => 'पासवर्ड मेल नहीं खाते।';

  @override
  String get createDatabaseInfo =>
      'डेटाबेस में KDBX 4, AES-256 और Argon2id (64 MiB) इस्तेमाल होते हैं। अगले चरण में इसे सहेजने की जगह चुनें।';

  @override
  String get errorCreateFailed =>
      'डेटाबेस बनाया नहीं जा सका। कोई फ़ाइल नहीं खोली गई।';

  @override
  String get groupMore => 'अन्य कार्रवाइयाँ';

  @override
  String get groupSort => 'क्रमबद्ध करें';

  @override
  String get groupSortAscending => 'नाम: A–Z';

  @override
  String get groupSortDescending => 'नाम: Z–A';

  @override
  String get groupSortDatabase => 'डेटाबेस का क्रम';

  @override
  String get groupSortModification => 'पिछला बदलाव: नवीनतम पहले';

  @override
  String get groupSortCreation => 'बनाने का समय: सबसे पुरानी पहले';

  @override
  String get dbSettingsTitle => 'डेटाबेस सेटिंग्स';

  @override
  String get dbSettingsTemplatesGroup => 'प्रविष्टि टेम्पलेट का समूह';

  @override
  String get dbSettingsTemplatesNone => 'कोई नहीं';

  @override
  String get dbSettingsName => 'डेटाबेस का नाम';

  @override
  String get dbSettingsRootGroupName => 'मूल समूह का नाम';

  @override
  String get dbSettingsDefaultUserName => 'डिफ़ॉल्ट उपयोगकर्ता नाम';

  @override
  String get dbSettingsRecycleBin => 'रीसायकल बिन';

  @override
  String get dbSettingsHistoryMaxItems =>
      'प्रविष्टि के इतिहास में संस्करणों की संख्या';

  @override
  String get dbSettingsHistoryMaxSize =>
      'प्रविष्टि के इतिहास का अधिकतम आकार (MiB)';

  @override
  String get dbSettingsEmptyUnlimited => 'खाली छोड़ें: कोई सीमा नहीं';

  @override
  String dbSettingsEncryption(int version) {
    return 'एन्क्रिप्शन (KDBX $version)';
  }

  @override
  String get dbSettingsCipher => 'साइफ़र';

  @override
  String get dbSettingsKdf => 'कुंजी व्युत्पत्ति';

  @override
  String get dbSettingsRounds => 'रूपांतरण चक्र';

  @override
  String get dbSettingsMemory => 'मेमोरी (MiB)';

  @override
  String get dbSettingsIterations => 'पुनरावृत्तियाँ';

  @override
  String get dbSettingsParallelism => 'समानांतरता (थ्रेड)';

  @override
  String get dbSettingsMeasure => 'खुलने का समय मापें';

  @override
  String dbSettingsMeasured(String seconds) {
    return 'इस डिवाइस पर खुलने में लगभग $seconds सेकंड लगते हैं।';
  }

  @override
  String dbSettingsRange(int min, int max) {
    return '$min से $max के बीच का मान दर्ज करें।';
  }

  @override
  String get dbSettingsSaved => 'डेटाबेस सेटिंग्स सहेजी गईं।';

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
  String get changeKeyTitle => 'मुख्य कुंजी बदलें';

  @override
  String get changeKeyNewPassword => 'नया मुख्य पासवर्ड';

  @override
  String get changeKeyButton => 'कुंजी बदलें';

  @override
  String get changeKeyInProgress => 'कुंजी बदली जा रही है…';

  @override
  String get changeKeyInfo => 'बदलाव के बाद डेटाबेस केवल नई कुंजी से खुलेगा।';

  @override
  String get changeKeyDone => 'मुख्य कुंजी बदल गई।';

  @override
  String get exportTitle => 'एक कॉपी निर्यात करें';

  @override
  String exportDone(String name) {
    return 'एन्क्रिप्टेड कॉपी निर्यात हुई: $name';
  }

  @override
  String get entryEditTotpSetup => 'TOTP सेट करें';

  @override
  String get entryEditTotpUri => 'otpauth:// URI';

  @override
  String get entryEditTotpHint =>
      'सेवा से मिला otpauth:// पता चिपकाएँ। यह अक्सर QR कोड के पास दिखता है। इससे प्रविष्टि की मौजूदा TOTP सेटिंग्स बदल जाएँगी।';

  @override
  String get entryEditTotpInvalid => 'अमान्य otpauth:// URI।';

  @override
  String get entryEditTotpApply => 'लागू करें';

  @override
  String get generatorSaveProfile => 'प्रोफ़ाइल के रूप में सहेजें';

  @override
  String get generatorRemoveProfile => 'प्रोफ़ाइल हटाएँ';

  @override
  String get generatorProfileName => 'प्रोफ़ाइल का नाम';

  @override
  String get generatorProfileReserved =>
      'यह नाम एक अंतर्निहित प्रोफ़ाइल का है।';

  @override
  String get fileSelectNotPersistent =>
      'यह फ़ाइल ऐप खुले रहने तक ही उपलब्ध है। बाद में इसे दोबारा चुनना होगा।';

  @override
  String get deviceBlockedTitle => 'डिवाइस सुरक्षित नहीं है';

  @override
  String get deviceBlockedBody =>
      'KeePassMobile का उपयोग रूट किए गए, जेलब्रेक किए गए या असुरक्षित ढंग से सेट किए गए डिवाइस पर नहीं किया जा सकता। आपके डेटाबेस की सुरक्षा के लिए ऐप लॉक रहेगा।';

  @override
  String get entryIcon => 'आइकन';

  @override
  String get entryEditChooseIcon => 'आइकन चुनें';

  @override
  String entryEditIconNumber(int number) {
    return 'आइकन $number';
  }

  @override
  String get entryExpires => 'समाप्ति';

  @override
  String entryExpiresOn(String date) {
    return '$date को समाप्त होगी';
  }

  @override
  String entryExpiredOn(String date) {
    return '$date को समाप्त हुई';
  }

  @override
  String get entryEditExpiryDate => 'समाप्ति तिथि';

  @override
  String get entryTags => 'टैग';

  @override
  String get entryEditTagsHint => 'कॉमा या सेमीकोलन से अलग करें';

  @override
  String get entryHistory => 'इतिहास';

  @override
  String entryHistoryVersion(String date) {
    return '$date का संस्करण';
  }

  @override
  String entryHistoryReadOnly(String version) {
    return '$version, केवल पढ़ने के लिए।';
  }

  @override
  String get entryHistoryRestore => 'बहाल करें';

  @override
  String get entryHistoryDelete => 'संस्करण मिटाएँ';

  @override
  String get entryHistoryRestoreConfirm =>
      'यह संस्करण बहाल करें? मौजूदा संस्करण इतिहास में बना रहेगा।';

  @override
  String get entryHistoryDeleteConfirm =>
      'इतिहास से यह संस्करण मिटाएँ? इसे वापस नहीं किया जा सकता।';

  @override
  String get entryHistoryUndated => 'बिना तारीख का संस्करण';

  @override
  String get close => 'बंद करें';

  @override
  String get entryAttachments => 'अटैचमेंट';

  @override
  String get entryEditAttachmentAdd => 'अटैचमेंट जोड़ें';

  @override
  String get entryEditAttachmentRemove => 'अटैचमेंट हटाएँ';

  @override
  String get entryEditAttachmentUnreadable => 'चुनी गई फ़ाइल पढ़ी नहीं जा सकी।';

  @override
  String entryEditAttachmentTooLarge(String size) {
    return 'फ़ाइल का आकार $size की सीमा से बड़ा है।';
  }

  @override
  String get entryEditAttachmentExistsTitle => 'अटैचमेंट पहले से मौजूद है';

  @override
  String entryEditAttachmentExists(String name) {
    return 'इस प्रविष्टि में “$name” नाम का अटैचमेंट पहले से है। इसे बदलें या दोनों रखें?';
  }

  @override
  String get entryEditAttachmentReplace => 'बदलें';

  @override
  String get entryEditAttachmentRename => 'दोनों रखें';

  @override
  String get entryAttachmentNoPreview =>
      'इस प्रकार की फ़ाइल का प्रीव्यू उपलब्ध नहीं है।';

  @override
  String entryAttachmentSave(String name) {
    return '$name सहेजें';
  }

  @override
  String entryAttachmentSaveWarning(String name) {
    return '“$name” बिना एन्क्रिप्शन के सहेजी जाएगी। डेटाबेस का एन्क्रिप्शन इस फ़ाइल पर लागू नहीं होगा और जिसे भी फ़ाइल तक पहुँच होगी, वह इसे पढ़ सकेगा। जारी रखें?';
  }

  @override
  String get entryAttachmentSaveConfirm => 'सहेजें';

  @override
  String entryAttachmentSaved(String name) {
    return 'अटैचमेंट सहेजा गया: $name';
  }

  @override
  String get entryAttachmentSaveFailed => 'अटैचमेंट सहेजा नहीं जा सका।';

  @override
  String get entryUrlOpen => 'ब्राउज़र में खोलें';

  @override
  String get entryUrlNotSupported => 'केवल http और https पते खोले जा सकते हैं।';

  @override
  String get entryUrlNoApp => 'इस पते को खोलने वाला कोई ऐप नहीं है।';

  @override
  String get unlockBiometric => 'बायोमेट्रिक से अनलॉक करें';

  @override
  String get biometricPromptTitle => 'डेटाबेस अनलॉक करें';

  @override
  String get biometricPromptCancel => 'पासवर्ड इस्तेमाल करें';

  @override
  String get biometricEnableTitle => 'बायोमेट्रिक अनलॉक चालू करें';

  @override
  String get biometricUpdateTitle => 'बायोमेट्रिक अनलॉक अपडेट करें';

  @override
  String get errorBiometricUnavailable =>
      'बायोमेट्रिक उपलब्ध नहीं है। डिवाइस पर फ़िंगरप्रिंट या चेहरा पंजीकृत करें और स्क्रीन लॉक सेट करें।';

  @override
  String get errorBiometricFailed =>
      'बायोमेट्रिक अनलॉक विफल रहा। पासवर्ड इस्तेमाल करें।';

  @override
  String get errorBiometricInvalidated =>
      'डिवाइस का बायोमेट्रिक डेटा बदलने की वजह से बायोमेट्रिक अनलॉक बंद कर दिया गया है। पासवर्ड से अनलॉक करें और डेटाबेस सेटिंग्स में इसे फिर चालू करें।';

  @override
  String get errorBiometricStale =>
      'डेटाबेस कहीं और बदला गया है या इसकी कुंजी बदल गई है। पासवर्ड से अनलॉक करें। बायोमेट्रिक अनलॉक अपडेट हो जाएगा।';

  @override
  String get dbSettingsBiometric => 'बायोमेट्रिक अनलॉक';

  @override
  String get dbSettingsBiometricInfo =>
      'यह डेटाबेस फ़िंगरप्रिंट या चेहरे से खोलें। डिवाइस पर केवल व्युत्पन्न कुंजी रखी जाती है, जो बायोमेट्रिक से सुरक्षित रहती है।';

  @override
  String get dbSettingsKdfLocked =>
      'बायोमेट्रिक अनलॉक चालू रहने पर कुंजी व्युत्पत्ति तय रहती है। इसे बदलने के लिए बायोमेट्रिक अनलॉक बंद करें, डेटाबेस लॉक करें और पासवर्ड से फिर खोलें।';

  @override
  String get errorSaveKdfLocked =>
      'इस सत्र में कुंजी व्युत्पत्ति नहीं बदली जा सकती। डेटाबेस पासवर्ड से खोलें।';

  @override
  String get changeKeyDoneBiometricOff =>
      'मुख्य कुंजी बदल गई। बायोमेट्रिक अनलॉक बंद हो गया है। इसे डेटाबेस सेटिंग्स में फिर चालू करें।';

  @override
  String get biometricOfferTitle => 'बायोमेट्रिक अनलॉक';

  @override
  String get biometricOfferBody =>
      'यह डेटाबेस फ़िंगरप्रिंट या चेहरे से खोलें? व्युत्पन्न कुंजी इसी डिवाइस पर बायोमेट्रिक सुरक्षा में रहेगी। इस डेटाबेस के लिए दोबारा यह सुझाव न पाने के लिए “कभी नहीं” चुनें। इसे सेटिंग्स → डेटाबेस सेटिंग्स से चालू कर सकते हैं।';

  @override
  String get biometricOfferEnable => 'चालू करें';

  @override
  String get biometricOfferNever => 'कभी नहीं';

  @override
  String get biometricOfferEnabled => 'बायोमेट्रिक अनलॉक चालू है।';

  @override
  String get externalChangeTitle => 'फ़ाइल कहीं और बदली गई';

  @override
  String externalChangeBody(String name) {
    return 'खोलने के बाद “$name” को दूसरे ऐप या डिवाइस ने बदला है। सिंक करने से दोनों संस्करण मिल जाएँगे। ओवरराइट करने से फ़ाइल इस संस्करण से बदल जाएगी और कहीं और किए गए बदलाव खो जाएँगे।';
  }

  @override
  String get externalChangeSynchronize => 'सिंक करें';

  @override
  String get externalChangeOverwrite => 'ओवरराइट करें';

  @override
  String get externalChangeCancel => 'रद्द करें';

  @override
  String get errorSaveExternalCanceled =>
      'सहेजना रद्द हुआ क्योंकि फ़ाइल कहीं और बदली गई थी। आपके बदलाव सहेजे नहीं गए।';

  @override
  String get errorSyncKeyMismatch =>
      'सिंक नहीं हो सका। कहीं और बदली गई फ़ाइल की मुख्य कुंजी अलग है। कुछ भी नहीं लिखा गया।';

  @override
  String get errorSyncNeedsPassword =>
      'पासवर्ड के बिना सिंक नहीं हो सकता। डेटाबेस लॉक करें और मुख्य पासवर्ड से दोबारा खोलें। कुछ भी नहीं लिखा गया।';

  @override
  String get errorSyncDifferentDatabase =>
      'सिंक नहीं हो सका। फ़ाइल की जगह दूसरा डेटाबेस आ गया है। कुछ भी नहीं लिखा गया।';

  @override
  String get syncNow => 'अभी सिंक करें';

  @override
  String get syncInProgress => 'सिंक हो रहा है…';

  @override
  String get syncUnchanged =>
      'फ़ाइल नहीं बदली है। सिंक करने के लिए कुछ नहीं है।';

  @override
  String get syncDone => 'कहीं और किए गए बदलाव डेटाबेस से सिंक हो गए हैं।';

  @override
  String get remoteServerSftp => 'SFTP';

  @override
  String get remoteAddressHintSftp => 'sftp://server:22/folder/';

  @override
  String get sshUseKey => 'SSH निजी कुंजी इस्तेमाल करें';

  @override
  String get sshPrivateKey => 'OpenSSH निजी कुंजी';

  @override
  String get sshChooseKey => 'निजी कुंजी फ़ाइल चुनें';

  @override
  String get sshPassphrase => 'निजी कुंजी का पासफ़्रेज़';

  @override
  String get sshHostTitle => 'SSH सर्वर सत्यापित करें';

  @override
  String sshHostBody(String server) {
    return '$server से यह पहला कनेक्शन है। स्वीकार करने से पहले इस फ़िंगरप्रिंट का मिलान सर्वर व्यवस्थापक से मिले फ़िंगरप्रिंट से करें।';
  }

  @override
  String get errorSshHostChanged =>
      'सर्वर की SSH कुंजी बदल गई है। कनेक्शन रोक दिया गया है। सर्वर की पहचान उसके व्यवस्थापक से सत्यापित करें।';

  @override
  String get errorSshKey => 'निजी कुंजी अमान्य है या पासफ़्रेज़ ग़लत है।';

  @override
  String get errorSftp =>
      'SFTP कार्रवाई विफल रही। अनुमतियाँ जाँचें और देखें कि सर्वर फ़ाइल का नाम बदलने देता है या नहीं।';

  @override
  String get errorRemoteConflict =>
      'सहेजते समय सर्वर पर फ़ाइल बदल गई। सर्वर पर कुछ भी नहीं लिखा गया। सिंक करके फिर कोशिश करें।';

  @override
  String get settingsRemoteCache => 'दूरस्थ डेटाबेस का स्थानीय कैश';

  @override
  String get settingsRemoteCacheHint =>
      'एन्क्रिप्टेड KDBX कॉपी रखें, जो बैकअप में शामिल नहीं होगी। इसे बंद करने पर अपलोड की प्रतीक्षा कर रहे बदलाव नहीं मिटेंगे।';

  @override
  String get settingsRemoteCacheClear => 'सिंक की गई स्थानीय कॉपियाँ मिटाएँ';

  @override
  String get settingsRemoteCacheClearConfirm =>
      'अपलोड की प्रतीक्षा कर रहे बदलाव बने रहेंगे। स्थानीय कॉपियाँ फिर बनाने के लिए सर्वर से कनेक्शन चाहिए।';

  @override
  String get settingsRemoteCacheClearDone =>
      'सिंक की गई कॉपियों की सफ़ाई पूरी हुई।';

  @override
  String get settingsRemoteCacheClearIncomplete =>
      'कुछ कॉपियाँ सत्यापित नहीं हो सकीं या सफ़ाई के दौरान बदल गईं।';

  @override
  String get cacheOffline =>
      'ऑफ़लाइन: एन्क्रिप्टेड स्थानीय कॉपी इस्तेमाल हो रही है।';

  @override
  String get cachePending =>
      'बदलाव इस डिवाइस पर सहेजे गए हैं और सर्वर पर अपलोड की प्रतीक्षा में हैं।';

  @override
  String get cacheUnavailable =>
      'स्थानीय कैश उपलब्ध नहीं है। ऑफ़लाइन कॉपी मिलना तय नहीं है।';

  @override
  String get cacheChanged =>
      'स्थानीय कॉपी किसी दूसरे सत्र में बदल गई है। सिंक करने से पहले डेटाबेस फिर खोलें। किसी कॉपी को ओवरराइट नहीं किया गया।';

  @override
  String get unlockFromCache => 'सर्वर से संपर्क किए बिना स्थानीय कॉपी खोलें';

  @override
  String get cacheSyncFailed => 'सिंक विफल रहा। स्थानीय कॉपी सुरक्षित है।';

  @override
  String get unlockChooseAgain => 'फ़ाइल दोबारा चुनें';

  @override
  String get groupCreate => 'नया समूह';

  @override
  String get groupEdit => 'समूह बदलें';

  @override
  String get iconImport => 'चित्र आयात करें';

  @override
  String get iconCustom => 'कस्टम आइकन';

  @override
  String get databasesClose => 'डेटाबेस बंद करें';

  @override
  String get databasesMove => 'दूसरे डेटाबेस में ले जाएँ';

  @override
  String get databasesMoveIncomplete =>
      'कॉपी सहेज ली गई, लेकिन मूल आइटम नहीं हटाया जा सका।';

  @override
  String get databasesCopy => 'दूसरे डेटाबेस में कॉपी करें';

  @override
  String get linkedDatabaseFailure =>
      'जुड़ा हुआ डेटाबेस नहीं खुल सका। सर्वर पर रखे डेटाबेस को पहले खुद खोलें और लॉगिन विवरण सहेजें।';

  @override
  String get linkedDatabaseAdd => 'जुड़ा हुआ डेटाबेस जोड़ें';

  @override
  String get linkedDatabaseAddHint =>
      'किसी दूसरे खुले डेटाबेस को इससे जोड़ें, ताकि इसके साथ वह भी अपने आप अनलॉक हो जाए।';

  @override
  String get linkedDatabasePassword =>
      'जुड़े हुए डेटाबेस का पासवर्ड (इस डेटाबेस में सहेजा जाएगा)';

  @override
  String get linkedDatabaseDeviceWarning =>
      'इस लिंक में डिवाइस के लिए विशेष नियम हैं। अनुमति देने से यह इस डिवाइस पर सक्रिय हो जाएगा।';

  @override
  String get linkedDatabaseTitle => 'जुड़ा हुआ डेटाबेस खोलें?';

  @override
  String linkedDatabaseBody(String database, String keyFile) {
    return '$database तक पहुँच की अनुमति दें? कुंजी फ़ाइल: $keyFile। इस लिंक के लिए आपकी अनुमति याद रखी जाएगी।';
  }

  @override
  String get linkedDatabaseAllow => 'अनुमति दें';

  @override
  String get databasesTitle => 'खुले डेटाबेस';

  @override
  String get databasesOpenAnother => 'दूसरा डेटाबेस खोलें';

  @override
  String get searchGoToGroup => 'समूह में जाएँ';

  @override
  String get groupName => 'समूह का नाम';

  @override
  String get groupNameRequired => 'समूह का नाम दर्ज करें।';

  @override
  String get groupDelete => 'समूह मिटाएँ';

  @override
  String get groupDeleteToBin =>
      'यह समूह और इसकी पूरी सामग्री रीसायकल बिन में भेजें?';

  @override
  String get groupDeletePermanent =>
      'यह समूह और इसकी पूरी सामग्री हमेशा के लिए मिटाएँ? इसे वापस नहीं किया जा सकता।';

  @override
  String get itemMoveTitle => 'ले जाएँ';

  @override
  String get itemNoDestination => 'कोई गंतव्य समूह उपलब्ध नहीं है।';

  @override
  String get itemRestore => 'बहाल करें';

  @override
  String get itemDuplicate => 'प्रतिलिपि बनाएँ';

  @override
  String get itemDuplicateSuffix => 'कॉपी';

  @override
  String get errorItemOperation =>
      'इस आइटम या गंतव्य समूह के लिए यह कार्रवाई करने की अनुमति नहीं है।';

  @override
  String get errorFieldReference => 'फ़ील्ड के संदर्भ का मान नहीं मिल सका।';

  @override
  String get searchOptions => 'खोज विकल्प';

  @override
  String get searchFieldTitle => 'शीर्षक';

  @override
  String get searchFieldUserName => 'उपयोगकर्ता नाम';

  @override
  String get searchFieldUrl => 'URL';

  @override
  String get searchFieldPassword => 'पासवर्ड';

  @override
  String get searchFieldNotes => 'नोट्स';

  @override
  String get searchFieldOther => 'अन्य फ़ील्ड';

  @override
  String get searchFieldTags => 'टैग';

  @override
  String get searchFieldGroup => 'समूह का नाम';

  @override
  String get searchCaseSensitive => 'बड़े और छोटे अक्षरों में फ़र्क करें';

  @override
  String get searchExcludeExpired => 'समाप्त हो चुकी प्रविष्टियाँ छोड़ें';

  @override
  String get searchRegex => 'रेगुलर एक्सप्रेशन';

  @override
  String get searchRegexError =>
      'एक्सप्रेशन अमान्य है या खोज का समय समाप्त हो गया।';

  @override
  String get searchRegexSubmit => 'एक्सप्रेशन चलाने के लिए खोज सबमिट करें।';

  @override
  String get autofillSaveTitle => 'लॉगिन विवरण सहेजें';

  @override
  String get autofillSaveDescription =>
      'इन विवरणों की जाँच करके नई प्रविष्टि बनाएँ।';

  @override
  String get autofillSaveTarget => 'वेबसाइट या ऐप';

  @override
  String get autofillSaveUser => 'उपयोगकर्ता नाम';

  @override
  String get autofillSaveDatabase => 'डेटाबेस';

  @override
  String get autofillSavePassword => 'पासवर्ड';

  @override
  String get autofillSaveConfirm => 'प्रविष्टि बनाएँ';

  @override
  String get autofillSaveRetry =>
      'फिर कोशिश करने के लिए यह स्क्रीन बंद करें और लॉगिन विवरण दोबारा सबमिट करें।';

  @override
  String get groupAddTitle => 'जोड़ें';

  @override
  String get templatesInstall => 'डिफ़ॉल्ट टेम्पलेट जोड़ें';

  @override
  String get templatesInstallHint =>
      'कार्ड, वाई-फ़ाई और पहचान पत्र के तैयार उदाहरणों वाला टेम्पलेट समूह बनाता है।';

  @override
  String get templateShowAllFields => 'सभी फ़ील्ड दिखाएँ';

  @override
  String get templatesInstallConfirm =>
      'जो डिफ़ॉल्ट टेम्पलेट नहीं हैं उन्हें डेटाबेस में जोड़ें?';

  @override
  String get templatesInstallSuccess =>
      'डिफ़ॉल्ट टेम्पलेट इस्तेमाल के लिए तैयार हैं।';

  @override
  String get templateGroup => 'टेम्पलेट';

  @override
  String get templateIdCard => 'पहचान पत्र';

  @override
  String get templateWlan => 'वायरलेस LAN';

  @override
  String get templateNote => 'सुरक्षित नोट';

  @override
  String get templateCreditCard => 'क्रेडिट कार्ड';

  @override
  String get templateMembership => 'सदस्यता';

  @override
  String get templateNumber => 'नंबर';

  @override
  String get templateName => 'नाम';

  @override
  String get templatePlace => 'जारी करने का स्थान';

  @override
  String get templateIssueDate => 'जारी करने की तारीख';

  @override
  String get templateHolder => 'कार्डधारक';

  @override
  String get entryTemplateEmpty => 'नई प्रविष्टि';

  @override
  String get entryMoreTemplates => 'अन्य टेम्पलेट...';

  @override
  String get settingsExpireTan =>
      'खोलने पर TAN प्रविष्टियों की वैधता समाप्त करें';

  @override
  String get settingsExpireTanHint =>
      'विवरण खोलने पर TAN को इस्तेमाल किया हुआ चिह्नित करें।';

  @override
  String get entryEditTotpScan => 'QR कोड स्कैन करें';

  @override
  String get entryEditTotpScanError =>
      'कैमरा उपलब्ध नहीं है। अनुमतियाँ जाँचें और फिर कोशिश करें।';

  @override
  String get entryColor => 'रंग';

  @override
  String get entryColorNone => 'कोई नहीं';

  @override
  String entryColorIndicator(String color) {
    return 'रंग: $color';
  }

  @override
  String get entryColorRed => 'लाल';

  @override
  String get entryColorOrange => 'नारंगी';

  @override
  String get entryColorYellow => 'पीला';

  @override
  String get entryColorGreen => 'हरा';

  @override
  String get entryColorTeal => 'हरा-नीला';

  @override
  String get entryColorBlue => 'नीला';

  @override
  String get entryColorPurple => 'बैंगनी';

  @override
  String get entryColorPink => 'गुलाबी';

  @override
  String get entryColorBrown => 'भूरा';

  @override
  String get entryColorGray => 'स्लेटी';

  @override
  String get settingsLockInBackground => 'बैकग्राउंड में लॉक करें';

  @override
  String get settingsLockInBackgroundHint =>
      'दूसरे ऐप में जाने पर डेटाबेस लॉक करें। इस ऐप से खोली गई सिस्टम गतिविधियाँ अपवाद हैं।';

  @override
  String get generatorSaveAsEntry => 'नई प्रविष्टि के रूप में सहेजें';

  @override
  String get generatorChooseGroup => 'गंतव्य समूह चुनें';

  @override
  String get checkAllGood => 'सब ठीक है';

  @override
  String get checkImprove => 'सुधार की गुंजाइश है';

  @override
  String get checkAttention => 'ध्यान देने की ज़रूरत है';

  @override
  String get checkEmpty => 'जाँचने के लिए कोई पासवर्ड नहीं है';

  @override
  String checkSummary(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count पासवर्ड की जाँच हुई',
      one: '$count पासवर्ड की जाँच हुई',
    );
    return '$_temp0। जाँच इसी डिवाइस पर, केवल मेमोरी में हुई।';
  }

  @override
  String get checkDuplicates => 'दोहराए गए';

  @override
  String get checkWeak => 'कमज़ोर';

  @override
  String get checkOtherProtected => 'अन्य सुरक्षित फ़ील्ड';

  @override
  String checkExclusions(String references) {
    return 'जाँच से बाहर: रीसायकल बिन की प्रविष्टियाँ, टेम्पलेट, खाली फ़ील्ड, TOTP और संदर्भ $references।';
  }

  @override
  String checkSharedCount(int count) {
    return '$count प्रविष्टियों में इस्तेमाल हुआ';
  }

  @override
  String get checkVeryWeak => 'बहुत कमज़ोर';

  @override
  String get checkWeakLevel => 'कमज़ोर';

  @override
  String get checkTooShort => 'बहुत छोटा';

  @override
  String get checkDigitsOnly => 'केवल अंक';

  @override
  String get checkLowVariety => 'कम विविधता या दोहराव';

  @override
  String get checkCommonPattern => 'आम पैटर्न या शब्द';

  @override
  String get checkLimitedComplexity => 'सीमित जटिलता';

  @override
  String get checkProtectedExplanation =>
      'सेवाएँ अक्सर PIN, CVV और अन्य कोड की लंबाई या संख्यात्मक फ़ॉर्मैट तय करती हैं। उन्हें वहीं बदलें जहाँ अधिक लंबे या अलग मान रखने की अनुमति हो।';

  @override
  String get checkReused => 'दोबारा इस्तेमाल हुआ मान';

  @override
  String get changeKeyCurrentPassword => 'मौजूदा मुख्य पासवर्ड';

  @override
  String get changeKeyCurrentRequired => 'मौजूदा पासवर्ड दर्ज करें।';

  @override
  String get changeKeyWrongCurrentPassword => 'मौजूदा पासवर्ड ग़लत है।';

  @override
  String get autofillNoFillableFields =>
      'इस प्रविष्टि में ऐप या वेबसाइट के माँगे गए फ़ील्ड के लिए कोई मान नहीं है। उपयोगकर्ता नाम या पासवर्ड जोड़कर फिर कोशिश करें।';

  @override
  String get dialogSaveUnencryptedTitle => 'बिना एन्क्रिप्शन सहेजें';

  @override
  String get dialogRestoreVersionTitle => 'संस्करण बहाल करें';

  @override
  String get dialogDeleteVersionTitle => 'संस्करण मिटाएँ';

  @override
  String get dialogDiscardBody => 'बिना सहेजे निकलने पर आपके बदलाव खो जाएँगे।';

  @override
  String get dialogGroupBody => 'समूह का नाम और आइकन चुनें।';

  @override
  String get dialogLinkedDatabaseBody =>
      'जो डेटाबेस जोड़ना है उसे चुनें और उसका पासवर्ड दर्ज करें।';

  @override
  String get dialogRemoteCredentialsBody =>
      'सर्वर से जुड़ने के लिए अपना लॉगिन विवरण दर्ज करें।';

  @override
  String get dialogProfileBody => 'इन विकल्पों को सहेजने के लिए एक नाम चुनें।';

  @override
  String get dialogFill => 'भरें';

  @override
  String get dialogAdd => 'जोड़ें';

  @override
  String get iconImportTooLarge =>
      'मूल चित्र 15 MB की सीमा से बड़ा है। छोटी फ़ाइल चुनें।';

  @override
  String get iconImportUnsupported =>
      'यह फ़ाइल रास्टर चित्र के रूप में पढ़ी नहीं जा सकती। PNG, JPEG या WebP चुनें।';

  @override
  String get iconImportReadError =>
      'फ़ाइल पढ़ी नहीं जा सकी। हो सकता है कि वह उपलब्ध न हो या प्रदाता ने पहुँच की अनुमति न दी हो। इसे फिर चुनें।';

  @override
  String get iconImportOutputError =>
      'आइकन की PNG फ़ाइल नहीं बन सकी (96 × 96, अधिकतम 1 MB)। कोई और चित्र आज़माएँ।';

  @override
  String get iconCropTitle => 'आइकन क्रॉप करें';

  @override
  String get iconCropBody =>
      'वर्गाकार आइकन के लिए चित्र को खिसकाएँ और ज़ूम करें।';

  @override
  String get iconCropConfirm => 'क्रॉप किया हिस्सा इस्तेमाल करें';

  @override
  String get iconCropZoomIn => 'ज़ूम इन करें';

  @override
  String get iconCropZoomOut => 'ज़ूम आउट करें';

  @override
  String get generatorCombined => 'संयुक्त';

  @override
  String get generatorSuffix => 'यादृच्छिक प्रत्यय';

  @override
  String get generatorAdvanced => 'उन्नत विकल्प';

  @override
  String get generatorStrengthLow => 'कम एंट्रॉपी';

  @override
  String get generatorStrengthMedium => 'मध्यम एंट्रॉपी';

  @override
  String get generatorStrengthHigh => 'अधिक एंट्रॉपी';

  @override
  String get generatorProfileSimple => '12 वर्ण: अक्षर और अंक';

  @override
  String get generatorProfileSpecial => 'चिह्न और कोष्ठक सहित 12 वर्ण';

  @override
  String get generatorProfileLong => 'सभी समूहों से 64 वर्ण';

  @override
  String get generatorProfileWords => 'EFF सूची से छोटे अक्षरों वाले 7 शब्द';

  @override
  String get generatorProfileCombined =>
      'बड़े अक्षर से शुरू होने वाले 5 शब्द + 2 वर्ण';

  @override
  String get generatorRequiredCharacters => 'अनिवार्य वर्ण';

  @override
  String get generatorRequiredCharactersHint =>
      'हर अलग वर्ण शामिल होगा, भले ही वह किसी दूसरे जैसा दिखता हो।';

  @override
  String get generatorCustomSeparator => 'कस्टम विभाजक';

  @override
  String get recycleBinEmpty => 'रीसायकल बिन खाली करें';

  @override
  String get recycleBinEmptyDescription =>
      'रीसायकल बिन की सभी प्रविष्टियाँ और उपसमूह हमेशा के लिए मिट जाएँगे। इसे वापस नहीं किया जा सकता।';

  @override
  String get recycleBinEmptyConfirm => 'खाली करें';

  @override
  String get errorSaveRecovery =>
      'मूल फ़ाइल अधूरी या क्षतिग्रस्त हो सकती है। बंद करने से पहले सत्यापित एन्क्रिप्टेड प्रति अभी निर्यात करें। Android पर निजी पुनर्प्राप्ति प्रति सहेजने का सत्यापन होने तक रखी जाती है।';
}
