// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Bengali Bangla (`bn`).
class AppLocalizationsBn extends AppLocalizations {
  AppLocalizationsBn([String locale = 'bn']) : super(locale);

  @override
  String get templatesEmpty =>
      'কোনো টেমপ্লেট নেই। + দিয়ে একটি তৈরি করুন অথবা সেটিংস থেকে ডিফল্ট টেমপ্লেট যোগ করুন।';

  @override
  String get generateKeyFile => 'কী ফাইল তৈরি করুন';

  @override
  String get errorCreateKeyFile => 'কী ফাইল সংরক্ষণ ও যাচাই করা যায়নি।';

  @override
  String get settingsLanguage => 'ভাষা';

  @override
  String get settingsLanguageSystem => 'সিস্টেম';

  @override
  String get appTitle => 'KeePassMobile';

  @override
  String get navigationHome => 'হোম';

  @override
  String get navigationGenerate => 'তৈরি করুন';

  @override
  String get navigationCheck => 'পরীক্ষা';

  @override
  String get demoDatabaseSubtitle => 'নমুনা ডেটাবেস · পাসওয়ার্ড: demo1234';

  @override
  String get demoDatabasePassword => 'নমুনার পাসওয়ার্ড: demo1234';

  @override
  String get demoDatabaseRemoveTitle => 'নমুনা ডেটাবেস সরান';

  @override
  String get demoDatabaseRemoveMessage =>
      'নমুনা ডেটাবেস সরাবেন? সরানোর পর এটি আর ফেরানো যাবে না।';

  @override
  String get demoDatabaseRemoveWithRecents =>
      '“সাম্প্রতিক ফাইল মনে রাখুন” বন্ধ করলে নমুনা ডেটাবেসও সরে যাবে এবং আর ফেরানো যাবে না। এগিয়ে যাবেন?';

  @override
  String get demoDatabaseRemoveConfirm => 'নিশ্চিত করুন';

  @override
  String get fileSelectTitle => 'ডেটাবেস খুলুন';

  @override
  String get fileSelectOpenMenu => 'ডেটাবেসের কাজ';

  @override
  String get fileSelectOpenFile => 'ফাইল খুলুন';

  @override
  String get fileSelectNewDatabase => 'নতুন ডেটাবেস';

  @override
  String get fileSelectRecentFiles => 'সাম্প্রতিক ফাইল';

  @override
  String get fileSelectNoRecent =>
      'সাম্প্রতিক কোনো ফাইল নেই। শুরু করতে একটি KeePass ডেটাবেস (.kdbx) খুলুন।';

  @override
  String get fileSelectRemove => 'সাম্প্রতিক ফাইল থেকে সরান';

  @override
  String get remoteOpenTitle => 'সার্ভার থেকে খুলুন';

  @override
  String get remoteServerType => 'সার্ভারের ধরন';

  @override
  String get remoteServerWebDav => 'WebDAV';

  @override
  String get remoteServerNextcloud => 'Nextcloud';

  @override
  String get remoteServerOwnCloud => 'ownCloud';

  @override
  String get remoteAddress => 'ঠিকানা';

  @override
  String get remoteAddressHintWebDav => 'https://server/folder/';

  @override
  String get remoteAddressHintCloud => 'https://server';

  @override
  String get remoteUserName => 'ব্যবহারকারীর নাম';

  @override
  String get remotePassword => 'পাসওয়ার্ড';

  @override
  String get remoteRemember => 'লগইন তথ্য মনে রাখুন';

  @override
  String get remoteRememberHint =>
      'তথ্য ডিভাইসের সুরক্ষিত স্টোরেজে সংরক্ষিত হবে। তা না হলে প্রতিবার ফাইল খোলার সময় তা দিতে হবে।';

  @override
  String get remoteConnect => 'সংযোগ করুন';

  @override
  String get remoteUp => 'উপরের ফোল্ডার';

  @override
  String get remoteEmptyFolder => 'খালি ফোল্ডার';

  @override
  String get remoteCancel => 'বাতিল';

  @override
  String get remoteSignIn => 'সাইন ইন করুন';

  @override
  String remoteCredentialsTitle(String server) {
    return '$server-এ সাইন ইন করুন';
  }

  @override
  String get remoteCredentialsFailed =>
      'সার্ভার ব্যবহারকারীর নাম বা পাসওয়ার্ড গ্রহণ করেনি।';

  @override
  String get remoteCertificateTitle => 'অপরিচিত সার্টিফিকেট';

  @override
  String remoteCertificateBody(String server) {
    return 'সিস্টেম $server-এর সার্টিফিকেট চেনে না। নিচের SHA-256 ফিঙ্গারপ্রিন্ট আপনার সার্ভারের সার্টিফিকেটের ফিঙ্গারপ্রিন্টের সঙ্গে মিললেই কেবল এটি গ্রহণ করুন:';
  }

  @override
  String get remoteCertificateAccept => 'গ্রহণ করুন';

  @override
  String get errorRemoteAuth =>
      'সার্ভার ব্যবহারকারীর নাম বা পাসওয়ার্ড গ্রহণ করেনি।';

  @override
  String get errorRemoteUnreachable =>
      'সার্ভারে পৌঁছানো যায়নি। সংযোগ ও ঠিকানা পরীক্ষা করুন।';

  @override
  String get errorRemoteNotFound => 'সার্ভারে ফাইল বা ফোল্ডার পাওয়া যায়নি।';

  @override
  String errorRemoteServer(int status) {
    return 'সার্ভার ত্রুটি জানিয়েছে ($status)।';
  }

  @override
  String get errorRemoteInsecure =>
      'https:// ঠিকানা ব্যবহার করুন। সংযোগটি এনক্রিপ্ট করা থাকতে হবে।';

  @override
  String get errorRemoteCanceled => 'সার্ভারে প্রবেশ বাতিল করা হয়েছে।';

  @override
  String get errorRemoteAddress => 'ঠিকানাটি বৈধ নয়।';

  @override
  String get unlockPassword => 'মাস্টার পাসওয়ার্ড';

  @override
  String get unlockShowPassword => 'পাসওয়ার্ড দেখান';

  @override
  String get unlockHidePassword => 'পাসওয়ার্ড লুকান';

  @override
  String get unlockKeyFile => 'কী ফাইল';

  @override
  String get unlockNoKeyFile => 'কী ফাইল নেই';

  @override
  String get unlockChooseKeyFile => 'কী ফাইল বাছুন';

  @override
  String get unlockRemoveKeyFile => 'কী ফাইল সরান';

  @override
  String get unlockButton => 'আনলক করুন';

  @override
  String get unlockInProgress => 'আনলক হচ্ছে…';

  @override
  String get errorInvalidCredentials => 'পাসওয়ার্ড বা কী ফাইল ভুল।';

  @override
  String get errorFileCorrupted =>
      'ফাইলটি ক্ষতিগ্রস্ত অথবা এটি KeePass ডেটাবেস নয়।';

  @override
  String get errorUnsupported => 'ডেটাবেসের ফরম্যাট বা অ্যালগরিদম সমর্থিত নয়।';

  @override
  String get errorFileTooLarge => 'ফাইলটি 128 MiB সীমার চেয়ে বড়।';

  @override
  String get errorDatabasePayloadTooLarge =>
      'সংকোচন খোলার পর ডেটাবেসের আকার নির্ধারিত সীমা ছাড়িয়ে যায়।';

  @override
  String get errorDatabaseKdfTooCostly =>
      'কী ডেরিভেশনের এই সেটিংসে সমর্থিত সীমার চেয়ে বেশি মেমরি বা গণনাশক্তি দরকার।';

  @override
  String get errorKeyFileUnavailable => 'কী ফাইল পড়া যায়নি। আবার বাছুন।';

  @override
  String get errorFileUnavailable => 'ডেটাবেস পড়া যায়নি। ফাইলটি আবার খুলুন।';

