// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Marathi (`mr`).
class AppLocalizationsMr extends AppLocalizations {
  AppLocalizationsMr([String locale = 'mr']) : super(locale);

  @override
  String get templatesEmpty =>
      'अजून कोणताही साचा नाही. + दाबून साचा तयार करा किंवा सेटिंग्जमधून पूर्वनिर्धारित साचे जोडा.';

  @override
  String get generateKeyFile => 'किल्ली फाइल तयार करा';

  @override
  String get errorCreateKeyFile =>
      'किल्ली फाइल सेव्ह करून तिची पडताळणी करता आली नाही.';

  @override
  String get settingsLanguage => 'भाषा';

  @override
  String get settingsLanguageSystem => 'सिस्टमची भाषा';

  @override
  String get appTitle => 'KeePassMobile';

  @override
  String get navigationHome => 'मुख्यपृष्ठ';

  @override
  String get navigationGenerate => 'तयार करा';

  @override
  String get navigationCheck => 'तपासणी';

  @override
  String get demoDatabaseSubtitle => 'नमुना डेटाबेस · पासवर्ड: demo1234';

  @override
  String get demoDatabasePassword => 'नमुन्याचा पासवर्ड: demo1234';

  @override
  String get demoDatabaseRemoveTitle => 'नमुना डेटाबेस काढा';

  @override
  String get demoDatabaseRemoveMessage =>
      'नमुना डेटाबेस काढायचा आहे का? एकदा काढल्यावर तो पुन्हा मिळवता येणार नाही.';

  @override
  String get demoDatabaseRemoveWithRecents =>
      '“अलीकडील फाइल लक्षात ठेवा” बंद केल्यास नमुना डेटाबेसही काढला जाईल आणि तो पुन्हा मिळवता येणार नाही. पुढे जायचे आहे का?';

  @override
  String get demoDatabaseRemoveConfirm => 'पुष्टी करा';

  @override
  String get fileSelectTitle => 'डेटाबेस उघडा';

  @override
  String get fileSelectOpenMenu => 'डेटाबेस क्रिया';

  @override
  String get fileSelectOpenFile => 'फाइल उघडा';

  @override
  String get fileSelectNewDatabase => 'नवा डेटाबेस';

  @override
  String get fileSelectRecentFiles => 'अलीकडील फाइल';

  @override
  String get fileSelectNoRecent =>
      'अलीकडील फाइल नाहीत. सुरुवात करण्यासाठी KeePass डेटाबेस (.kdbx) उघडा.';

  @override
  String get fileSelectRemove => 'अलीकडील फाइलमधून काढा';

  @override
  String get remoteOpenTitle => 'सर्व्हरवरून उघडा';

  @override
  String get remoteServerType => 'सर्व्हरचा प्रकार';

  @override
  String get remoteServerWebDav => 'WebDAV';

  @override
  String get remoteServerNextcloud => 'Nextcloud';

  @override
  String get remoteServerOwnCloud => 'ownCloud';

  @override
  String get remoteAddress => 'पत्ता';

  @override
  String get remoteAddressHintWebDav => 'https://server/folder/';

  @override
  String get remoteAddressHintCloud => 'https://server';

  @override
  String get remoteUserName => 'वापरकर्तानाव';

  @override
  String get remotePassword => 'पासवर्ड';

  @override
  String get remoteRemember => 'लॉगिन तपशील लक्षात ठेवा';

  @override
  String get remoteRememberHint =>
      'तपशील डिव्हाइसच्या सुरक्षित संचयात ठेवले जातील. अन्यथा फाइल उघडताना ते दर वेळी विचारले जातील.';

  @override
  String get remoteConnect => 'जोडा';

  @override
  String get remoteUp => 'वरचे फोल्डर';

  @override
  String get remoteEmptyFolder => 'रिकामे फोल्डर';

  @override
  String get remoteCancel => 'रद्द करा';

  @override
  String get remoteSignIn => 'साइन इन करा';

  @override
  String remoteCredentialsTitle(String server) {
    return '$server वर साइन इन करा';
  }

  @override
  String get remoteCredentialsFailed =>
      'सर्व्हरने वापरकर्तानाव किंवा पासवर्ड नाकारला.';

  @override
  String get remoteCertificateTitle => 'अनोळखी प्रमाणपत्र';

  @override
  String remoteCertificateBody(String server) {
    return 'सिस्टमला $server चे प्रमाणपत्र ओळखता आले नाही. हा SHA-256 फिंगरप्रिंट तुमच्या सर्व्हरचाच असल्याची खात्री असेल तरच प्रमाणपत्र स्वीकारा:';
  }

  @override
  String get remoteCertificateAccept => 'स्वीकारा';

  @override
  String get errorRemoteAuth => 'सर्व्हरने वापरकर्तानाव किंवा पासवर्ड नाकारला.';

  @override
  String get errorRemoteUnreachable =>
      'सर्व्हरशी संपर्क झाला नाही. कनेक्शन आणि पत्ता तपासा.';

  @override
  String get errorRemoteNotFound => 'सर्व्हरवर फाइल किंवा फोल्डर सापडले नाही.';

  @override
  String errorRemoteServer(int status) {
    return 'सर्व्हरने त्रुटी कळवली ($status).';
  }

  @override
  String get errorRemoteInsecure =>
      'https:// ने सुरू होणारा पत्ता वापरा. कनेक्शन कूटबद्ध असणे आवश्यक आहे.';

  @override
  String get errorRemoteCanceled => 'सर्व्हरशी जोडणे रद्द केले.';

  @override
  String get errorRemoteAddress => 'पत्ता अवैध आहे.';

  @override
  String get unlockPassword => 'मुख्य पासवर्ड';

  @override
  String get unlockShowPassword => 'पासवर्ड दाखवा';

  @override
  String get unlockHidePassword => 'पासवर्ड लपवा';

  @override
  String get unlockKeyFile => 'किल्ली फाइल';

  @override
  String get unlockNoKeyFile => 'किल्ली फाइल नाही';

  @override
  String get unlockChooseKeyFile => 'किल्ली फाइल निवडा';

  @override
  String get unlockRemoveKeyFile => 'किल्ली फाइल काढा';

  @override
  String get unlockButton => 'अनलॉक करा';

  @override
  String get unlockInProgress => 'अनलॉक करत आहे…';

  @override
  String get errorInvalidCredentials => 'पासवर्ड किंवा किल्ली फाइल चुकीची आहे.';

  @override
  String get errorFileCorrupted =>
      'फाइल खराब झाली आहे किंवा ती KeePass डेटाबेस नाही.';

  @override
  String get errorUnsupported =>
      'डेटाबेसचे स्वरूप किंवा अल्गोरिदम समर्थित नाही.';

  @override
  String get errorFileTooLarge => 'फाइल 128 MiB च्या मर्यादेपेक्षा मोठी आहे.';

  @override
  String get errorDatabasePayloadTooLarge =>
      'संक्षेपण काढल्यानंतर डेटाबेसचा आकार मर्यादेपेक्षा मोठा आहे.';

  @override
  String get errorDatabaseKdfTooCostly =>
      'किल्ली तयार करण्याच्या सेटिंग्जना समर्थित मर्यादेपेक्षा अधिक मेमरी किंवा गणनक्षमता लागते.';

  @override
  String get errorKeyFileUnavailable =>
      'किल्ली फाइल वाचता आली नाही. ती पुन्हा निवडा.';