  @override
  String get errorGeneric => 'ডেটাবেস খোলা যায়নি।';

  @override
  String get groupLock => 'ডেটাবেস লক করুন';

  @override
  String get groupEmpty => 'এই গোষ্ঠীটি খালি।';

  @override
  String get entryUntitled => '(শিরোনাম নেই)';

  @override
  String get cancel => 'বাতিল';

  @override
  String get saving => 'সংরক্ষণ হচ্ছে…';

  @override
  String get searchTitle => 'অনুসন্ধান';

  @override
  String get searchHint => 'ভুক্তি খুঁজুন';

  @override
  String get searchClear => 'অনুসন্ধান মুছুন';

  @override
  String get searchNoResults => 'কোনো ভুক্তি পাওয়া যায়নি।';

  @override
  String get favoritesTitle => 'পছন্দের তালিকা';

  @override
  String get recentPasswordsTitle => 'সাম্প্রতিক পাসওয়ার্ড';

  @override
  String get settingsRecentPasswordsHint =>
      'কোনো ভুক্তি থেকে ফিল্ড বা OTP কোড কপি করলে সেটি হোমে দেখান।';

  @override
  String get settingsRecentPasswordLimit => 'সাম্প্রতিক পাসওয়ার্ডের সংখ্যা';

  @override
  String get favoritesEmpty => 'পছন্দের তালিকায় কোনো ভুক্তি নেই।';

  @override
  String get entryFavoriteAdd => 'পছন্দের তালিকায় যোগ করুন';

  @override
  String get entryFavoriteRemove => 'পছন্দের তালিকা থেকে সরান';

  @override
  String get groupAddEntry => 'ভুক্তি বা গোষ্ঠী যোগ করুন';

  @override
  String get entryTitle => 'শিরোনাম';

  @override
  String get entryUserName => 'ব্যবহারকারীর নাম';

  @override
  String get entryPassword => 'পাসওয়ার্ড';

  @override
  String get entryUrl => 'URL';

  @override
  String get entryOverrideUrl => 'বিকল্প URL';

  @override
  String get entryNotes => 'নোট';

  @override
  String entryCopy(String field) {
    return '$field কপি করুন';
  }

  @override
  String get entryShow => 'দেখান';

  @override
  String get entryHide => 'লুকান';

  @override
  String get entryHiddenValue => 'লুকানো মান';

  @override
  String entryCopied(int seconds) {
    String _temp0 = intl.Intl.pluralLogic(
      seconds,
      locale: localeName,
      other: 'কপি হয়েছে। $seconds সেকেন্ড পর ক্লিপবোর্ড খালি হবে।',
      one: 'কপি হয়েছে। $seconds সেকেন্ড পর ক্লিপবোর্ড খালি হবে।',
    );
    return '$_temp0';
  }

  @override
  String get entryEdit => 'সম্পাদনা';

  @override
  String get entryDelete => 'মুছুন';

  @override
  String itemsSelected(int count) {
    return '$countটি নির্বাচিত';
  }

  @override
  String get itemsSelectAll => 'সব বাছুন';

  @override
  String get itemsSelectAllShort => 'সব বাছুন';

  @override
  String get itemsDeleteRecycle =>
      'নির্বাচিত আইটেম ও সেগুলির ভেতরের সবকিছু রিসাইকেল বিনে সরাবেন?';

  @override
  String get itemsDeletePermanent =>
      'নির্বাচিত আইটেম ও সেগুলির ভেতরের সবকিছু স্থায়ীভাবে মুছবেন? এটি ফেরানো যাবে না।';

  @override
  String get entryDeleteConfirmRecycle =>
      'এই ভুক্তিটি মুছবেন? এটি রিসাইকেল বিনে যাবে।';

  @override
  String get entryDeleteConfirmPermanent =>
      'এই ভুক্তিটি স্থায়ীভাবে মুছবেন? এটি ফেরানো যাবে না।';

  @override
  String get entryEditTitleNew => 'নতুন ভুক্তি';

  @override
  String get entryEditTitle => 'ভুক্তি সম্পাদনা';

  @override
  String get entryEditSave => 'সংরক্ষণ করুন';

  @override
  String get entryEditAddField => 'ফিল্ড যোগ করুন';

  @override
  String get entryEditFieldName => 'ফিল্ডের নাম';

  @override
  String get entryEditFieldValue => 'মান';

  @override
  String get entryEditFieldProtected => 'সুরক্ষিত';

  @override
  String get entryEditRemoveField => 'ফিল্ড সরান';

  @override
  String get entryEditFieldNameRequired => 'নাম দিন';

  @override
  String get entryEditFieldNameDuplicate => 'এই নামটি ইতিমধ্যেই ব্যবহৃত হচ্ছে';

  @override
  String get entryEditFieldNameReserved =>
      'এই নামটি একটি মানক ফিল্ডের জন্য সংরক্ষিত';

  @override
  String get entryEditDiscardTitle => 'আপনার পরিবর্তন বাতিল করবেন?';

  @override
  String get entryEditDiscard => 'পরিবর্তন বাতিল করুন';

  @override
  String get entryEditKeepEditing => 'এখানেই থাকুন';

  @override
  String get errorSaveUnavailable =>
      'ফাইলটি আর পাওয়া যাচ্ছে না। আপনার পরিবর্তন সংরক্ষিত হয়নি।';

  @override
  String get errorSaveFailed =>
      'সংরক্ষণ ব্যর্থ হয়েছে। আপনার পরিবর্তন সংরক্ষিত হয়নি।';

  @override
  String get errorSaveBusy => 'ইতিমধ্যেই সংরক্ষণ চলছে।';

  @override
  String get errorSaveLocked => 'ডেটাবেস লক করা হয়েছে।';

  @override
  String get entryEditGenerate => 'পাসওয়ার্ড তৈরি করুন';

  @override
  String get entryTotp => 'TOTP';

  @override
  String entryTotpRemaining(int seconds) {
    return '$seconds সে.';
  }

  @override
  String get entryTotpInvalid => 'TOTP সেটিংস বৈধ নয়।';

  @override
  String get generatorTitle => 'পাসওয়ার্ড জেনারেটর';

  @override
  String get generatorUse => 'ব্যবহার করুন';

  @override
  String get generatorRegenerate => 'আবার তৈরি করুন';

  @override
  String generatorEntropy(int bits) {
    return 'এনট্রপি: $bits বিট';
  }

  @override
  String get generatorInvalid => 'অন্তত এক ধরনের অক্ষর বা শব্দের সংখ্যা বাছুন।';

  @override
  String get generatorNoValue => 'নতুন পাসওয়ার্ড তৈরি করুন';

  @override
  String get generatorProfile => 'প্রোফাইল';

  @override
  String get generatorProfileCustom => 'নিজস্ব';

  @override
  String get generatorCharacters => 'অক্ষর';

  @override
  String get generatorLength => 'দৈর্ঘ্য';

  @override
  String get generatorUpperCase => 'বড় হাতের অক্ষর (A-Z)';

  @override
  String get generatorLowerCase => 'ছোট হাতের অক্ষর (a-z)';

  @override
  String get generatorDigits => 'অঙ্ক (0-9)';

  @override
  String get generatorMinus => 'বিয়োগচিহ্ন (-)';

  @override
  String get generatorUnderline => 'আন্ডারস্কোর (_)';

  @override
  String get generatorSpace => 'স্পেস';

  @override
  String get generatorSpecials => 'বিশেষ চিহ্ন';

  @override
  String get generatorSpecialsExtended => 'অতিরিক্ত বিশেষ চিহ্ন';

  @override
  String generatorBrackets(String chars) {
    return 'বন্ধনী ($chars)';
  }

  @override
  String generatorExcludeLookAlike(String chars) {
    return 'দেখতে একই রকম অক্ষর বাদ দিন ($chars)';
  }