  @override
  String get errorFileUnavailable =>
      'डेटाबेस वाचता आला नाही. फाइल पुन्हा उघडा.';

  @override
  String get errorGeneric => 'डेटाबेस उघडता आला नाही.';

  @override
  String get groupLock => 'डेटाबेस लॉक करा';

  @override
  String get groupEmpty => 'हा गट रिकामा आहे.';

  @override
  String get entryUntitled => '(शीर्षक नाही)';

  @override
  String get cancel => 'रद्द करा';

  @override
  String get saving => 'सेव्ह करत आहे…';

  @override
  String get searchTitle => 'शोधा';

  @override
  String get searchHint => 'नोंदी शोधा';

  @override
  String get searchClear => 'शोध साफ करा';

  @override
  String get searchNoResults => 'कोणतीही नोंद सापडली नाही.';

  @override
  String get favoritesTitle => 'आवडत्या नोंदी';

  @override
  String get recentPasswordsTitle => 'अलीकडील पासवर्ड';

  @override
  String get settingsRecentPasswordsHint =>
      'नोंदीतील एखादे फील्ड किंवा OTP कोड कॉपी केल्यावर ती नोंद मुख्यपृष्ठावर दाखवा.';

  @override
  String get settingsRecentPasswordLimit => 'अलीकडील पासवर्डची संख्या';

  @override
  String get favoritesEmpty => 'आवडत्या नोंदी नाहीत.';

  @override
  String get entryFavoriteAdd => 'आवडत्यांमध्ये जोडा';

  @override
  String get entryFavoriteRemove => 'आवडत्यांमधून काढा';

  @override
  String get groupAddEntry => 'नोंद किंवा गट जोडा';

  @override
  String get entryTitle => 'शीर्षक';

  @override
  String get entryUserName => 'वापरकर्तानाव';

  @override
  String get entryPassword => 'पासवर्ड';

  @override
  String get entryUrl => 'URL';

  @override
  String get entryOverrideUrl => 'पर्यायी URL';

  @override
  String get entryNotes => 'टिपा';

  @override
  String entryCopy(String field) {
    return '$field कॉपी करा';
  }

  @override
  String get entryShow => 'दाखवा';

  @override
  String get entryHide => 'लपवा';

  @override
  String get entryHiddenValue => 'लपवलेले मूल्य';

  @override
  String entryCopied(int seconds) {
    String _temp0 = intl.Intl.pluralLogic(
      seconds,
      locale: localeName,
      other: 'कॉपी केले. क्लिपबोर्ड $seconds सेकंदांत साफ होईल.',
      one: 'कॉपी केले. क्लिपबोर्ड $seconds सेकंदात साफ होईल.',
    );
    return '$_temp0';
  }

  @override
  String get entryEdit => 'संपादित करा';

  @override
  String get entryDelete => 'हटवा';

  @override
  String itemsSelected(int count) {
    return '$count निवडले';
  }

  @override
  String get itemsSelectAll => 'सर्व निवडा';

  @override
  String get itemsSelectAllShort => 'सर्व निवडा';

  @override
  String get itemsDeleteRecycle =>
      'निवडलेले घटक आणि त्यांतील मजकूर कचरापेटीत हलवायचा आहे का?';

  @override
  String get itemsDeletePermanent =>
      'निवडलेले घटक आणि त्यांतील मजकूर कायमचा हटवायचा आहे का? ही कृती पूर्ववत करता येणार नाही.';

  @override
  String get entryDeleteConfirmRecycle =>
      'ही नोंद हटवायची आहे का? ती कचरापेटीत हलवली जाईल.';

  @override
  String get entryDeleteConfirmPermanent =>
      'ही नोंद कायमची हटवायची आहे का? ही कृती पूर्ववत करता येणार नाही.';

  @override
  String get entryEditTitleNew => 'नवी नोंद';

  @override
  String get entryEditTitle => 'नोंद संपादित करा';

  @override
  String get entryEditSave => 'सेव्ह करा';

  @override
  String get entryEditAddField => 'फील्ड जोडा';

  @override
  String get entryEditFieldName => 'फील्डचे नाव';

  @override
  String get entryEditFieldValue => 'मूल्य';

  @override
  String get entryEditFieldProtected => 'संरक्षित';

  @override
  String get entryEditRemoveField => 'फील्ड काढा';

  @override
  String get entryEditFieldNameRequired => 'नाव टाका';

  @override
  String get entryEditFieldNameDuplicate => 'हे नाव आधीच वापरात आहे';

  @override
  String get entryEditFieldNameReserved =>
      'हे नाव प्रमाणित फील्डसाठी राखीव आहे';

  @override
  String get entryEditDiscardTitle => 'बदल रद्द करायचे आहेत का?';

  @override
  String get entryEditDiscard => 'बदल रद्द करा';

  @override
  String get entryEditKeepEditing => 'संपादन सुरू ठेवा';

  @override
  String get errorSaveUnavailable =>
      'फाइल आता उपलब्ध नसल्याने सेव्ह करता आले नाही. तुमचे बदल सेव्ह झाले नाहीत.';

  @override
  String get errorSaveFailed =>
      'सेव्ह करता आले नाही. तुमचे बदल सेव्ह झाले नाहीत.';

  @override
  String get errorSaveBusy => 'सेव्ह करण्याचे काम आधीच सुरू आहे.';

  @override
  String get errorSaveLocked => 'डेटाबेस लॉक झाला आहे.';

  @override
  String get entryEditGenerate => 'पासवर्ड तयार करा';

  @override
  String get entryTotp => 'TOTP';

  @override
  String entryTotpRemaining(int seconds) {
    return '$seconds से.';
  }

  @override
  String get entryTotpInvalid => 'TOTP सेटिंग्ज अवैध आहेत.';

  @override
  String get generatorTitle => 'पासवर्ड जनरेटर';

  @override
  String get generatorUse => 'वापरा';

  @override
  String get generatorRegenerate => 'पुन्हा तयार करा';

  @override
  String generatorEntropy(int bits) {
    return '$bits बिट एंट्रॉपी';
  }

  @override
  String get generatorInvalid =>
      'किमान एक वर्णप्रकार निवडा किंवा शब्दांची संख्या ठरवा.';

  @override
  String get generatorNoValue => 'नवा पासवर्ड तयार करा';

  @override
  String get generatorProfile => 'प्रोफाइल';

  @override
  String get generatorProfileCustom => 'सानुकूल';

  @override
  String get generatorCharacters => 'वर्ण';

  @override
  String get generatorLength => 'लांबी';

  @override
  String get generatorUpperCase => 'मोठी अक्षरे (A-Z)';

  @override
  String get generatorLowerCase => 'लहान अक्षरे (a-z)';

  @override
  String get generatorDigits => 'अंक (0-9)';

  @override
  String get generatorMinus => 'वजा चिन्ह (-)';

  @override
  String get generatorUnderline => 'अंडरस्कोअर (_)';

  @override
  String get generatorSpace => 'मोकळी जागा';

  @override
  String get generatorSpecials => 'विशेष चिन्हे';

  @override
  String get generatorSpecialsExtended => 'अतिरिक्त विशेष चिन्हे';

  @override
  String generatorBrackets(String chars) {
    return 'कंस ($chars)';
  }

  @override
  String generatorExcludeLookAlike(String chars) {
    return 'सारखे दिसणारे वर्ण वगळा ($chars)';
  }

  @override
  String get generatorAtLeastOne => 'प्रत्येक गटातील किमान एक वर्ण';

  @override
  String get generatorPassphrase => 'पासफ्रेज';

  @override
  String get generatorWordCount => 'शब्दांची संख्या';

  @override
  String get generatorSeparator => 'विभाजक';

  @override
  String get generatorCaseLower => 'लहान अक्षरे';

  @override
  String get generatorCaseUpper => 'मोठी अक्षरे';

  @override
  String get generatorCasePascal => 'पहिले अक्षर मोठे';

  @override
  String get settingsTitle => 'सेटिंग्ज';

  @override
  String get settingsDatabase => 'डेटाबेस';

  @override
  String get settingsSecurity => 'सुरक्षा';

  @override
  String get settingsDisplay => 'दिसणे';

  @override
  String get settingsFiles => 'फाइल';

  @override
  String get settingsSourceCode => 'स्रोत कोड';

  @override
  String get settingsSourceCodeHost => 'GitHub';

  @override
  String get settingsPrivacyPolicy => 'गोपनीयता धोरण';

  @override
  String get settingsAbout => 'ॲपविषयी';

  @override
  String get settingsAppVersion => 'ॲपची आवृत्ती';

  @override
  String get settingsClipboardTimeout => 'क्लिपबोर्ड साफ करण्यापूर्वीचा वेळ';

  @override
  String get settingsLockTimeout => 'निष्क्रिय राहिल्यावर लॉक करा';

  @override
  String get settingsLockNever => 'कधीही नाही';

  @override
  String settingsSeconds(int seconds) {
    String _temp0 = intl.Intl.pluralLogic(
      seconds,
      locale: localeName,
      other: '$seconds सेकंद',
      one: '$seconds सेकंद',
    );
    return '$_temp0';
  }