  @override
  String get generatorAtLeastOne => 'প্রতি গোষ্ঠী থেকে অন্তত একটি অক্ষর';

  @override
  String get generatorPassphrase => 'পাসফ্রেজ';

  @override
  String get generatorWordCount => 'শব্দের সংখ্যা';

  @override
  String get generatorSeparator => 'বিভাজক';

  @override
  String get generatorCaseLower => 'ছোট হাতের';

  @override
  String get generatorCaseUpper => 'বড় হাতের';

  @override
  String get generatorCasePascal => 'প্রথম অক্ষর বড়';

  @override
  String get settingsTitle => 'সেটিংস';

  @override
  String get settingsDatabase => 'ডেটাবেস';

  @override
  String get settingsSecurity => 'নিরাপত্তা';

  @override
  String get settingsDisplay => 'চেহারা';

  @override
  String get settingsFiles => 'ফাইল';

  @override
  String get settingsSourceCode => 'সোর্স কোড';

  @override
  String get settingsSourceCodeHost => 'GitHub';

  @override
  String get settingsPrivacyPolicy => 'গোপনীয়তা নীতি';

  @override
  String get settingsAbout => 'পরিচিতি';

  @override
  String get settingsAppVersion => 'অ্যাপের সংস্করণ';

  @override
  String get settingsClipboardTimeout => 'ক্লিপবোর্ড খালি করার সময়';

  @override
  String get settingsLockTimeout => 'নিষ্ক্রিয় থাকলে লক করুন';

  @override
  String get settingsLockNever => 'কখনো নয়';

  @override
  String settingsSeconds(int seconds) {
    String _temp0 = intl.Intl.pluralLogic(
      seconds,
      locale: localeName,
      other: '$seconds সেকেন্ড',
      one: '$seconds সেকেন্ড',
    );
    return '$_temp0';
  }