  @override
  String settingsMinutes(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes मिनिटे',
      one: '$minutes मिनिट',
    );
    return '$_temp0';
  }

  @override
  String get settingsLockOnScreenOff => 'स्क्रीन बंद झाल्यावर लॉक करा';

  @override
  String get settingsLockOnScreenOffHint =>
      'iOS वर डिव्हाइस लॉक झाल्यावर डेटाबेस लॉक होतो. यासाठी डिव्हाइसवर पासकोड सेट केलेला असावा.';

  @override
  String get settingsSecureScreen => 'स्क्रीनचे संरक्षण';

  @override
  String get screenProtectionWarning =>
      'स्क्रीनचे संरक्षण लागू करता आले नाही. पुढे गेल्यास स्क्रीनशॉट किंवा स्क्रीन रेकॉर्डिंगमध्ये तुमच्या डेटाबेसमधील माहिती दिसू शकते.';

  @override
  String get screenProtectionContinue => 'धोका स्वीकारून पुढे जा';

  @override
  String get settingsSecureScreenHint =>
      'स्क्रीनशॉट व स्क्रीन रेकॉर्डिंग थांबवते आणि अलीकडील ॲपच्या यादीत पूर्वावलोकन लपवते.';

  @override
  String get settingsOpenNotification => 'उघड्या डेटाबेसची सूचना';

  @override
  String get settingsOpenNotificationHint =>
      'डेटाबेस उघडा असताना तो लॉक करण्याच्या पर्यायासह सूचना दाखवते.';

  @override
  String get settingsAutofill => 'ऑटोफिल';

  @override
  String get settingsAutofillOn => 'ऑटोफिलसाठी KeePassMobile निवडले आहे';

  @override
  String get settingsAutofillOff =>
      'सिस्टम सेटिंग्जमध्ये KeePassMobile निवडण्यासाठी टॅप करा';

  @override
  String get autofillChooseDatabase => 'डेटाबेस निवडा';

  @override
  String get autofillNoRecentFiles =>
      'अलीकडील डेटाबेस नाहीत. प्रथम KeePassMobile मध्ये डेटाबेस उघडा.';

  @override
  String get autofillClose => 'बंद करा';

  @override
  String get autofillPickTitle => 'नोंद निवडा';

  @override
  String autofillFor(String target) {
    return '$target साठी';
  }

  @override
  String get autofillMatches => 'या ॲपसाठी किंवा साइटसाठी नोंदी';

  @override
  String autofillSiteInApp(String domain, String app) {
    return '$app मध्ये $domain';
  }

  @override
  String get autofillApproximateTitle => 'तपशील कुठे भरायचे त्याची खात्री करा';

  @override
  String autofillApproximateBody(String entry, String target) {
    return 'केवळ संबंधित डोमेन किंवा शोधातील मजकुरावरून “$entry” ही नोंद सापडली. तिचे लॉगिन तपशील $target मध्ये भरायचे आहेत का?';
  }

  @override
  String autofillAppIdentityWarning(String entry, String app) {
    return '“$entry” ही नोंद $app शी जोडलेली आहे. लॉगिन तपशील भरण्यापूर्वी हे इन्स्टॉल केलेले ॲप तुम्ही ओळखता याची खात्री करा.';
  }

  @override
  String get autofillFillAndRememberApp => 'लक्षात ठेवा';

  @override
  String get autofillSaveAndRememberApp => 'नोंद तयार करा आणि ॲप लक्षात ठेवा';

  @override
  String get autofillRememberAppSignature =>
      '“लक्षात ठेवा” निवडल्यास तपशील आत्ता भरले जातील. पुढील वेळी वापरण्यासाठी ॲपचे स्वाक्षरी प्रमाणपत्र या डिव्हाइसवर सेव्ह केले जाईल.';

  @override
  String get autofillNoMatches =>
      'नोंदी सापडल्या नाहीत. खाली डेटाबेसमध्ये शोधा.';

  @override
  String get autofillSearchAll => 'डेटाबेसमध्ये शोधा';

  @override
  String get autofillSearchHint => 'शोधा';

  @override
  String autofillDomainWarning(String app, String domain) {
    return '$app हे ॲप $domain ही साइट दाखवत असल्याचे सांगते. साइटचे लॉगिन तपशील मिळवण्यासाठी दुसरे ॲपही असा दावा करू शकते. ॲपवर विश्वास असेल तरच या साइटच्या नोंदी वापरा.';
  }

  @override
  String get autofillUseDomainOnce => 'या वेळी ही साइट वापरा';

  @override
  String get autofillUseDomainAlways => 'या ॲपमध्ये नेहमी ही साइट वापरा';

  @override
  String get autofillRememberTitle => 'ही नोंद लक्षात ठेवायची आहे का?';

  @override
  String autofillRememberBody(String target, String entry, String field) {
    return '“$entry” मधील तपशील भरून ही नोंद $target शी जोडली जाईल. नोंदीत $field हे फील्ड जोडले जाईल आणि डेटाबेस सेव्ह केला जाईल.';
  }

  @override
  String get autofillFillOnly => 'फक्त या वेळी';

  @override
  String get autofillFillAndRemember => 'लक्षात ठेवा';

  @override
  String get openNotificationChannel => 'उघडा डेटाबेस';

  @override
  String get openNotificationText => 'डेटाबेस उघडा आहे';

  @override
  String get openNotificationLock => 'लॉक करा';

  @override
  String get settingsMaskPassword => 'पासवर्ड लपवा';

  @override
  String get settingsMaskTotp => 'TOTP कोड लपवा';

  @override
  String get settingsShowGroupNameInSearch => 'शोध निकालांत गटाचे नाव दाखवा';

  @override
  String get settingsShowGroupInEntry => 'नोंदीच्या तपशिलांत गट दाखवा';

  @override
  String get settingsListTextSize => 'यादीतील मजकुराचा आकार';

  @override
  String get settingsSizeSmall => 'लहान';

  @override
  String get settingsSizeMedium => 'मध्यम';

  @override
  String get settingsSizeLarge => 'मोठा';

  @override
  String get entryGroup => 'गट';

  @override
  String get entryCreated => 'तयार केल्याची वेळ';

  @override
  String get entryModified => 'शेवटचा बदल';

  @override
  String get settingsShowUserName => 'याद्यांमध्ये वापरकर्तानाव दाखवा';

  @override
  String get settingsTheme => 'थीम';

  @override
  String get settingsThemeSystem => 'सिस्टमची थीम';

  @override
  String get settingsThemeLight => 'फिकट';

  @override
  String get settingsThemeDark => 'गडद';

  @override
  String get settingsRememberRecentFiles => 'अलीकडील फाइल लक्षात ठेवा';

  @override
  String get settingsRememberKeyFile => 'किल्ली फाइल लक्षात ठेवा';

  @override
  String get createDatabaseTitle => 'नवा डेटाबेस';

  @override
  String get createDatabaseConfirm => 'पासवर्डची पुष्टी करा';

  @override
  String get createDatabaseButton => 'डेटाबेस तयार करा';

  @override
  String get createDatabaseInProgress => 'तयार करत आहे…';

  @override
  String get createDatabaseKeyRequired =>
      'पासवर्ड टाका किंवा किल्ली फाइल निवडा.';

  @override
  String get createDatabaseMismatch => 'पासवर्ड जुळत नाहीत.';

  @override
  String get createDatabaseInfo =>
      'या डेटाबेससाठी KDBX 4, AES-256 आणि Argon2id (64 MiB) वापरले जातात. आता डेटाबेस कुठे सेव्ह करायचा ते निवडा.';

  @override
  String get errorCreateFailed =>
      'डेटाबेस तयार करता आला नाही. कोणतीही फाइल उघडलेली नाही.';

  @override
  String get groupMore => 'आणखी कृती';

  @override
  String get groupSort => 'क्रम लावा';

  @override
  String get groupSortAscending => 'नावानुसार: A–Z';

  @override
  String get groupSortDescending => 'नावानुसार: Z–A';

  @override
  String get groupSortDatabase => 'डेटाबेसमधील क्रम';

  @override
  String get groupSortModification =>
      'शेवटच्या बदलानुसार: सर्वांत अलीकडील प्रथम';

  @override
  String get groupSortCreation => 'निर्मितीनुसार: सर्वांत जुने प्रथम';

  @override
  String get dbSettingsTitle => 'डेटाबेस सेटिंग्ज';

  @override
  String get dbSettingsTemplatesGroup => 'नोंदींच्या साच्यांचा गट';

  @override
  String get dbSettingsTemplatesNone => 'कोणताही नाही';

  @override
  String get dbSettingsName => 'डेटाबेसचे नाव';

  @override
  String get dbSettingsRootGroupName => 'मूळ गटाचे नाव';

  @override
  String get dbSettingsDefaultUserName => 'पूर्वनिर्धारित वापरकर्तानाव';

  @override
  String get dbSettingsRecycleBin => 'कचरापेटी';

  @override
  String get dbSettingsHistoryMaxItems =>
      'नोंदीच्या इतिहासातील आवृत्त्यांची संख्या';

  @override
  String get dbSettingsHistoryMaxSize => 'नोंदीच्या इतिहासाचा कमाल आकार (MiB)';

  @override
  String get dbSettingsEmptyUnlimited => 'रिकामे ठेवल्यास मर्यादा नाही';

  @override
  String dbSettingsEncryption(int version) {
    return 'कूटबद्धीकरण (KDBX $version)';
  }

  @override
  String get dbSettingsCipher => 'कूटलेखन पद्धत';

  @override
  String get dbSettingsKdf => 'किल्ली व्युत्पत्ती';

  @override
  String get dbSettingsRounds => 'रूपांतरण फेऱ्या';

  @override
  String get dbSettingsMemory => 'मेमरी (MiB)';

  @override
  String get dbSettingsIterations => 'पुनरावृत्ती';

  @override
  String get dbSettingsParallelism => 'समांतरता (थ्रेड)';

  @override
  String get dbSettingsMeasure => 'उघडण्यासाठी लागणारा वेळ मोजा';

  @override
  String dbSettingsMeasured(String seconds) {
    return 'या डिव्हाइसवर उघडण्यासाठी सुमारे $seconds सेकंद लागतात.';
  }

  @override
  String dbSettingsRange(int min, int max) {
    return '$min ते $max या दरम्यानचे मूल्य टाका.';
  }

  @override
  String get dbSettingsSaved => 'डेटाबेस सेटिंग्ज सेव्ह केल्या.';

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
  String get changeKeyTitle => 'मुख्य किल्ली बदला';

  @override
  String get changeKeyNewPassword => 'नवा मुख्य पासवर्ड';

  @override
  String get changeKeyButton => 'किल्ली बदला';

  @override
  String get changeKeyInProgress => 'किल्ली बदलत आहे…';

  @override
  String get changeKeyInfo =>
      'बदल केल्यानंतर डेटाबेस फक्त नव्या किल्लीनेच उघडेल.';

  @override
  String get changeKeyDone => 'मुख्य किल्ली बदलली.';

  @override
  String get exportTitle => 'प्रत निर्यात करा';

  @override
  String exportDone(String name) {
    return 'कूटबद्ध प्रत निर्यात केली: $name';
  }

  @override
  String get entryEditTotpSetup => 'TOTP सेट करा';

  @override
  String get entryEditTotpUri => 'otpauth:// URI';

  @override
  String get entryEditTotpHint =>
      'सेवेने दिलेला otpauth:// पत्ता पेस्ट करा (तो अनेकदा QR कोडच्या शेजारी असतो). यामुळे नोंदीची सध्याची TOTP सेटिंग्ज बदलली जातील.';

  @override
  String get entryEditTotpInvalid => 'otpauth:// URI अवैध आहे.';

  @override
  String get entryEditTotpApply => 'लागू करा';

  @override
  String get generatorSaveProfile => 'प्रोफाइल म्हणून सेव्ह करा';

  @override
  String get generatorRemoveProfile => 'प्रोफाइल काढा';

  @override
  String get generatorProfileName => 'प्रोफाइलचे नाव';

  @override
  String get generatorProfileReserved =>
      'हे नाव अंगभूत प्रोफाइलसाठी वापरले आहे.';

  @override
  String get fileSelectNotPersistent =>
      'ॲप उघडे असेपर्यंतच ही फाइल उपलब्ध राहील. नंतर ती पुन्हा निवडावी लागेल.';

  @override
  String get deviceBlockedTitle => 'डिव्हाइस सुरक्षित नाही';

  @override
  String get deviceBlockedBody =>
      'रूट किंवा जेलब्रेक केलेल्या किंवा असुरक्षितपणे कॉन्फिगर केलेल्या डिव्हाइसवर KeePassMobile वापरता येत नाही. तुमचे डेटाबेस सुरक्षित ठेवण्यासाठी ॲप लॉक राहील.';

  @override
  String get entryIcon => 'चिन्ह';

  @override
  String get entryEditChooseIcon => 'चिन्ह निवडा';

  @override
  String entryEditIconNumber(int number) {
    return 'चिन्ह $number';
  }

  @override
  String get entryExpires => 'मुदत संपते';

  @override
  String entryExpiresOn(String date) {
    return 'मुदत संपण्याची तारीख: $date';
  }

  @override
  String entryExpiredOn(String date) {
    return 'मुदत संपली: $date';
  }

  @override
  String get entryEditExpiryDate => 'मुदत संपण्याची तारीख';

  @override
  String get entryTags => 'टॅग';

  @override
  String get entryEditTagsHint => 'स्वल्पविराम किंवा अर्धविरामाने वेगळे करा';

  @override
  String get entryHistory => 'इतिहास';

  @override
  String entryHistoryVersion(String date) {
    return '$date ची आवृत्ती';
  }

  @override
  String entryHistoryReadOnly(String version) {
    return '$version, फक्त वाचनासाठी.';
  }

  @override
  String get entryHistoryRestore => 'पुनर्स्थापित करा';

  @override
  String get entryHistoryDelete => 'आवृत्ती हटवा';

  @override
  String get entryHistoryRestoreConfirm =>
      'ही आवृत्ती पुनर्स्थापित करायची आहे का? सध्याची आवृत्ती इतिहासात राहील.';

  @override
  String get entryHistoryDeleteConfirm =>
      'इतिहासातून ही आवृत्ती हटवायची आहे का? ही कृती पूर्ववत करता येणार नाही.';

  @override
  String get entryHistoryUndated => 'तारीख नसलेली आवृत्ती';

  @override
  String get close => 'बंद करा';

  @override
  String get entryAttachments => 'संलग्न फाइल';

  @override
  String get entryEditAttachmentAdd => 'फाइल जोडा';

  @override
  String get entryEditAttachmentRemove => 'संलग्न फाइल काढा';

  @override
  String get entryEditAttachmentUnreadable => 'निवडलेली फाइल वाचता आली नाही.';

  @override
  String entryEditAttachmentTooLarge(String size) {
    return 'फाइलचा आकार $size या कमाल मर्यादेपेक्षा मोठा आहे.';
  }

  @override
  String get entryEditAttachmentExistsTitle => 'संलग्न फाइल आधीच आहे';

  @override
  String entryEditAttachmentExists(String name) {
    return 'या नोंदीत “$name” नावाची फाइल आधीच आहे. ती बदलायची की दोन्ही ठेवायच्या?';
  }

  @override
  String get entryEditAttachmentReplace => 'बदला';

  @override
  String get entryEditAttachmentRename => 'दोन्ही ठेवा';

  @override
  String get entryAttachmentNoPreview =>
      'या फाइल प्रकारासाठी पूर्वावलोकन उपलब्ध नाही.';

  @override
  String entryAttachmentSave(String name) {
    return '$name सेव्ह करा';
  }

  @override
  String entryAttachmentSaveWarning(String name) {
    return '“$name” ही फाइल डेटाबेसच्या कूटबद्धीकरणाशिवाय सेव्ह केली जाईल. फाइल उपलब्ध असलेली कोणतीही व्यक्ती ती वाचू शकेल. पुढे जायचे आहे का?';
  }

  @override
  String get entryAttachmentSaveConfirm => 'सेव्ह करा';

  @override
  String entryAttachmentSaved(String name) {
    return 'संलग्न फाइल सेव्ह केली: $name';
  }

  @override
  String get entryAttachmentSaveFailed => 'संलग्न फाइल सेव्ह करता आली नाही.';

  @override
  String get entryUrlOpen => 'ब्राउझरमध्ये उघडा';

  @override
  String get entryUrlNotSupported => 'फक्त http आणि https पत्ते उघडता येतात.';

  @override
  String get entryUrlNoApp => 'हा पत्ता उघडण्यासाठी ॲप उपलब्ध नाही.';

  @override
  String get unlockBiometric => 'बायोमेट्रिक ओळखीने अनलॉक करा';

  @override
  String get biometricPromptTitle => 'डेटाबेस अनलॉक करा';

  @override
  String get biometricPromptCancel => 'पासवर्ड वापरा';

  @override
  String get biometricEnableTitle => 'बायोमेट्रिक अनलॉक सुरू करा';

  @override
  String get biometricUpdateTitle => 'बायोमेट्रिक अनलॉक अद्ययावत करा';

  @override
  String get errorBiometricUnavailable =>
      'बायोमेट्रिक सुविधा उपलब्ध नाही. डिव्हाइसवर बोटाचा ठसा किंवा चेहरा नोंदवा आणि स्क्रीन लॉक सेट करा.';

  @override
  String get errorBiometricFailed =>
      'बायोमेट्रिक अनलॉक अयशस्वी झाले. पासवर्ड वापरा.';

  @override
  String get errorBiometricInvalidated =>
      'डिव्हाइसवरील बायोमेट्रिक नोंद बदलल्याने बायोमेट्रिक अनलॉक बंद केले आहे. पासवर्डने डेटाबेस उघडा आणि डेटाबेस सेटिंग्जमध्ये ते पुन्हा सुरू करा.';

  @override
  String get errorBiometricStale =>
      'डेटाबेस दुसरीकडे बदलला आहे किंवा त्याची किल्ली बदलली आहे. पासवर्डने अनलॉक केल्यावर बायोमेट्रिक अनलॉक अद्ययावत होईल.';

  @override
  String get dbSettingsBiometric => 'बायोमेट्रिक अनलॉक';

  @override
  String get dbSettingsBiometricInfo =>
      'बोटाचा ठसा किंवा चेहरा वापरून हा डेटाबेस उघडा. फक्त व्युत्पन्न केलेली किल्ली डिव्हाइसवर बायोमेट्रिक संरक्षणात ठेवली जाते.';

  @override
  String get dbSettingsKdfLocked =>
      'बायोमेट्रिक अनलॉक सुरू असताना किल्ली व्युत्पत्तीची सेटिंग्ज बदलता येत नाहीत. ती बदलण्यासाठी बायोमेट्रिक अनलॉक बंद करा, डेटाबेस लॉक करा आणि पासवर्डने पुन्हा उघडा.';

  @override
  String get errorSaveKdfLocked =>
      'या सत्रात किल्ली व्युत्पत्ती बदलता येत नाही. डेटाबेस पासवर्डने उघडा.';

  @override
  String get changeKeyDoneBiometricOff =>
      'मुख्य किल्ली बदलली. बायोमेट्रिक अनलॉक बंद केले आहे. ते डेटाबेस सेटिंग्जमध्ये पुन्हा सुरू करा.';

  @override
  String get biometricOfferTitle => 'बायोमेट्रिक अनलॉक';

  @override
  String get biometricOfferBody =>
      'बोटाचा ठसा किंवा चेहरा वापरून हा डेटाबेस उघडायचा आहे का? व्युत्पन्न केलेली किल्ली याच डिव्हाइसवर बायोमेट्रिक संरक्षणात राहील. या डेटाबेससाठी पुन्हा विचारू नये म्हणून “कधीही नाही” निवडा. सेटिंग्ज → डेटाबेस सेटिंग्जमध्ये ही सुविधा सुरू करता येते.';

  @override
  String get biometricOfferEnable => 'सुरू करा';

  @override
  String get biometricOfferNever => 'कधीही नाही';

  @override
  String get biometricOfferEnabled => 'बायोमेट्रिक अनलॉक सुरू केले.';

  @override
  String get externalChangeTitle => 'फाइल दुसरीकडे बदलली आहे';

  @override
  String externalChangeBody(String name) {
    return '“$name” उघडल्यानंतर दुसऱ्या ॲपने किंवा डिव्हाइसने ती बदलली. समक्रमण केल्यास दोन्ही आवृत्त्यांतील बदल एकत्र येतील. अधिलिखित केल्यास सध्याची आवृत्ती तिची जागा घेईल आणि इतरत्र केलेले बदल गमावले जातील.';
  }

  @override
  String get externalChangeSynchronize => 'समक्रमित करा';

  @override
  String get externalChangeOverwrite => 'अधिलिखित करा';

  @override
  String get externalChangeCancel => 'रद्द करा';

  @override
  String get errorSaveExternalCanceled =>
      'फाइल दुसरीकडे बदलल्याने सेव्ह करणे रद्द केले. तुमचे बदल सेव्ह झाले नाहीत.';

  @override
  String get errorSyncKeyMismatch =>
      'दुसरीकडे बदललेल्या फाइलची मुख्य किल्ली वेगळी असल्याने समक्रमण करता आले नाही. काहीही लिहिलेले नाही.';

  @override
  String get errorSyncNeedsPassword =>
      'पासवर्डशिवाय समक्रमण करता येत नाही. डेटाबेस लॉक करा आणि मुख्य पासवर्डने पुन्हा उघडा. काहीही लिहिलेले नाही.';

  @override
  String get errorSyncDifferentDatabase =>
      'फाइलच्या जागी वेगळा डेटाबेस असल्याने समक्रमण करता आले नाही. काहीही लिहिलेले नाही.';

  @override
  String get syncNow => 'आत्ता समक्रमित करा';

  @override
  String get syncInProgress => 'समक्रमण सुरू आहे…';

  @override
  String get syncUnchanged => 'फाइल बदललेली नाही. समक्रमणाची गरज नाही.';

  @override
  String get syncDone => 'इतरत्र केलेले बदल डेटाबेसमध्ये समक्रमित केले.';

  @override
  String get remoteServerSftp => 'SFTP';

  @override
  String get remoteAddressHintSftp => 'sftp://server:22/folder/';

  @override
  String get sshUseKey => 'खाजगी SSH किल्ली वापरा';

  @override
  String get sshPrivateKey => 'खाजगी OpenSSH किल्ली';

  @override
  String get sshChooseKey => 'खाजगी किल्लीची फाइल निवडा';

  @override
  String get sshPassphrase => 'खाजगी किल्लीचा पासफ्रेज';

  @override
  String get sshHostTitle => 'SSH सर्व्हरची पडताळणी करा';

  @override
  String sshHostBody(String server) {
    return '$server शी हे पहिले कनेक्शन आहे. स्वीकारण्यापूर्वी हा फिंगरप्रिंट सर्व्हर प्रशासकाने दिलेल्या फिंगरप्रिंटशी जुळतो याची खात्री करा.';
  }

  @override
  String get errorSshHostChanged =>
      'सर्व्हरची SSH किल्ली बदलली आहे. कनेक्शन थांबवले. सर्व्हरच्या प्रशासकाकडून खात्री करा.';

  @override
  String get errorSshKey => 'खाजगी किल्ली अवैध आहे किंवा पासफ्रेज चुकीचा आहे.';

  @override
  String get errorSftp =>
      'SFTP कृती अयशस्वी झाली. परवानग्या तपासा आणि सर्व्हरवर फाइलचे नाव बदलता येते याची खात्री करा.';

  @override
  String get errorRemoteConflict =>
      'सेव्ह करताना सर्व्हरवरील फाइल बदलली. सर्व्हरवर काहीही लिहिलेले नाही. समक्रमण करून पुन्हा प्रयत्न करा.';

  @override
  String get settingsRemoteCache => 'दूरस्थ डेटाबेसची स्थानिक कॅश';

  @override
  String get settingsRemoteCacheHint =>
      'बॅकअपमधून वगळलेली कूटबद्ध KDBX प्रत ठेवा. हा पर्याय बंद केला तरी अपलोडच्या प्रतीक्षेतील बदल हटवले जाणार नाहीत.';

  @override
  String get settingsRemoteCacheClear => 'समक्रमित स्थानिक प्रती हटवा';

  @override
  String get settingsRemoteCacheClearConfirm =>
      'अपलोडच्या प्रतीक्षेतील बदल जतन केले जातील. स्थानिक प्रती पुन्हा तयार करण्यासाठी सर्व्हरशी कनेक्शन आवश्यक आहे.';

  @override
  String get settingsRemoteCacheClearDone =>
      'समक्रमित प्रतींची साफसफाई पूर्ण झाली.';

  @override
  String get settingsRemoteCacheClearIncomplete =>
      'काही प्रतींची पडताळणी करता आली नाही किंवा साफसफाईदरम्यान त्या बदलल्या.';

  @override
  String get cacheOffline => 'ऑफलाइन आहात. कूटबद्ध स्थानिक प्रत वापरत आहे.';

  @override
  String get cachePending =>
      'बदल या डिव्हाइसवर सेव्ह केले आहेत आणि सर्व्हरवर अपलोड करण्याच्या प्रतीक्षेत आहेत.';

  @override
  String get cacheUnavailable =>
      'स्थानिक कॅश उपलब्ध नाही. ऑफलाइन प्रत मिळेल याची खात्री नाही.';

  @override
  String get cacheChanged =>
      'स्थानिक प्रत दुसऱ्या सत्रात बदलली. समक्रमणापूर्वी डेटाबेस पुन्हा उघडा. कोणतीही प्रत अधिलिखित झालेली नाही.';

  @override
  String get unlockFromCache => 'सर्व्हरशी संपर्क न साधता स्थानिक प्रत उघडा';

  @override
  String get cacheSyncFailed =>
      'समक्रमण अयशस्वी झाले. स्थानिक प्रत जतन केली आहे.';

  @override
  String get unlockChooseAgain => 'फाइल पुन्हा निवडा';

  @override
  String get groupCreate => 'नवा गट';

  @override
  String get groupEdit => 'गट संपादित करा';

  @override
  String get iconImport => 'प्रतिमा आयात करा';

  @override
  String get iconCustom => 'सानुकूल चिन्ह';

  @override
  String get databasesClose => 'डेटाबेस बंद करा';

  @override
  String get databasesMove => 'दुसऱ्या डेटाबेसमध्ये हलवा';

  @override
  String get databasesMoveIncomplete =>
      'प्रत सेव्ह केली, पण मूळ नोंद काढता आली नाही.';

  @override
  String get databasesCopy => 'दुसऱ्या डेटाबेसमध्ये कॉपी करा';

  @override
  String get linkedDatabaseFailure =>
      'जोडलेला डेटाबेस उघडता आला नाही. तो सर्व्हरवर असेल तर प्रथम स्वतः उघडा आणि लॉगिन तपशील सेव्ह करा.';

  @override
  String get linkedDatabaseAdd => 'जोडलेला डेटाबेस समाविष्ट करा';

  @override
  String get linkedDatabaseAddHint =>
      'दुसरा उघडा डेटाबेस याच्याशी जोडतो जेणेकरून दोन्ही एकत्र अनलॉक होतील.';

  @override
  String get linkedDatabasePassword =>
      'जोडलेल्या डेटाबेसचा पासवर्ड (या डेटाबेसमध्ये ठेवला जातो)';

  @override
  String get linkedDatabaseDeviceWarning =>
      'या दुव्यात डिव्हाइसनुसार लागू होणारे नियम आहेत. परवानगी दिल्यास हा दुवा या डिव्हाइसवर सक्रिय होईल.';

  @override
  String get linkedDatabaseTitle => 'जोडलेला डेटाबेस उघडायचा आहे का?';

  @override
  String linkedDatabaseBody(String database, String keyFile) {
    return '$database वापरण्याची परवानगी द्यायची आहे का? किल्ली फाइल: $keyFile. या दुव्यासाठी ही परवानगी लक्षात ठेवली जाईल.';
  }

  @override
  String get linkedDatabaseAllow => 'परवानगी द्या';

  @override
  String get databasesTitle => 'उघडे डेटाबेस';

  @override
  String get databasesOpenAnother => 'आणखी एक डेटाबेस उघडा';

  @override
  String get searchGoToGroup => 'गटाकडे जा';

  @override
  String get groupName => 'गटाचे नाव';

  @override
  String get groupNameRequired => 'गटाचे नाव टाका.';

  @override
  String get groupDelete => 'गट हटवा';

  @override
  String get groupDeleteToBin =>
      'हा गट आणि त्यातील सर्व घटक कचरापेटीत हलवायचे आहेत का?';

  @override
  String get groupDeletePermanent =>
      'हा गट आणि त्यातील सर्व घटक कायमचे हटवायचे आहेत का? ही कृती पूर्ववत करता येणार नाही.';

  @override
  String get itemMoveTitle => 'हलवा';

  @override
  String get itemNoDestination => 'घटक ठेवण्यासाठी कोणताही गट उपलब्ध नाही.';

  @override
  String get itemRestore => 'पुनर्स्थापित करा';

  @override
  String get itemDuplicate => 'प्रत तयार करा';

  @override
  String get itemDuplicateSuffix => 'प्रत';

  @override
  String get errorItemOperation =>
      'या घटकावर किंवा निवडलेल्या गटावर ही कृती करता येत नाही.';

  @override
  String get errorFieldReference =>
      'फील्डच्या संदर्भाचे मूल्य मिळवता आले नाही.';

  @override
  String get searchOptions => 'शोधाचे पर्याय';

  @override
  String get searchFieldTitle => 'शीर्षक';

  @override
  String get searchFieldUserName => 'वापरकर्तानाव';

  @override
  String get searchFieldUrl => 'URL';

  @override
  String get searchFieldPassword => 'पासवर्ड';

  @override
  String get searchFieldNotes => 'टिपा';

  @override
  String get searchFieldOther => 'इतर फील्ड';

  @override
  String get searchFieldTags => 'टॅग';

  @override
  String get searchFieldGroup => 'गटाचे नाव';

  @override
  String get searchCaseSensitive => 'मोठ्या आणि लहान अक्षरांत फरक करा';

  @override
  String get searchExcludeExpired => 'मुदत संपलेल्या नोंदी वगळा';

  @override
  String get searchRegex => 'रेग्युलर एक्स्प्रेशन';

  @override
  String get searchRegexError => 'एक्स्प्रेशन अवैध आहे किंवा शोधाची वेळ संपली.';

  @override
  String get searchRegexSubmit => 'एक्स्प्रेशन चालवण्यासाठी शोध सबमिट करा.';

  @override
  String get autofillSaveTitle => 'लॉगिन तपशील सेव्ह करा';

  @override
  String get autofillSaveDescription => 'हे तपशील तपासून नवी नोंद तयार करा.';

  @override
  String get autofillSaveTarget => 'वेबसाइट किंवा ॲप';

  @override
  String get autofillSaveUser => 'वापरकर्तानाव';

  @override
  String get autofillSaveDatabase => 'डेटाबेस';

  @override
  String get autofillSavePassword => 'पासवर्ड';

  @override
  String get autofillSaveConfirm => 'नोंद तयार करा';

  @override
  String get autofillSaveRetry =>
      'पुन्हा प्रयत्न करण्यासाठी ही स्क्रीन बंद करा आणि लॉगिन तपशील पुन्हा सबमिट करा.';

  @override
  String get groupAddTitle => 'जोडा';

  @override
  String get templatesInstall => 'पूर्वनिर्धारित साचे जोडा';

  @override
  String get templatesInstallHint =>
      'कार्ड, वाय-फाय आणि ओळखपत्रांसाठी तयार नमुने असलेला साच्यांचा गट बनवतो.';

  @override
  String get templateShowAllFields => 'सर्व फील्ड दाखवा';

  @override
  String get templatesInstallConfirm =>
      'डेटाबेसमध्ये नसलेले पूर्वनिर्धारित साचे जोडायचे आहेत का?';

  @override
  String get templatesInstallSuccess =>
      'पूर्वनिर्धारित साचे वापरण्यासाठी तयार आहेत.';

  @override
  String get templateGroup => 'साचे';

  @override
  String get templateIdCard => 'ओळखपत्र';

  @override
  String get templateWlan => 'वायरलेस LAN';

  @override
  String get templateNote => 'सुरक्षित टिपण';

  @override
  String get templateCreditCard => 'क्रेडिट कार्ड';

  @override
  String get templateMembership => 'सदस्यत्व';

  @override
  String get templateNumber => 'क्रमांक';

  @override
  String get templateName => 'नाव';

  @override
  String get templatePlace => 'जारी करण्याचे ठिकाण';

  @override
  String get templateIssueDate => 'जारी केल्याची तारीख';

  @override
  String get templateHolder => 'कार्डधारक';

  @override
  String get entryTemplateEmpty => 'नवी नोंद';

  @override
  String get entryMoreTemplates => 'अधिक टेम्पलेट...';

  @override
  String get settingsExpireTan => 'TAN नोंद उघडल्यावर तिची मुदत संपवा';

  @override
  String get settingsExpireTanHint =>
      'TAN चे तपशील उघडल्यावर तो वापरला असल्याची खूण करा.';

  @override
  String get entryEditTotpScan => 'QR कोड स्कॅन करा';

  @override
  String get entryEditTotpScanError =>
      'कॅमेरा उपलब्ध नाही. परवानग्या तपासून पुन्हा प्रयत्न करा.';

  @override
  String get entryColor => 'रंग';

  @override
  String get entryColorNone => 'कोणताही नाही';

  @override
  String entryColorIndicator(String color) {
    return 'रंग: $color';
  }

  @override
  String get entryColorRed => 'लाल';

  @override
  String get entryColorOrange => 'नारिंगी';

  @override
  String get entryColorYellow => 'पिवळा';

  @override
  String get entryColorGreen => 'हिरवा';

  @override
  String get entryColorTeal => 'निळसर हिरवा';

  @override
  String get entryColorBlue => 'निळा';

  @override
  String get entryColorPurple => 'जांभळा';

  @override
  String get entryColorPink => 'गुलाबी';

  @override
  String get entryColorBrown => 'तपकिरी';

  @override
  String get entryColorGray => 'करडा';

  @override
  String get settingsLockInBackground => 'पार्श्वभूमीत गेल्यावर लॉक करा';

  @override
  String get settingsLockInBackgroundHint =>
      'दुसऱ्या ॲपवर गेल्यावर डेटाबेस लॉक करा. या ॲपने उघडलेल्या सिस्टमच्या स्क्रीनला हे लागू होत नाही.';

  @override
  String get generatorSaveAsEntry => 'नवी नोंद म्हणून सेव्ह करा';

  @override
  String get generatorChooseGroup => 'नोंद ठेवण्यासाठी गट निवडा';

  @override
  String get checkAllGood => 'सर्व ठीक आहे';

  @override
  String get checkImprove => 'सुधारणेला वाव आहे';

  @override
  String get checkAttention => 'लक्ष देणे आवश्यक आहे';

  @override
  String get checkEmpty => 'तपासण्यासाठी पासवर्ड नाहीत';

  @override
  String checkSummary(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count पासवर्ड तपासले.',
      one: '$count पासवर्ड तपासला.',
    );
    return '$_temp0 तपासणी याच डिव्हाइसवर फक्त मेमरीमध्ये केली.';
  }

  @override
  String get checkDuplicates => 'पुनरावृत्ती';

  @override
  String get checkWeak => 'दुर्बल';

  @override
  String get checkOtherProtected => 'इतर संरक्षित फील्ड';

  @override
  String checkExclusions(String references) {
    return 'वगळलेले घटक: कचरापेटीतील नोंदी, साचे, रिकामी फील्ड, TOTP आणि $references संदर्भ.';
  }

  @override
  String checkSharedCount(int count) {
    return '$count नोंदींमध्ये वापरले आहे';
  }

  @override
  String get checkVeryWeak => 'अतिशय दुर्बल';

  @override
  String get checkWeakLevel => 'दुर्बल';

  @override
  String get checkTooShort => 'खूप लहान';

  @override
  String get checkDigitsOnly => 'फक्त अंक';

  @override
  String get checkLowVariety => 'कमी विविधता किंवा पुनरावृत्ती';

  @override
  String get checkCommonPattern => 'प्रचलित नमुना किंवा शब्द';

  @override
  String get checkLimitedComplexity => 'मर्यादित गुंतागुंत';

  @override
  String get checkProtectedExplanation =>
      'PIN, CVV आणि पूरक कोडची लांबी किंवा त्यांतील अंकांची रचना अनेकदा सेवेकडून ठरवली जाते. अधिक लांब किंवा वेगळी मूल्ये वापरण्याची परवानगी असेल तरच त्यांत बदल करा.';

  @override
  String get checkReused => 'पुन्हा वापरलेले मूल्य';

  @override
  String get changeKeyCurrentPassword => 'सध्याचा मुख्य पासवर्ड';

  @override
  String get changeKeyCurrentRequired => 'सध्याचा पासवर्ड टाका.';

  @override
  String get changeKeyWrongCurrentPassword => 'सध्याचा पासवर्ड चुकीचा आहे.';

  @override
  String get autofillNoFillableFields =>
      'ॲपने किंवा वेबसाइटने मागितलेल्या फील्डसाठी या नोंदीत मूल्ये नाहीत. वापरकर्तानाव किंवा पासवर्ड जोडून पुन्हा प्रयत्न करा.';

  @override
  String get dialogSaveUnencryptedTitle => 'कूटबद्ध न करता सेव्ह करा';

  @override
  String get dialogRestoreVersionTitle => 'आवृत्ती पुनर्स्थापित करा';

  @override
  String get dialogDeleteVersionTitle => 'आवृत्ती हटवा';

  @override
  String get dialogDiscardBody =>
      'सेव्ह न करता बाहेर पडल्यास तुमचे बदल गमावले जातील.';

  @override
  String get dialogGroupBody => 'गटाचे नाव आणि चिन्ह निवडा.';

  @override
  String get dialogLinkedDatabaseBody =>
      'जोडायचा डेटाबेस निवडा आणि त्याचा पासवर्ड टाका.';

  @override
  String get dialogRemoteCredentialsBody =>
      'सर्व्हरशी जोडण्यासाठी तुमचे लॉगिन तपशील टाका.';

  @override
  String get dialogProfileBody => 'हे पर्याय सेव्ह करण्यासाठी नाव निवडा.';

  @override
  String get dialogFill => 'भरा';

  @override
  String get dialogAdd => 'जोडा';

  @override
  String get iconImportTooLarge =>
      'मूळ प्रतिमा 15 MB च्या मर्यादेपेक्षा मोठी आहे. लहान फाइल निवडा.';

  @override
  String get iconImportUnsupported =>
      'ही फाइल रास्टर प्रतिमा म्हणून वाचता येत नाही. PNG, JPEG किंवा WebP फाइल निवडा.';

  @override
  String get iconImportReadError =>
      'फाइल वाचता आली नाही. ती उपलब्ध नसेल किंवा फाइल पुरवठादाराने प्रवेश नाकारला असेल. ती पुन्हा निवडा.';

  @override
  String get iconImportOutputError =>
      'चिन्हासाठी PNG (96 × 96, कमाल 1 MB) तयार करता आली नाही. दुसरी प्रतिमा वापरून पाहा.';

  @override
  String get iconCropTitle => 'चिन्हाची प्रतिमा कापा';

  @override
  String get iconCropBody =>
      'चौकोनी चिन्हाच्या चौकटीत बसवण्यासाठी प्रतिमा हलवा आणि झूम करा.';

  @override
  String get iconCropConfirm => 'निवडलेला भाग वापरा';

  @override
  String get iconCropZoomIn => 'मोठे करा';

  @override
  String get iconCropZoomOut => 'लहान करा';

  @override
  String get generatorCombined => 'संयुक्त';

  @override
  String get generatorSuffix => 'यादृच्छिक प्रत्यय';

  @override
  String get generatorAdvanced => 'प्रगत पर्याय';

  @override
  String get generatorStrengthLow => 'कमी एंट्रॉपी';

  @override
  String get generatorStrengthMedium => 'मध्यम एंट्रॉपी';

  @override
  String get generatorStrengthHigh => 'जास्त एंट्रॉपी';

  @override
  String get generatorProfileSimple => '12 वर्ण: अक्षरे आणि अंक';

  @override
  String get generatorProfileSpecial => 'चिन्हे आणि कंसांसह 12 वर्ण';

  @override
  String get generatorProfileLong => 'सर्व गटांतील 64 वर्ण';

  @override
  String get generatorProfileWords => 'EFF यादीतील लहान अक्षरांतील 7 शब्द';

  @override
  String get generatorProfileCombined =>
      'पहिले अक्षर मोठे असलेले 5 शब्द + 2 वर्ण';

  @override
  String get generatorRequiredCharacters => 'आवश्यक वर्ण';

  @override
  String get generatorRequiredCharactersHint =>
      'प्रत्येक वेगळा वर्ण समाविष्ट होतो, अगदी तो दुसऱ्या वर्णासारखा दिसत असला तरीही.';

  @override
  String get generatorCustomSeparator => 'सानुकूल विभाजक';

  @override
  String get recycleBinEmpty => 'कचरापेटी रिकामी करा';

  @override
  String get recycleBinEmptyDescription =>
      'कचरापेटीतील सर्व नोंदी आणि उपगट कायमचे हटवले जातील. ही कृती पूर्ववत करता येणार नाही.';

  @override
  String get recycleBinEmptyConfirm => 'रिकामी करा';

  @override
  String get errorSaveRecovery =>
      'मूळ फाइल अपूर्ण किंवा खराब असू शकते. बंद करण्यापूर्वी पडताळलेली कूटबद्ध प्रत आत्ताच निर्यात करा. Android वर जतन पडताळले जाईपर्यंत खाजगी पुनर्प्राप्ती प्रत ठेवली जाते.';
}