  @override
  String settingsMinutes(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes মিনিট',
      one: '$minutes মিনিট',
    );
    return '$_temp0';
  }

  @override
  String get settingsLockOnScreenOff => 'স্ক্রিন বন্ধ হলে লক করুন';

  @override
  String get settingsLockOnScreenOffHint =>
      'iOS-এ পাসকোড সেট করা থাকলেই ডিভাইস লক হওয়ার সঙ্গে ডেটাবেসও লক হয়।';

  @override
  String get settingsSecureScreen => 'স্ক্রিন সুরক্ষা';

  @override
  String get screenProtectionWarning =>
      'স্ক্রিন সুরক্ষা চালু করা যায়নি। এগিয়ে গেলে স্ক্রিনশট বা স্ক্রিন রেকর্ডিংয়ে আপনার ডেটাবেস ধরা পড়তে পারে।';

  @override
  String get screenProtectionContinue => 'ঝুঁকি মেনে এগিয়ে যান';

  @override
  String get settingsSecureScreenHint =>
      'স্ক্রিনশট ও স্ক্রিন রেকর্ডিং আটকায় এবং সাম্প্রতিক অ্যাপের তালিকায় প্রিভিউ লুকায়।';

  @override
  String get settingsOpenNotification => 'খোলা ডেটাবেসের বিজ্ঞপ্তি';

  @override
  String get settingsOpenNotificationHint =>
      'ডেটাবেস খোলা থাকলে লক করার বোতামসহ বিজ্ঞপ্তি দেখান।';

  @override
  String get settingsAutofill => 'স্বয়ংক্রিয় পূরণ';

  @override
  String get settingsAutofillOn =>
      'KeePassMobile স্বয়ংক্রিয় পূরণের পরিষেবা হিসেবে চালু আছে';

  @override
  String get settingsAutofillOff =>
      'সিস্টেম সেটিংসে KeePassMobile বাছতে ট্যাপ করুন';

  @override
  String get autofillChooseDatabase => 'ডেটাবেস বাছুন';

  @override
  String get autofillNoRecentFiles =>
      'সাম্প্রতিক কোনো ডেটাবেস নেই। আগে KeePassMobile-এ ডেটাবেসটি খুলুন।';

  @override
  String get autofillClose => 'বন্ধ করুন';

  @override
  String get autofillPickTitle => 'ভুক্তি বাছুন';

  @override
  String autofillFor(String target) {
    return '$target-এর জন্য';
  }

  @override
  String get autofillMatches => 'এই অ্যাপ বা সাইটের ভুক্তি';

  @override
  String autofillSiteInApp(String domain, String app) {
    return '$app-এ $domain';
  }

  @override
  String get autofillApproximateTitle => 'প্রাপক নিশ্চিত করুন';

  @override
  String autofillApproximateBody(String entry, String target) {
    return '“$entry” কেবল সংশ্লিষ্ট ডোমেন বা অনুসন্ধানের লেখার সঙ্গে মিলেছে। এর লগইন তথ্য $target-এ পূরণ করবেন?';
  }

  @override
  String autofillAppIdentityWarning(String entry, String app) {
    return '“$entry” ভুক্তিটি $app-এর সঙ্গে যুক্ত। এর লগইন তথ্য পূরণের আগে নিশ্চিত করুন যে ইনস্টল করা অ্যাপটি আপনার পরিচিত।';
  }

  @override
  String get autofillFillAndRememberApp => 'মনে রাখুন';

  @override
  String get autofillSaveAndRememberApp => 'ভুক্তি তৈরি করে অ্যাপ মনে রাখুন';

  @override
  String get autofillRememberAppSignature =>
      '“মনে রাখুন” বাছলে এখনই তথ্য পূরণ হবে এবং পরের বার ব্যবহারের জন্য অ্যাপের স্বাক্ষরকারী সার্টিফিকেট এই ডিভাইসে সংরক্ষিত হবে।';

  @override
  String get autofillNoMatches =>
      'কোনো ভুক্তি পাওয়া যায়নি। নিচে ডেটাবেসে খুঁজুন।';

  @override
  String get autofillSearchAll => 'ডেটাবেসে খুঁজুন';

  @override
  String get autofillSearchHint => 'অনুসন্ধান';

  @override
  String autofillDomainWarning(String app, String domain) {
    return '$app অ্যাপটি জানাচ্ছে যে এটি $domain সাইট দেখাচ্ছে। সাইটের লগইন তথ্য পাওয়ার জন্য অন্য অ্যাপও এমন দাবি করতে পারে। অ্যাপটিকে বিশ্বাস করলেই সাইটের ভুক্তি ব্যবহার করুন।';
  }

  @override
  String get autofillUseDomainOnce => 'এবার সাইট ব্যবহার করুন';

  @override
  String get autofillUseDomainAlways => 'এই অ্যাপে সবসময় সাইট ব্যবহার করুন';

  @override
  String get autofillRememberTitle => 'এই ভুক্তিটি মনে রাখবেন?';

  @override
  String autofillRememberBody(String target, String entry, String field) {
    return '“$entry” থেকে তথ্য পূরণ করে $target-এর সঙ্গে এর সংযোগ মনে রাখা হবে। ভুক্তিতে $field ফিল্ড যোগ হবে এবং ডেটাবেস সংরক্ষিত হবে।';
  }

  @override
  String get autofillFillOnly => 'শুধু একবার';

  @override
  String get autofillFillAndRemember => 'মনে রাখুন';

  @override
  String get openNotificationChannel => 'খোলা ডেটাবেস';

  @override
  String get openNotificationText => 'ডেটাবেস খোলা আছে';

  @override
  String get openNotificationLock => 'লক করুন';

  @override
  String get settingsMaskPassword => 'পাসওয়ার্ড লুকান';

  @override
  String get settingsMaskTotp => 'TOTP কোড লুকান';

  @override
  String get settingsShowGroupNameInSearch =>
      'অনুসন্ধানের ফলাফলে গোষ্ঠীর নাম দেখান';

  @override
  String get settingsShowGroupInEntry => 'ভুক্তির বিবরণে গোষ্ঠী দেখান';

  @override
  String get settingsListTextSize => 'তালিকার লেখার আকার';

  @override
  String get settingsSizeSmall => 'ছোট';

  @override
  String get settingsSizeMedium => 'মাঝারি';

  @override
  String get settingsSizeLarge => 'বড়';

  @override
  String get entryGroup => 'গোষ্ঠী';

  @override
  String get entryCreated => 'তৈরির সময়';

  @override
  String get entryModified => 'শেষ পরিবর্তন';

  @override
  String get settingsShowUserName => 'তালিকায় ব্যবহারকারীর নাম দেখান';

  @override
  String get settingsTheme => 'থিম';

  @override
  String get settingsThemeSystem => 'সিস্টেম';

  @override
  String get settingsThemeLight => 'হালকা';

  @override
  String get settingsThemeDark => 'গাঢ়';

  @override
  String get settingsRememberRecentFiles => 'সাম্প্রতিক ফাইল মনে রাখুন';

  @override
  String get settingsRememberKeyFile => 'কী ফাইল মনে রাখুন';

  @override
  String get createDatabaseTitle => 'নতুন ডেটাবেস';

  @override
  String get createDatabaseConfirm => 'পাসওয়ার্ড নিশ্চিত করুন';

  @override
  String get createDatabaseButton => 'ডেটাবেস তৈরি করুন';

  @override
  String get createDatabaseInProgress => 'তৈরি হচ্ছে…';

  @override
  String get createDatabaseKeyRequired => 'পাসওয়ার্ড দিন বা কী ফাইল বাছুন।';

  @override
  String get createDatabaseMismatch => 'পাসওয়ার্ড দুটি মিলছে না।';

  @override
  String get createDatabaseInfo =>
      'ডেটাবেসে KDBX 4, AES-256 ও Argon2id (64 MiB) ব্যবহৃত হয়। পরের ধাপে কোথায় সংরক্ষণ করবেন তা বাছুন।';

  @override
  String get errorCreateFailed =>
      'ডেটাবেস তৈরি করা যায়নি। কোনো ফাইল খোলা হয়নি।';

  @override
  String get groupMore => 'আরও বিকল্প';

  @override
  String get groupSort => 'সাজান';

  @override
  String get groupSortAscending => 'নাম: A–Z';

  @override
  String get groupSortDescending => 'নাম: Z–A';

  @override
  String get groupSortDatabase => 'ডেটাবেসের ক্রম';

  @override
  String get groupSortModification => 'শেষ পরিবর্তন: নতুন আগে';

  @override
  String get groupSortCreation => 'তৈরির সময়: পুরোনো আগে';

  @override
  String get dbSettingsTitle => 'ডেটাবেস সেটিংস';

  @override
  String get dbSettingsTemplatesGroup => 'ভুক্তির টেমপ্লেটের গোষ্ঠী';

  @override
  String get dbSettingsTemplatesNone => 'কোনোটিই নয়';

  @override
  String get dbSettingsName => 'ডেটাবেসের নাম';

  @override
  String get dbSettingsRootGroupName => 'মূল গোষ্ঠীর নাম';

  @override
  String get dbSettingsDefaultUserName => 'ডিফল্ট ব্যবহারকারীর নাম';

  @override
  String get dbSettingsRecycleBin => 'রিসাইকেল বিন';

  @override
  String get dbSettingsHistoryMaxItems => 'ভুক্তির ইতিহাসে সংস্করণের সংখ্যা';

  @override
  String get dbSettingsHistoryMaxSize => 'ভুক্তির ইতিহাসের সর্বোচ্চ আকার (MiB)';

  @override
  String get dbSettingsEmptyUnlimited => 'ফাঁকা রাখলে সীমা থাকবে না';

  @override
  String dbSettingsEncryption(int version) {
    return 'এনক্রিপশন (KDBX $version)';
  }

  @override
  String get dbSettingsCipher => 'সাইফার';

  @override
  String get dbSettingsKdf => 'কী ডেরিভেশন';

  @override
  String get dbSettingsRounds => 'রূপান্তরের ধাপসংখ্যা';

  @override
  String get dbSettingsMemory => 'মেমরি (MiB)';

  @override
  String get dbSettingsIterations => 'পুনরাবৃত্তি';

  @override
  String get dbSettingsParallelism => 'সমান্তরালতা (থ্রেড)';

  @override
  String get dbSettingsMeasure => 'খুলতে কত সময় লাগে মাপুন';

  @override
  String dbSettingsMeasured(String seconds) {
    return 'এই ডিভাইসে খুলতে আনুমানিক $seconds সেকেন্ড লাগে।';
  }

  @override
  String dbSettingsRange(int min, int max) {
    return '$min থেকে $max পর্যন্ত একটি মান দিন।';
  }

  @override
  String get dbSettingsSaved => 'ডেটাবেস সেটিংস সংরক্ষিত হয়েছে।';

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
  String get changeKeyTitle => 'মাস্টার কী পরিবর্তন করুন';

  @override
  String get changeKeyNewPassword => 'নতুন মাস্টার পাসওয়ার্ড';

  @override
  String get changeKeyButton => 'কী পরিবর্তন করুন';

  @override
  String get changeKeyInProgress => 'কী পরিবর্তন হচ্ছে…';

  @override
  String get changeKeyInfo => 'পরিবর্তনের পর ডেটাবেস কেবল নতুন কী দিয়ে খুলবে।';

  @override
  String get changeKeyDone => 'মাস্টার কী পরিবর্তিত হয়েছে।';

  @override
  String get exportTitle => 'একটি অনুলিপি রপ্তানি করুন';

  @override
  String exportDone(String name) {
    return 'এনক্রিপ্ট করা অনুলিপি রপ্তানি হয়েছে: $name';
  }

  @override
  String get entryEditTotpSetup => 'TOTP সেট আপ করুন';

  @override
  String get entryEditTotpUri => 'otpauth:// URI';

  @override
  String get entryEditTotpHint =>
      'পরিষেবার দেওয়া otpauth:// ঠিকানাটি পেস্ট করুন। এটি প্রায়ই QR কোডের পাশে থাকে। এতে ভুক্তির বর্তমান TOTP সেটিংস প্রতিস্থাপিত হবে।';

  @override
  String get entryEditTotpInvalid => 'otpauth:// URI বৈধ নয়।';

  @override
  String get entryEditTotpApply => 'প্রয়োগ করুন';

  @override
  String get generatorSaveProfile => 'প্রোফাইল হিসেবে সংরক্ষণ করুন';

  @override
  String get generatorRemoveProfile => 'প্রোফাইল সরান';

  @override
  String get generatorProfileName => 'প্রোফাইলের নাম';

  @override
  String get generatorProfileReserved =>
      'এই নামটি একটি অন্তর্নির্মিত প্রোফাইলের।';

  @override
  String get fileSelectNotPersistent =>
      'অ্যাপ খোলা থাকা পর্যন্তই এই ফাইলটি ব্যবহার করা যাবে। পরে আবার বাছতে হবে।';

  @override
  String get deviceBlockedTitle => 'ডিভাইস সুরক্ষিত নয়';

  @override
  String get deviceBlockedBody =>
      'রুট করা, জেলব্রেক করা বা অনিরাপদভাবে কনফিগার করা ডিভাইসে KeePassMobile ব্যবহার করা যায় না। আপনার ডেটাবেস সুরক্ষিত রাখতে অ্যাপটি লক থাকবে।';

  @override
  String get entryIcon => 'আইকন';

  @override
  String get entryEditChooseIcon => 'আইকন বাছুন';

  @override
  String entryEditIconNumber(int number) {
    return 'আইকন $number';
  }

  @override
  String get entryExpires => 'মেয়াদ শেষ';

  @override
  String entryExpiresOn(String date) {
    return '$date তারিখে মেয়াদ শেষ হবে';
  }

  @override
  String entryExpiredOn(String date) {
    return '$date তারিখে মেয়াদ শেষ হয়েছে';
  }

  @override
  String get entryEditExpiryDate => 'মেয়াদ শেষের তারিখ';

  @override
  String get entryTags => 'ট্যাগ';

  @override
  String get entryEditTagsHint => 'কমা বা সেমিকোলন দিয়ে আলাদা করুন';

  @override
  String get entryHistory => 'ইতিহাস';

  @override
  String entryHistoryVersion(String date) {
    return '$date তারিখের সংস্করণ';
  }

  @override
  String entryHistoryReadOnly(String version) {
    return '$version, শুধু পড়ার জন্য।';
  }

  @override
  String get entryHistoryRestore => 'ফিরিয়ে আনুন';

  @override
  String get entryHistoryDelete => 'সংস্করণ মুছুন';

  @override
  String get entryHistoryRestoreConfirm =>
      'এই সংস্করণটি ফিরিয়ে আনবেন? বর্তমান সংস্করণ ইতিহাসে থাকবে।';

  @override
  String get entryHistoryDeleteConfirm =>
      'ইতিহাস থেকে এই সংস্করণটি মুছবেন? এটি ফেরানো যাবে না।';

  @override
  String get entryHistoryUndated => 'তারিখহীন সংস্করণ';

  @override
  String get close => 'বন্ধ করুন';

  @override
  String get entryAttachments => 'সংযুক্তি';

  @override
  String get entryEditAttachmentAdd => 'সংযুক্তি যোগ করুন';

  @override
  String get entryEditAttachmentRemove => 'সংযুক্তি সরান';

  @override
  String get entryEditAttachmentUnreadable => 'নির্বাচিত ফাইল পড়া যায়নি।';

  @override
  String entryEditAttachmentTooLarge(String size) {
    return 'ফাইলটি সর্বোচ্চ আকার $size ছাড়িয়ে গেছে।';
  }

  @override
  String get entryEditAttachmentExistsTitle => 'সংযুক্তিটি আগে থেকেই আছে';

  @override
  String entryEditAttachmentExists(String name) {
    return 'এই ভুক্তিতে “$name” নামে একটি সংযুক্তি আছে। প্রতিস্থাপন করবেন, নাকি দুটিই রাখবেন?';
  }

  @override
  String get entryEditAttachmentReplace => 'প্রতিস্থাপন করুন';

  @override
  String get entryEditAttachmentRename => 'দুটিই রাখুন';

  @override
  String get entryAttachmentNoPreview => 'এই ধরনের ফাইলের প্রিভিউ নেই।';

  @override
  String entryAttachmentSave(String name) {
    return '$name সংরক্ষণ করুন';
  }

  @override
  String entryAttachmentSaveWarning(String name) {
    return '“$name” এনক্রিপশন ছাড়াই সংরক্ষিত হবে। ডেটাবেসের এনক্রিপশন এই ফাইলটিকে সুরক্ষা দেবে না। ফাইলটি যাঁর হাতে পড়বে তিনিই এটি পড়তে পারবেন। এগিয়ে যাবেন?';
  }

  @override
  String get entryAttachmentSaveConfirm => 'সংরক্ষণ করুন';

  @override
  String entryAttachmentSaved(String name) {
    return 'সংযুক্তি সংরক্ষিত হয়েছে: $name';
  }

  @override
  String get entryAttachmentSaveFailed => 'সংযুক্তি সংরক্ষণ করা যায়নি।';

  @override
  String get entryUrlOpen => 'ব্রাউজারে খুলুন';

  @override
  String get entryUrlNotSupported => 'শুধু http ও https ঠিকানা খোলা যায়।';

  @override
  String get entryUrlNoApp => 'এই ঠিকানা খোলার মতো কোনো অ্যাপ নেই।';

  @override
  String get unlockBiometric => 'বায়োমেট্রিক দিয়ে আনলক করুন';

  @override
  String get biometricPromptTitle => 'ডেটাবেস আনলক করুন';

  @override
  String get biometricPromptCancel => 'পাসওয়ার্ড ব্যবহার করুন';

  @override
  String get biometricEnableTitle => 'বায়োমেট্রিক আনলক চালু করুন';

  @override
  String get biometricUpdateTitle => 'বায়োমেট্রিক আনলক হালনাগাদ করুন';

  @override
  String get errorBiometricUnavailable =>
      'বায়োমেট্রিক উপলভ্য নয়। ডিভাইসে আঙুলের ছাপ বা মুখ নিবন্ধন করুন এবং স্ক্রিন লক সেট করুন।';

  @override
  String get errorBiometricFailed =>
      'বায়োমেট্রিক আনলক ব্যর্থ। পাসওয়ার্ড ব্যবহার করুন।';

  @override
  String get errorBiometricInvalidated =>
      'ডিভাইসের বায়োমেট্রিক তথ্য পরিবর্তিত হওয়ায় বায়োমেট্রিক আনলক বন্ধ হয়েছে। পাসওয়ার্ড দিয়ে আনলক করে ডেটাবেস সেটিংস থেকে আবার চালু করুন।';

  @override
  String get errorBiometricStale =>
      'ডেটাবেস অন্য কোথাও পরিবর্তিত হয়েছে বা এর কী বদলেছে। পাসওয়ার্ড দিয়ে আনলক করুন। বায়োমেট্রিক আনলক হালনাগাদ হবে।';

  @override
  String get dbSettingsBiometric => 'বায়োমেট্রিক আনলক';

  @override
  String get dbSettingsBiometricInfo =>
      'আঙুলের ছাপ বা মুখ দিয়ে এই ডেটাবেস খুলুন। ডিভাইসে কেবল ডেরাইভ করা কী থাকে, যা বায়োমেট্রিক দিয়ে সুরক্ষিত।';

  @override
  String get dbSettingsKdfLocked =>
      'বায়োমেট্রিক আনলক চালু থাকলে কী ডেরিভেশন অপরিবর্তনীয় থাকে। এটি বদলাতে বায়োমেট্রিক আনলক বন্ধ করুন, ডেটাবেস লক করুন এবং পাসওয়ার্ড দিয়ে আবার খুলুন।';

  @override
  String get errorSaveKdfLocked =>
      'এই সেশনে কী ডেরিভেশন বদলানো যাবে না। পাসওয়ার্ড দিয়ে ডেটাবেস খুলুন।';

  @override
  String get changeKeyDoneBiometricOff =>
      'মাস্টার কী বদলেছে। বায়োমেট্রিক আনলক বন্ধ হয়েছে। ডেটাবেস সেটিংসে এটি আবার চালু করুন।';

  @override
  String get biometricOfferTitle => 'বায়োমেট্রিক আনলক';

  @override
  String get biometricOfferBody =>
      'আঙুলের ছাপ বা মুখ দিয়ে এই ডেটাবেস খুলবেন? ডেরাইভ করা কী এই ডিভাইসে বায়োমেট্রিক সুরক্ষায় থাকবে। এই ডেটাবেসের জন্য আর প্রস্তাব না পেতে “কখনো নয়” বাছুন। সেটিংস → ডেটাবেস সেটিংস থেকে এটি চালু করতে পারেন।';

  @override
  String get biometricOfferEnable => 'চালু করুন';

  @override
  String get biometricOfferNever => 'কখনো নয়';

  @override
  String get biometricOfferEnabled => 'বায়োমেট্রিক আনলক চালু হয়েছে।';

  @override
  String get externalChangeTitle => 'ফাইলটি অন্যত্র বদলেছে';

  @override
  String externalChangeBody(String name) {
    return 'খোলার পর অন্য অ্যাপ বা ডিভাইস “$name” পরিবর্তন করেছে। সিঙ্ক করলে দুটি সংস্করণ একত্র হবে। ওভাররাইট করলে এই সংস্করণটি রাখা হবে এবং অন্যত্র করা পরিবর্তন হারাবে।';
  }

  @override
  String get externalChangeSynchronize => 'সিঙ্ক করুন';

  @override
  String get externalChangeOverwrite => 'ওভাররাইট করুন';

  @override
  String get externalChangeCancel => 'বাতিল';

  @override
  String get errorSaveExternalCanceled =>
      'ফাইলটি অন্যত্র বদলেছে বলে সংরক্ষণ বাতিল হয়েছে। আপনার পরিবর্তন সংরক্ষিত হয়নি।';

  @override
  String get errorSyncKeyMismatch =>
      'সিঙ্ক করা যায়নি। অন্যত্র পরিবর্তিত ফাইলটির মাস্টার কী আলাদা। কিছুই লেখা হয়নি।';

  @override
  String get errorSyncNeedsPassword =>
      'পাসওয়ার্ড ছাড়া সিঙ্ক করা যাবে না। ডেটাবেস লক করে মাস্টার পাসওয়ার্ড দিয়ে আবার খুলুন। কিছুই লেখা হয়নি।';

  @override
  String get errorSyncDifferentDatabase =>
      'সিঙ্ক করা যায়নি। ফাইলটির জায়গায় অন্য ডেটাবেস রাখা হয়েছে। কিছুই লেখা হয়নি।';

  @override
  String get syncNow => 'এখন সিঙ্ক করুন';

  @override
  String get syncInProgress => 'সিঙ্ক হচ্ছে…';

  @override
  String get syncUnchanged => 'ফাইল বদলায়নি। সিঙ্ক করার কিছু নেই।';

  @override
  String get syncDone => 'অন্যত্র করা পরিবর্তনের সঙ্গে ডেটাবেস সিঙ্ক হয়েছে।';

  @override
  String get remoteServerSftp => 'SFTP';

  @override
  String get remoteAddressHintSftp => 'sftp://server:22/folder/';

  @override
  String get sshUseKey => 'SSH ব্যক্তিগত কী ব্যবহার করুন';

  @override
  String get sshPrivateKey => 'OpenSSH ব্যক্তিগত কী';

  @override
  String get sshChooseKey => 'ব্যক্তিগত কী ফাইল বাছুন';

  @override
  String get sshPassphrase => 'ব্যক্তিগত কী-এর পাসফ্রেজ';

  @override
  String get sshHostTitle => 'SSH সার্ভার যাচাই করুন';

  @override
  String sshHostBody(String server) {
    return '$server-এ এটিই প্রথম সংযোগ। গ্রহণ করার আগে সার্ভার প্রশাসকের দেওয়া ফিঙ্গারপ্রিন্টের সঙ্গে এটি মিলিয়ে নিন।';
  }

  @override
  String get errorSshHostChanged =>
      'সার্ভারের SSH কী বদলেছে। সংযোগ আটকে দেওয়া হয়েছে। সার্ভার প্রশাসকের সঙ্গে সার্ভারের পরিচয় যাচাই করুন।';

  @override
  String get errorSshKey => 'ব্যক্তিগত কী বৈধ নয় অথবা পাসফ্রেজ ভুল।';

  @override
  String get errorSftp =>
      'SFTP কাজটি ব্যর্থ। অনুমতি পরীক্ষা করুন এবং সার্ভার ফাইলের নাম বদলানো সমর্থন করে কি না দেখুন।';

  @override
  String get errorRemoteConflict =>
      'সংরক্ষণের সময় সার্ভারের ফাইল বদলেছে। সার্ভারে কিছুই লেখা হয়নি। সিঙ্ক করে আবার চেষ্টা করুন।';

  @override
  String get settingsRemoteCache => 'দূরবর্তী ডেটাবেসের স্থানীয় ক্যাশ';

  @override
  String get settingsRemoteCacheHint =>
      'এনক্রিপ্ট করা KDBX অনুলিপি রাখুন, যা ব্যাকআপে অন্তর্ভুক্ত হবে না। এটি বন্ধ করলেও আপলোডের অপেক্ষায় থাকা পরিবর্তন মুছবে না।';

  @override
  String get settingsRemoteCacheClear => 'সিঙ্ক করা স্থানীয় অনুলিপি মুছুন';

  @override
  String get settingsRemoteCacheClearConfirm =>
      'আপলোডের অপেক্ষায় থাকা পরিবর্তন রাখা হবে। স্থানীয় অনুলিপি আবার তৈরি করতে সার্ভারে সংযোগ লাগবে।';

  @override
  String get settingsRemoteCacheClearDone =>
      'সিঙ্ক করা অনুলিপিগুলি পরিষ্কার করা হয়েছে।';

  @override
  String get settingsRemoteCacheClearIncomplete =>
      'কিছু অনুলিপি যাচাই করা যায়নি বা পরিষ্কারের সময় বদলে গেছে।';

  @override
  String get cacheOffline =>
      'অফলাইন: এনক্রিপ্ট করা স্থানীয় অনুলিপি ব্যবহার হচ্ছে।';

  @override
  String get cachePending =>
      'পরিবর্তন এই ডিভাইসে সংরক্ষিত হয়েছে। সার্ভারে আপলোডের অপেক্ষায় আছে।';

  @override
  String get cacheUnavailable =>
      'স্থানীয় ক্যাশ উপলভ্য নয়। অফলাইন অনুলিপি পাওয়ার নিশ্চয়তা নেই।';

  @override
  String get cacheChanged =>
      'অন্য সেশনে স্থানীয় অনুলিপি বদলেছে। সিঙ্ক করার আগে ডেটাবেস আবার খুলুন। কোনো অনুলিপি ওভাররাইট করা হয়নি।';

  @override
  String get unlockFromCache =>
      'সার্ভারে যোগাযোগ না করে স্থানীয় অনুলিপি খুলুন';

  @override
  String get cacheSyncFailed => 'সিঙ্ক ব্যর্থ। স্থানীয় অনুলিপি অক্ষত আছে।';

  @override
  String get unlockChooseAgain => 'ফাইলটি আবার বাছুন';

  @override
  String get groupCreate => 'নতুন গোষ্ঠী';

  @override
  String get groupEdit => 'গোষ্ঠী সম্পাদনা';

  @override
  String get iconImport => 'ছবি আমদানি করুন';

  @override
  String get iconCustom => 'নিজস্ব আইকন';

  @override
  String get databasesClose => 'ডেটাবেস বন্ধ করুন';

  @override
  String get databasesMove => 'অন্য ডেটাবেসে সরান';

  @override
  String get databasesMoveIncomplete =>
      'অনুলিপি সংরক্ষিত হয়েছে, কিন্তু মূল আইটেম সরানো যায়নি।';

  @override
  String get databasesCopy => 'অন্য ডেটাবেসে কপি করুন';

  @override
  String get linkedDatabaseFailure =>
      'সংযুক্ত ডেটাবেস খোলা যায়নি। সার্ভারে থাকলে আগে নিজে খুলে লগইন তথ্য সংরক্ষণ করুন।';

  @override
  String get linkedDatabaseAdd => 'সংযুক্ত ডেটাবেস যোগ করুন';

  @override
  String get linkedDatabaseAddHint =>
      'অন্য একটি খোলা ডেটাবেস যুক্ত করুন, যাতে এটি খুললে সেটিও স্বয়ংক্রিয়ভাবে আনলক হয়।';

  @override
  String get linkedDatabasePassword =>
      'সংযুক্ত ডেটাবেসের পাসওয়ার্ড (এই ডেটাবেসে সংরক্ষিত হবে)';

  @override
  String get linkedDatabaseDeviceWarning =>
      'এই লিঙ্কে ডিভাইস-নির্দিষ্ট নিয়ম আছে। অনুমতি দিলে এই ডিভাইসে লিঙ্কটি চালু হবে।';

  @override
  String get linkedDatabaseTitle => 'সংযুক্ত ডেটাবেস খুলবেন?';

  @override
  String linkedDatabaseBody(String database, String keyFile) {
    return '$database-এ প্রবেশের অনুমতি দেবেন? কী ফাইল: $keyFile। এই লিঙ্কের জন্য অনুমতি মনে রাখা হবে।';
  }

  @override
  String get linkedDatabaseAllow => 'অনুমতি দিন';

  @override
  String get databasesTitle => 'খোলা ডেটাবেসগুলি';

  @override
  String get databasesOpenAnother => 'অন্য ডেটাবেস খুলুন';

  @override
  String get searchGoToGroup => 'গোষ্ঠীতে যান';

  @override
  String get groupName => 'গোষ্ঠীর নাম';

  @override
  String get groupNameRequired => 'গোষ্ঠীর নাম দিন।';

  @override
  String get groupDelete => 'গোষ্ঠী মুছুন';

  @override
  String get groupDeleteToBin =>
      'এই গোষ্ঠী ও এর ভেতরের সবকিছু রিসাইকেল বিনে সরাবেন?';

  @override
  String get groupDeletePermanent =>
      'এই গোষ্ঠী ও এর ভেতরের সবকিছু স্থায়ীভাবে মুছবেন? এটি ফেরানো যাবে না।';

  @override
  String get itemMoveTitle => 'সরান';

  @override
  String get itemNoDestination => 'গন্তব্য হিসেবে কোনো গোষ্ঠী নেই।';

  @override
  String get itemRestore => 'ফিরিয়ে আনুন';

  @override
  String get itemDuplicate => 'প্রতিলিপি তৈরি করুন';

  @override
  String get itemDuplicateSuffix => 'অনুলিপি';

  @override
  String get errorItemOperation =>
      'এই আইটেম বা গন্তব্য গোষ্ঠীর জন্য এই কাজের অনুমতি নেই।';

  @override
  String get errorFieldReference => 'ফিল্ডের রেফারেন্স থেকে মান পাওয়া যায়নি।';

  @override
  String get searchOptions => 'অনুসন্ধানের বিকল্প';

  @override
  String get searchFieldTitle => 'শিরোনাম';

  @override
  String get searchFieldUserName => 'ব্যবহারকারীর নাম';

  @override
  String get searchFieldUrl => 'URL';

  @override
  String get searchFieldPassword => 'পাসওয়ার্ড';

  @override
  String get searchFieldNotes => 'নোট';

  @override
  String get searchFieldOther => 'অন্যান্য ফিল্ড';

  @override
  String get searchFieldTags => 'ট্যাগ';

  @override
  String get searchFieldGroup => 'গোষ্ঠীর নাম';

  @override
  String get searchCaseSensitive => 'বড় ও ছোট হাতের অক্ষর আলাদা ধরুন';

  @override
  String get searchExcludeExpired => 'মেয়াদোত্তীর্ণ ভুক্তি বাদ দিন';

  @override
  String get searchRegex => 'রেগুলার এক্সপ্রেশন';

  @override
  String get searchRegexError =>
      'এক্সপ্রেশন বৈধ নয় অথবা অনুসন্ধানের সময়সীমা পেরিয়ে গেছে।';

  @override
  String get searchRegexSubmit => 'এক্সপ্রেশনটি চালাতে অনুসন্ধানটি জমা দিন।';

  @override
  String get autofillSaveTitle => 'লগইন তথ্য সংরক্ষণ করুন';

  @override
  String get autofillSaveDescription =>
      'এই তথ্যগুলি যাচাই করে নতুন ভুক্তি তৈরি করুন।';

  @override
  String get autofillSaveTarget => 'ওয়েবসাইট বা অ্যাপ';

  @override
  String get autofillSaveUser => 'ব্যবহারকারীর নাম';

  @override
  String get autofillSaveDatabase => 'ডেটাবেস';

  @override
  String get autofillSavePassword => 'পাসওয়ার্ড';

  @override
  String get autofillSaveConfirm => 'ভুক্তি তৈরি করুন';

  @override
  String get autofillSaveRetry =>
      'আবার চেষ্টা করতে এই স্ক্রিন বন্ধ করে লগইন তথ্য আবার জমা দিন।';

  @override
  String get groupAddTitle => 'যোগ করুন';

  @override
  String get templatesInstall => 'ডিফল্ট টেমপ্লেট যোগ করুন';

  @override
  String get templatesInstallHint =>
      'কার্ড, ওয়াই-ফাই ও পরিচয়পত্রের তৈরি উদাহরণ নিয়ে একটি টেমপ্লেট গোষ্ঠী তৈরি করে।';

  @override
  String get templateShowAllFields => 'সব ফিল্ড দেখান';

  @override
  String get templatesInstallConfirm =>
      'অনুপস্থিত ডিফল্ট টেমপ্লেটগুলি ডেটাবেসে যোগ করবেন?';

  @override
  String get templatesInstallSuccess =>
      'ডিফল্ট টেমপ্লেটগুলি ব্যবহারের জন্য প্রস্তুত।';

  @override
  String get templateGroup => 'টেমপ্লেট';

  @override
  String get templateIdCard => 'পরিচয়পত্র';

  @override
  String get templateWlan => 'ওয়্যারলেস LAN';

  @override
  String get templateNote => 'সুরক্ষিত নোট';

  @override
  String get templateCreditCard => 'ক্রেডিট কার্ড';

  @override
  String get templateMembership => 'সদস্যপদ';

  @override
  String get templateNumber => 'নম্বর';

  @override
  String get templateName => 'নাম';

  @override
  String get templatePlace => 'ইস্যুর স্থান';

  @override
  String get templateIssueDate => 'ইস্যুর তারিখ';

  @override
  String get templateHolder => 'কার্ডধারী';

  @override
  String get entryTemplateEmpty => 'নতুন ভুক্তি';

  @override
  String get entryMoreTemplates => 'আরও টেমপ্লেট...';

  @override
  String get settingsExpireTan => 'খোলার সময় TAN ভুক্তির মেয়াদ শেষ করুন';

  @override
  String get settingsExpireTanHint =>
      'বিবরণ খোলা হলে TAN ব্যবহৃত হিসেবে চিহ্নিত করুন।';

  @override
  String get entryEditTotpScan => 'QR কোড স্ক্যান করুন';

  @override
  String get entryEditTotpScanError =>
      'ক্যামেরা উপলভ্য নয়। অনুমতি পরীক্ষা করে আবার চেষ্টা করুন।';

  @override
  String get entryColor => 'রং';

  @override
  String get entryColorNone => 'কোনোটিই নয়';

  @override
  String entryColorIndicator(String color) {
    return 'রং: $color';
  }

  @override
  String get entryColorRed => 'লাল';

  @override
  String get entryColorOrange => 'কমলা';

  @override
  String get entryColorYellow => 'হলুদ';

  @override
  String get entryColorGreen => 'সবুজ';

  @override
  String get entryColorTeal => 'নীলাভ সবুজ';

  @override
  String get entryColorBlue => 'নীল';

  @override
  String get entryColorPurple => 'বেগুনি';

  @override
  String get entryColorPink => 'গোলাপি';

  @override
  String get entryColorBrown => 'বাদামি';

  @override
  String get entryColorGray => 'ধূসর';

  @override
  String get settingsLockInBackground => 'পটভূমিতে গেলে লক করুন';

  @override
  String get settingsLockInBackgroundHint =>
      'অন্য অ্যাপে গেলে ডেটাবেস লক করুন। এই অ্যাপ থেকে খোলা সিস্টেম কার্যকলাপের ক্ষেত্রে এটি প্রযোজ্য নয়।';

  @override
  String get generatorSaveAsEntry => 'নতুন ভুক্তি হিসেবে সংরক্ষণ করুন';

  @override
  String get generatorChooseGroup => 'গন্তব্য গোষ্ঠী বাছুন';

  @override
  String get checkAllGood => 'সব ঠিক আছে';

  @override
  String get checkImprove => 'উন্নতির সুযোগ আছে';

  @override
  String get checkAttention => 'মনোযোগ দেওয়া প্রয়োজন';

  @override
  String get checkEmpty => 'পরীক্ষা করার মতো কোনো পাসওয়ার্ড নেই';

  @override
  String checkSummary(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countটি পাসওয়ার্ড পরীক্ষা করা হয়েছে',
      one: '$countটি পাসওয়ার্ড পরীক্ষা করা হয়েছে',
    );
    return '$_temp0। পরীক্ষা এই ডিভাইসে, শুধু মেমরিতে হয়েছে।';
  }

  @override
  String get checkDuplicates => 'একই পাসওয়ার্ড';

  @override
  String get checkWeak => 'দুর্বল';

  @override
  String get checkOtherProtected => 'অন্যান্য সুরক্ষিত ফিল্ড';

  @override
  String checkExclusions(String references) {
    return 'পরীক্ষার বাইরে: রিসাইকেল বিনের ভুক্তি, টেমপ্লেট, খালি ফিল্ড, TOTP ও রেফারেন্স $references।';
  }

  @override
  String checkSharedCount(int count) {
    return '$countটি ভুক্তিতে ব্যবহৃত';
  }

  @override
  String get checkVeryWeak => 'খুব দুর্বল';

  @override
  String get checkWeakLevel => 'দুর্বল';

  @override
  String get checkTooShort => 'খুব ছোট';

  @override
  String get checkDigitsOnly => 'শুধু অঙ্ক';

  @override
  String get checkLowVariety => 'বৈচিত্র্য কম বা পুনরাবৃত্তি আছে';

  @override
  String get checkCommonPattern => 'প্রচলিত বিন্যাস বা শব্দ';

  @override
  String get checkLimitedComplexity => 'জটিলতা সীমিত';

  @override
  String get checkProtectedExplanation =>
      'পরিষেবা প্রায়ই PIN, CVV ও অন্যান্য কোডের দৈর্ঘ্য বা সংখ্যাভিত্তিক বিন্যাস নির্ধারণ করে দেয়। কেবল দীর্ঘতর বা স্বতন্ত্র মান ব্যবহারের অনুমতি থাকলেই বদলান।';

  @override
  String get checkReused => 'একাধিকবার ব্যবহৃত মান';

  @override
  String get changeKeyCurrentPassword => 'বর্তমান মাস্টার পাসওয়ার্ড';

  @override
  String get changeKeyCurrentRequired => 'বর্তমান পাসওয়ার্ড দিন।';

  @override
  String get changeKeyWrongCurrentPassword => 'বর্তমান পাসওয়ার্ড ভুল।';

  @override
  String get autofillNoFillableFields =>
      'অ্যাপ বা ওয়েবসাইট যে ফিল্ড চেয়েছে এই ভুক্তিতে তার কোনো মান নেই। ব্যবহারকারীর নাম বা পাসওয়ার্ড যোগ করে আবার চেষ্টা করুন।';

  @override
  String get dialogSaveUnencryptedTitle => 'এনক্রিপশন ছাড়া সংরক্ষণ করুন';

  @override
  String get dialogRestoreVersionTitle => 'সংস্করণ ফিরিয়ে আনুন';

  @override
  String get dialogDeleteVersionTitle => 'সংস্করণ মুছুন';

  @override
  String get dialogDiscardBody =>
      'সংরক্ষণ না করে বেরোলে আপনার পরিবর্তন হারিয়ে যাবে।';

  @override
  String get dialogGroupBody => 'গোষ্ঠীর নাম ও আইকন বাছুন।';

  @override
  String get dialogLinkedDatabaseBody =>
      'যে ডেটাবেসটি যুক্ত করবেন তা বেছে তার পাসওয়ার্ড দিন।';

  @override
  String get dialogRemoteCredentialsBody =>
      'সার্ভারে সংযোগ করতে আপনার লগইন তথ্য দিন।';

  @override
  String get dialogProfileBody => 'এই বিকল্পগুলি সংরক্ষণ করতে একটি নাম বাছুন।';

  @override
  String get dialogFill => 'পূরণ করুন';

  @override
  String get dialogAdd => 'যোগ করুন';

  @override
  String get iconImportTooLarge =>
      'মূল ছবিটি 15 MB সীমার চেয়ে বড়। ছোট ফাইল বাছুন।';

  @override
  String get iconImportUnsupported =>
      'ফাইলটি রাস্টার ছবি হিসেবে পড়া যাচ্ছে না। PNG, JPEG বা WebP বাছুন।';

  @override
  String get iconImportReadError =>
      'ফাইল পড়া যায়নি। এটি অনুপলভ্য হতে পারে বা সরবরাহকারী অনুমতি না দিয়ে থাকতে পারে। আবার বাছুন।';

  @override
  String get iconImportOutputError =>
      'আইকনের PNG ফাইল তৈরি করা যায়নি (96 × 96, সর্বোচ্চ 1 MB)। অন্য ছবি দিয়ে চেষ্টা করুন।';

  @override
  String get iconCropTitle => 'আইকন ছাঁটুন';

  @override
  String get iconCropBody =>
      'বর্গাকার আইকনের ফ্রেম ঠিক করতে ছবি সরান ও জুম করুন।';

  @override
  String get iconCropConfirm => 'ছাঁটা অংশ ব্যবহার করুন';

  @override
  String get iconCropZoomIn => 'বড় করুন';

  @override
  String get iconCropZoomOut => 'ছোট করুন';

  @override
  String get generatorCombined => 'সম্মিলিত';

  @override
  String get generatorSuffix => 'এলোমেলো প্রত্যয়';

  @override
  String get generatorAdvanced => 'উন্নত বিকল্প';

  @override
  String get generatorStrengthLow => 'কম এনট্রপি';

  @override
  String get generatorStrengthMedium => 'মাঝারি এনট্রপি';

  @override
  String get generatorStrengthHigh => 'বেশি এনট্রপি';

  @override
  String get generatorProfileSimple => '১২টি অক্ষর: বর্ণ ও অঙ্ক';

  @override
  String get generatorProfileSpecial => 'প্রতীক ও বন্ধনীসহ ১২টি অক্ষর';

  @override
  String get generatorProfileLong => 'সব গোষ্ঠী থেকে ৬৪টি অক্ষর';

  @override
  String get generatorProfileWords => 'EFF তালিকা থেকে ছোট হাতের ৭টি শব্দ';

  @override
  String get generatorProfileCombined =>
      'বড় হাতের অক্ষর দিয়ে শুরু ৫টি শব্দ + ২টি অক্ষর';

  @override
  String get generatorRequiredCharacters => 'আবশ্যিক অক্ষর';

  @override
  String get generatorRequiredCharactersHint =>
      'প্রতিটি স্বতন্ত্র অক্ষর রাখা হবে, এমনকি দেখতে অন্যটির মতো হলেও।';

  @override
  String get generatorCustomSeparator => 'নিজস্ব বিভাজক';

  @override
  String get recycleBinEmpty => 'রিসাইকেল বিন খালি করুন';

  @override
  String get recycleBinEmptyDescription =>
      'রিসাইকেল বিনের সব ভুক্তি ও উপগোষ্ঠী স্থায়ীভাবে মুছে যাবে। এটি ফেরানো যাবে না।';

  @override
  String get recycleBinEmptyConfirm => 'খালি করুন';

  @override
  String get errorSaveRecovery =>
      'মূল ফাইলটি অসম্পূর্ণ বা ক্ষতিগ্রস্ত হতে পারে। বন্ধ করার আগে যাচাইকৃত এনক্রিপ্ট করা কপিটি এখনই রপ্তানি করুন। Android-এ সংরক্ষণ যাচাই না হওয়া পর্যন্ত একটি ব্যক্তিগত পুনরুদ্ধার কপি রাখা হয়।';
}
