// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Turkish (`tr`).
class AppLocalizationsTr extends AppLocalizations {
  AppLocalizationsTr([String locale = 'tr']) : super(locale);

  @override
  String get templatesEmpty =>
      'Şablon yok. + ile bir şablon oluşturun veya Ayarlar’dan varsayılan şablonları ekleyin.';

  @override
  String get generateKeyFile => 'Anahtar dosyası oluştur';

  @override
  String get errorCreateKeyFile => 'Anahtar dosyası kaydedilip doğrulanamadı.';

  @override
  String get settingsLanguage => 'Dil';

  @override
  String get settingsLanguageSystem => 'Sistem';

  @override
  String get appTitle => 'KeePassMobile';

  @override
  String get navigationHome => 'Ana sayfa';

  @override
  String get navigationGenerate => 'Üret';

  @override
  String get navigationCheck => 'Denetle';

  @override
  String get demoDatabaseSubtitle => 'Örnek veritabanı · Parola: demo1234';

  @override
  String get demoDatabasePassword => 'Örnek parola: demo1234';

  @override
  String get demoDatabaseRemoveTitle => 'Örnek veritabanını kaldır';

  @override
  String get demoDatabaseRemoveMessage =>
      'Örnek veritabanı kaldırılsın mı? Kaldırıldıktan sonra geri yüklenemez.';

  @override
  String get demoDatabaseRemoveWithRecents =>
      '“Son dosyaları hatırla” seçeneğini kapatırsanız örnek veritabanı da kaldırılır ve geri yüklenemez. Devam edilsin mi?';

  @override
  String get demoDatabaseRemoveConfirm => 'Onayla';

  @override
  String get fileSelectTitle => 'Veritabanı aç';

  @override
  String get fileSelectOpenMenu => 'Veritabanı işlemleri';

  @override
  String get fileSelectOpenFile => 'Dosya aç';

  @override
  String get fileSelectNewDatabase => 'Yeni veritabanı';

  @override
  String get fileSelectRecentFiles => 'Son dosyalar';

  @override
  String get fileSelectNoRecent =>
      'Son kullanılan dosya yok. Başlamak için bir KeePass veritabanı (.kdbx) açın.';

  @override
  String get fileSelectRemove => 'Son dosyalardan kaldır';

  @override
  String get remoteOpenTitle => 'Sunucudan aç';

  @override
  String get remoteServerType => 'Sunucu türü';

  @override
  String get remoteServerWebDav => 'WebDAV';

  @override
  String get remoteServerNextcloud => 'Nextcloud';

  @override
  String get remoteServerOwnCloud => 'ownCloud';

  @override
  String get remoteAddress => 'Adres';

  @override
  String get remoteAddressHintWebDav => 'https://server/folder/';

  @override
  String get remoteAddressHintCloud => 'https://server';

  @override
  String get remoteUserName => 'Kullanıcı adı';

  @override
  String get remotePassword => 'Parola';

  @override
  String get remoteRemember => 'Oturum açma bilgilerini hatırla';

  @override
  String get remoteRememberHint =>
      'Bilgiler cihazın güvenli depolama alanına kaydedilir. Kaydetmezseniz dosyayı her açtığınızda yeniden girmeniz gerekir.';

  @override
  String get remoteConnect => 'Bağlan';

  @override
  String get remoteUp => 'Üst klasör';

  @override
  String get remoteEmptyFolder => 'Boş klasör';

  @override
  String get remoteCancel => 'İptal';

  @override
  String get remoteSignIn => 'Oturum aç';

  @override
  String remoteCredentialsTitle(String server) {
    return '$server sunucusunda oturum aç';
  }

  @override
  String get remoteCredentialsFailed =>
      'Sunucu kullanıcı adını veya parolayı reddetti.';

  @override
  String get remoteCertificateTitle => 'Tanınmayan sertifika';

  @override
  String remoteCertificateBody(String server) {
    return 'Sistem $server sunucusunun sertifikasını tanımıyor. Yalnızca şu SHA-256 parmak izi sunucunuzunkiyle eşleşiyorsa kabul edin:';
  }

  @override
  String get remoteCertificateAccept => 'Kabul et';

  @override
  String get errorRemoteAuth =>
      'Sunucu kullanıcı adını veya parolayı reddetti.';

  @override
  String get errorRemoteUnreachable =>
      'Sunucuya ulaşılamıyor. Bağlantıyı ve adresi denetleyin.';

  @override
  String get errorRemoteNotFound => 'Dosya veya klasör sunucuda bulunamadı.';

  @override
  String errorRemoteServer(int status) {
    return 'Sunucu hata döndürdü ($status).';
  }

  @override
  String get errorRemoteInsecure =>
      'Bağlantının şifrelenmesi gerekir. https:// ile başlayan bir adres kullanın.';

  @override
  String get errorRemoteCanceled => 'Sunucuya erişim iptal edildi.';

  @override
  String get errorRemoteAddress => 'Geçersiz adres.';

  @override
  String get unlockPassword => 'Ana parola';

  @override
  String get unlockShowPassword => 'Parolayı göster';

  @override
  String get unlockHidePassword => 'Parolayı gizle';

  @override
  String get unlockKeyFile => 'Anahtar dosyası';

  @override
  String get unlockNoKeyFile => 'Anahtar dosyası yok';

  @override
  String get unlockChooseKeyFile => 'Anahtar dosyası seç';

  @override
  String get unlockRemoveKeyFile => 'Anahtar dosyasını kaldır';

  @override
  String get unlockButton => 'Kilidi aç';

  @override
  String get unlockInProgress => 'Kilit açılıyor…';

  @override
  String get errorInvalidCredentials => 'Parola veya anahtar dosyası yanlış.';

  @override
  String get errorFileCorrupted =>
      'Dosya bozuk veya bir KeePass veritabanı değil.';

  @override
  String get errorUnsupported =>
      'Veritabanı biçimi veya algoritma desteklenmiyor.';

  @override
  String get errorFileTooLarge => 'Dosya 128 MiB boyut sınırını aşıyor.';

  @override
  String get errorDatabasePayloadTooLarge =>
      'Veritabanının açılmış boyutu sınırı aşıyor.';

  @override
  String get errorDatabaseKdfTooCostly =>
      'Anahtar türetme ayarları desteklenen bellek veya işlem sınırını aşıyor.';

  @override
  String get errorKeyFileUnavailable =>
      'Anahtar dosyası okunamadı. Dosyayı yeniden seçin.';

  @override
  String get errorFileUnavailable =>
      'Veritabanı okunamadı. Dosyayı yeniden açın.';

  @override
  String get errorGeneric => 'Veritabanı açılamadı.';

  @override
  String get groupLock => 'Veritabanını kilitle';

  @override
  String get groupEmpty => 'Bu grup boş.';

  @override
  String get entryUntitled => '(başlıksız)';

  @override
  String get cancel => 'İptal';

  @override
  String get saving => 'Kaydediliyor…';

  @override
  String get searchTitle => 'Ara';

  @override
  String get searchHint => 'Kayıt ara';

  @override
  String get searchClear => 'Aramayı temizle';

  @override
  String get searchNoResults => 'Kayıt bulunamadı.';

  @override
  String get favoritesTitle => 'Sık kullanılanlar';

  @override
  String get recentPasswordsTitle => 'Son kullanılan parolalar';

  @override
  String get settingsRecentPasswordsHint =>
      'Bir alanını veya tek kullanımlık kodunu kopyaladığınız kayıtları ana sayfada gösterir.';

  @override
  String get settingsRecentPasswordLimit => 'Son kullanılan parola sayısı';

  @override
  String get favoritesEmpty => 'Sık kullanılan kayıt yok.';

  @override
  String get entryFavoriteAdd => 'Sık kullanılanlara ekle';

  @override
  String get entryFavoriteRemove => 'Sık kullanılanlardan kaldır';

  @override
  String get groupAddEntry => 'Kayıt veya grup ekle';

  @override
  String get entryTitle => 'Başlık';

  @override
  String get entryUserName => 'Kullanıcı adı';

  @override
  String get entryPassword => 'Parola';

  @override
  String get entryUrl => 'URL';

  @override
  String get entryOverrideUrl => 'URL’yi geçersiz kıl';

  @override
  String get entryNotes => 'Notlar';

  @override
  String entryCopy(String field) {
    return '$field alanını kopyala';
  }

  @override
  String get entryShow => 'Göster';

  @override
  String get entryHide => 'Gizle';

  @override
  String get entryHiddenValue => 'Gizli değer';

  @override
  String entryCopied(int seconds) {
    String _temp0 = intl.Intl.pluralLogic(
      seconds,
      locale: localeName,
      other: 'Kopyalandı. Pano $seconds saniye sonra temizlenecek.',
      one: 'Kopyalandı. Pano $seconds saniye sonra temizlenecek.',
    );
    return '$_temp0';
  }

  @override
  String get entryEdit => 'Düzenle';

  @override
  String get entryDelete => 'Sil';

  @override
  String itemsSelected(int count) {
    return '$count öğe seçildi';
  }

  @override
  String get itemsSelectAll => 'Tümünü seç';

  @override
  String get itemsSelectAllShort => 'Tümünü seç';

  @override
  String get itemsDeleteRecycle =>
      'Seçilen öğeler içerikleriyle birlikte geri dönüşüm kutusuna taşınsın mı?';

  @override
  String get itemsDeletePermanent =>
      'Seçilen öğeler içerikleriyle birlikte kalıcı olarak silinsin mi? Bu işlem geri alınamaz.';

  @override
  String get entryDeleteConfirmRecycle =>
      'Bu kayıt silinsin mi? Geri dönüşüm kutusuna taşınacak.';

  @override
  String get entryDeleteConfirmPermanent =>
      'Bu kayıt kalıcı olarak silinsin mi? Bu işlem geri alınamaz.';

  @override
  String get entryEditTitleNew => 'Yeni kayıt';

  @override
  String get entryEditTitle => 'Kaydı düzenle';

  @override
  String get entryEditSave => 'Kaydet';

  @override
  String get entryEditAddField => 'Alan ekle';

  @override
  String get entryEditFieldName => 'Alan adı';

  @override
  String get entryEditFieldValue => 'Değer';

  @override
  String get entryEditFieldProtected => 'Korumalı';

  @override
  String get entryEditRemoveField => 'Alanı kaldır';

  @override
  String get entryEditFieldNameRequired => 'Bir ad girin';

  @override
  String get entryEditFieldNameDuplicate => 'Bu ad zaten kullanılıyor';

  @override
  String get entryEditFieldNameReserved => 'Bu ad standart bir alana ayrılmış';

  @override
  String get entryEditDiscardTitle => 'Değişiklikler silinsin mi?';

  @override
  String get entryEditDiscard => 'Vazgeç';

  @override
  String get entryEditKeepEditing => 'Düzenlemeye devam et';

  @override
  String get errorSaveUnavailable =>
      'Dosyaya artık erişilemediği için değişiklikleriniz kaydedilemedi.';

  @override
  String get errorSaveFailed =>
      'Kaydetme başarısız oldu. Değişiklikleriniz kaydedilmedi.';

  @override
  String get errorSaveBusy => 'Bir kaydetme işlemi zaten sürüyor.';

  @override
  String get errorSaveLocked => 'Veritabanı kilitlendi.';

  @override
  String get entryEditGenerate => 'Parola üret';

  @override
  String get entryTotp => 'TOTP';

  @override
  String entryTotpRemaining(int seconds) {
    return '$seconds sn';
  }

  @override
  String get entryTotpInvalid => 'TOTP ayarları geçersiz.';

  @override
  String get generatorTitle => 'Parola üretici';

  @override
  String get generatorUse => 'Kullan';

  @override
  String get generatorRegenerate => 'Yeniden üret';

  @override
  String generatorEntropy(int bits) {
    return 'Entropi: $bits bit';
  }

  @override
  String get generatorInvalid =>
      'En az bir karakter türü seçin veya sözcük sayısı belirleyin.';

  @override
  String get generatorNoValue => 'Yeni parola üret';

  @override
  String get generatorProfile => 'Profil';

  @override
  String get generatorProfileCustom => 'Özel';

  @override
  String get generatorCharacters => 'Karakterler';

  @override
  String get generatorLength => 'Uzunluk';

  @override
  String get generatorUpperCase => 'Büyük harf (A-Z)';

  @override
  String get generatorLowerCase => 'Küçük harf (a-z)';

  @override
  String get generatorDigits => 'Rakam (0-9)';

  @override
  String get generatorMinus => 'Eksi (-)';

  @override
  String get generatorUnderline => 'Alt çizgi (_)';

  @override
  String get generatorSpace => 'Boşluk';

  @override
  String get generatorSpecials => 'Özel karakter';

  @override
  String get generatorSpecialsExtended => 'Ek özel karakterler';

  @override
  String generatorBrackets(String chars) {
    return 'Ayraçlar ($chars)';
  }

  @override
  String generatorExcludeLookAlike(String chars) {
    return 'Benzer görünen karakterleri dışla ($chars)';
  }

  @override
  String get generatorAtLeastOne => 'Her gruptan en az bir karakter';

  @override
  String get generatorPassphrase => 'Parola öbeği';

  @override
  String get generatorWordCount => 'Sözcük sayısı';

  @override
  String get generatorSeparator => 'Ayırıcı';

  @override
  String get generatorCaseLower => 'küçük harf';

  @override
  String get generatorCaseUpper => 'BÜYÜK HARF';

  @override
  String get generatorCasePascal => 'İlk harf büyük';

  @override
  String get settingsTitle => 'Ayarlar';

  @override
  String get settingsDatabase => 'Veritabanı';

  @override
  String get settingsSecurity => 'Güvenlik';

  @override
  String get settingsDisplay => 'Görünüm';

  @override
  String get settingsFiles => 'Dosyalar';

  @override
  String get settingsSourceCode => 'Kaynak kodu';

  @override
  String get settingsSourceCodeHost => 'GitHub';

  @override
  String get settingsPrivacyPolicy => 'Gizlilik ilkesi';

  @override
  String get settingsAbout => 'Hakkında';

  @override
  String get settingsAppVersion => 'Uygulama sürümü';

  @override
  String get settingsClipboardTimeout => 'Panoyu temizleme süresi';

  @override
  String get settingsLockTimeout => 'İşlem yapılmadığında kilitle';

  @override
  String get settingsLockNever => 'Hiçbir zaman';

  @override
  String settingsSeconds(int seconds) {
    String _temp0 = intl.Intl.pluralLogic(
      seconds,
      locale: localeName,
      other: '$seconds saniye',
      one: '$seconds saniye',
    );
    return '$_temp0';
  }

  @override
  String settingsMinutes(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes dakika',
      one: '$minutes dakika',
    );
    return '$_temp0';
  }

  @override
  String get settingsLockOnScreenOff => 'Ekran kapanınca kilitle';

  @override
  String get settingsLockOnScreenOffHint =>
      'iOS’te veritabanı yalnızca bir aygıt parolası ayarlanmışsa cihazla birlikte kilitlenir.';

  @override
  String get settingsSecureScreen => 'Ekran koruması';

  @override
  String get screenProtectionWarning =>
      'Ekran koruması uygulanamadı. Devam ederseniz ekran görüntüleri veya kayıtları veritabanınızın içeriğini gösterebilir.';

  @override
  String get screenProtectionContinue => 'Riski kabul ederek devam et';

  @override
  String get settingsSecureScreenHint =>
      'Ekran görüntülerini ve ekran kaydını engeller, son uygulamalardaki önizlemeyi gizler.';

  @override
  String get settingsOpenNotification => 'Açık veritabanı bildirimi';

  @override
  String get settingsOpenNotificationHint =>
      'Veritabanı açıkken Kilitle eylemini içeren bir bildirim gösterir.';

  @override
  String get settingsAutofill => 'Otomatik doldurma';

  @override
  String get settingsAutofillOn => 'Otomatik doldurma hizmeti KeePassMobile';

  @override
  String get settingsAutofillOff =>
      'Sistem ayarlarından KeePassMobile’ı seçmek için dokunun';

  @override
  String get autofillChooseDatabase => 'Veritabanını seç';

  @override
  String get autofillNoRecentFiles =>
      'Son kullanılan veritabanı yok. Önce KeePassMobile’da bir veritabanı açın.';

  @override
  String get autofillClose => 'Kapat';

  @override
  String get autofillPickTitle => 'Kayıt seç';

  @override
  String autofillFor(String target) {
    return 'Hedef: $target';
  }

  @override
  String get autofillMatches => 'Bu uygulama veya siteye ait kayıtlar';

  @override
  String autofillSiteInApp(String domain, String app) {
    return '$app içinde $domain';
  }

  @override
  String get autofillApproximateTitle => 'Alıcıyı doğrula';

  @override
  String autofillApproximateBody(String entry, String target) {
    return '“$entry” yalnızca ilişkili bir alan adıyla veya arama metniyle eşleşti. Bu kaydın oturum açma bilgileri $target hedefine doldurulsun mu?';
  }

  @override
  String autofillAppIdentityWarning(String entry, String app) {
    return '“$entry” kaydı $app ile ilişkili. Oturum açma bilgilerini doldurmadan önce cihazdaki bu uygulamayı tanıdığınızı doğrulayın.';
  }

  @override
  String get autofillFillAndRememberApp => 'Hatırla';

  @override
  String get autofillSaveAndRememberApp =>
      'Kayıt oluştur ve uygulamayı hatırla';

  @override
  String get autofillRememberAppSignature =>
      '“Hatırla” seçilirse bilgiler şimdi doldurulur ve uygulamanın imza sertifikası sonraki kullanımlar için bu cihazda saklanır.';

  @override
  String get autofillNoMatches =>
      'Eşleşen kayıt yok. Aşağıdan veritabanında arayın.';

  @override
  String get autofillSearchAll => 'Veritabanında ara';

  @override
  String get autofillSearchHint => 'Ara';

  @override
  String autofillDomainWarning(String app, String domain) {
    return '$app uygulaması $domain sitesini gösterdiğini bildiriyor. Başka bir uygulama, sitenin oturum açma bilgilerini almak için aynı iddiada bulunabilir. Sitenin kayıtlarını yalnızca uygulamaya güveniyorsanız kullanın.';
  }

  @override
  String get autofillUseDomainOnce => 'Siteyi bu kez kullan';

  @override
  String get autofillUseDomainAlways => 'Bu uygulamada siteyi her zaman kullan';

  @override
  String get autofillRememberTitle => 'Kayıt hatırlansın mı?';

  @override
  String autofillRememberBody(String target, String entry, String field) {
    return '“$entry” ile doldurulur ve $target ile ilişkisi hatırlanır. Kayda $field alanı eklenir ve veritabanı kaydedilir.';
  }

  @override
  String get autofillFillOnly => 'Yalnızca bu kez';

  @override
  String get autofillFillAndRemember => 'Hatırla';

  @override
  String get openNotificationChannel => 'Açık veritabanı';

  @override
  String get openNotificationText => 'Veritabanı açık';

  @override
  String get openNotificationLock => 'Kilitle';

  @override
  String get settingsMaskPassword => 'Parolaları gizle';

  @override
  String get settingsMaskTotp => 'TOTP kodlarını gizle';

  @override
  String get settingsShowGroupNameInSearch =>
      'Arama sonuçlarında grup adını göster';

  @override
  String get settingsShowGroupInEntry => 'Kayıt ayrıntılarında grubu göster';

  @override
  String get settingsListTextSize => 'Liste yazı boyutu';

  @override
  String get settingsSizeSmall => 'Küçük';

  @override
  String get settingsSizeMedium => 'Orta';

  @override
  String get settingsSizeLarge => 'Büyük';

  @override
  String get entryGroup => 'Grup';

  @override
  String get entryCreated => 'Oluşturulma tarihi';

  @override
  String get entryModified => 'Son değişiklik';

  @override
  String get settingsShowUserName => 'Listelerde kullanıcı adını göster';

  @override
  String get settingsTheme => 'Tema';

  @override
  String get settingsThemeSystem => 'Sistem';

  @override
  String get settingsThemeLight => 'Açık';

  @override
  String get settingsThemeDark => 'Koyu';

  @override
  String get settingsRememberRecentFiles => 'Son dosyaları hatırla';

  @override
  String get settingsRememberKeyFile => 'Anahtar dosyasını hatırla';

  @override
  String get createDatabaseTitle => 'Yeni veritabanı';

  @override
  String get createDatabaseConfirm => 'Parolayı doğrula';

  @override
  String get createDatabaseButton => 'Veritabanı oluştur';

  @override
  String get createDatabaseInProgress => 'Oluşturuluyor…';

  @override
  String get createDatabaseKeyRequired =>
      'Bir parola girin veya anahtar dosyası seçin.';

  @override
  String get createDatabaseMismatch => 'Parolalar eşleşmiyor.';

  @override
  String get createDatabaseInfo =>
      'Veritabanı KDBX 4, AES-256 ve Argon2id (64 MiB) kullanır. Sonraki adımda kayıt konumunu seçin.';

  @override
  String get errorCreateFailed =>
      'Veritabanı oluşturulamadı. Hiçbir dosya açılmadı.';

  @override
  String get groupMore => 'Diğer işlemler';

  @override
  String get groupSort => 'Sırala';

  @override
  String get groupSortAscending => 'Ad: A–Z';

  @override
  String get groupSortDescending => 'Ad: Z–A';

  @override
  String get groupSortDatabase => 'Veritabanı sırası';

  @override
  String get groupSortModification => 'Son değişiklik: yeniden eskiye';

  @override
  String get groupSortCreation => 'Oluşturulma: eskiden yeniye';

  @override
  String get dbSettingsTitle => 'Veritabanı ayarları';

  @override
  String get dbSettingsTemplatesGroup => 'Kayıt şablonları grubu';

  @override
  String get dbSettingsTemplatesNone => 'Yok';

  @override
  String get dbSettingsName => 'Veritabanı adı';

  @override
  String get dbSettingsRootGroupName => 'Kök grup adı';

  @override
  String get dbSettingsDefaultUserName => 'Varsayılan kullanıcı adı';

  @override
  String get dbSettingsRecycleBin => 'Geri dönüşüm kutusu';

  @override
  String get dbSettingsHistoryMaxItems => 'Kayıt başına saklanan sürüm sayısı';

  @override
  String get dbSettingsHistoryMaxSize =>
      'Kayıt başına geçmiş boyutu sınırı (MiB)';

  @override
  String get dbSettingsEmptyUnlimited => 'Boş bırakırsanız sınırsız';

  @override
  String dbSettingsEncryption(int version) {
    return 'Şifreleme (KDBX $version)';
  }

  @override
  String get dbSettingsCipher => 'Şifreleme algoritması';

  @override
  String get dbSettingsKdf => 'Anahtar türetme';

  @override
  String get dbSettingsRounds => 'Dönüşüm turu sayısı';

  @override
  String get dbSettingsMemory => 'Bellek (MiB)';

  @override
  String get dbSettingsIterations => 'Yineleme sayısı';

  @override
  String get dbSettingsParallelism => 'Paralellik (iş parçacığı)';

  @override
  String get dbSettingsMeasure => 'Açılma süresini ölç';

  @override
  String dbSettingsMeasured(String seconds) {
    return 'Bu cihazda açılması yaklaşık $seconds saniye sürer.';
  }

  @override
  String dbSettingsRange(int min, int max) {
    return '$min ile $max arasında bir değer girin.';
  }

  @override
  String get dbSettingsSaved => 'Veritabanı ayarları kaydedildi.';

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
  String get changeKeyTitle => 'Ana anahtarı değiştir';

  @override
  String get changeKeyNewPassword => 'Yeni ana parola';

  @override
  String get changeKeyButton => 'Anahtarı değiştir';

  @override
  String get changeKeyInProgress => 'Anahtar değiştiriliyor…';

  @override
  String get changeKeyInfo =>
      'Değişiklikten sonra veritabanı yalnızca yeni anahtarla açılır.';

  @override
  String get changeKeyDone => 'Ana anahtar değiştirildi.';

  @override
  String get exportTitle => 'Bir kopya dışa aktar';

  @override
  String exportDone(String name) {
    return 'Şifreli kopya dışa aktarıldı: $name';
  }

  @override
  String get entryEditTotpSetup => 'TOTP ayarla';

  @override
  String get entryEditTotpUri => 'otpauth:// URI’si';

  @override
  String get entryEditTotpHint =>
      'Hizmetin sağladığı otpauth:// adresini yapıştırın (genellikle QR kodunun yanındadır). Kaydın TOTP ayarları bununla değiştirilir.';

  @override
  String get entryEditTotpInvalid => 'Geçersiz otpauth:// URI’si.';

  @override
  String get entryEditTotpApply => 'Uygula';

  @override
  String get generatorSaveProfile => 'Profil olarak kaydet';

  @override
  String get generatorRemoveProfile => 'Profili kaldır';

  @override
  String get generatorProfileName => 'Profil adı';

  @override
  String get generatorProfileReserved => 'Bu ad yerleşik bir profile ait.';

  @override
  String get fileSelectNotPersistent =>
      'Bu dosyaya yalnızca uygulama açıkken erişilebilir. Daha sonra dosyayı yeniden seçmeniz gerekecek.';

  @override
  String get deviceBlockedTitle => 'Cihaz güvenli değil';

  @override
  String get deviceBlockedBody =>
      'KeePassMobile, root erişimi açılmış, jailbreak yapılmış veya güvensiz biçimde yapılandırılmış cihazlarda kullanılamaz. Veritabanlarınızı korumak için uygulama kilitli kalır.';

  @override
  String get entryIcon => 'Simge';

  @override
  String get entryEditChooseIcon => 'Simge seç';

  @override
  String entryEditIconNumber(int number) {
    return 'Simge $number';
  }

  @override
  String get entryExpires => 'Süre sonu var';

  @override
  String entryExpiresOn(String date) {
    return 'Süre sonu: $date';
  }

  @override
  String entryExpiredOn(String date) {
    return '$date tarihinde süresi doldu';
  }

  @override
  String get entryEditExpiryDate => 'Son geçerlilik tarihi';

  @override
  String get entryTags => 'Etiketler';

  @override
  String get entryEditTagsHint => 'Virgül veya noktalı virgülle ayırın';

  @override
  String get entryHistory => 'Geçmiş';

  @override
  String entryHistoryVersion(String date) {
    return '$date tarihli sürüm';
  }

  @override
  String entryHistoryReadOnly(String version) {
    return '$version, salt okunur.';
  }

  @override
  String get entryHistoryRestore => 'Geri yükle';

  @override
  String get entryHistoryDelete => 'Sürümü sil';

  @override
  String get entryHistoryRestoreConfirm =>
      'Bu sürüm geri yüklensin mi? Geçerli sürüm geçmişte saklanacak.';

  @override
  String get entryHistoryDeleteConfirm =>
      'Bu sürüm geçmişten silinsin mi? Bu işlem geri alınamaz.';

  @override
  String get entryHistoryUndated => 'Tarihsiz sürüm';

  @override
  String get close => 'Kapat';

  @override
  String get entryAttachments => 'Ekler';

  @override
  String get entryEditAttachmentAdd => 'Ek ekle';

  @override
  String get entryEditAttachmentRemove => 'Eki kaldır';

  @override
  String get entryEditAttachmentUnreadable => 'Seçilen dosya okunamadı.';

  @override
  String entryEditAttachmentTooLarge(String size) {
    return 'Dosya, $size boyut sınırını aşıyor.';
  }

  @override
  String get entryEditAttachmentExistsTitle => 'Ek zaten var';

  @override
  String entryEditAttachmentExists(String name) {
    return 'Bu kayıtta zaten “$name” adlı bir ek var. Değiştirilsin mi, yoksa ikisi de mi tutulsun?';
  }

  @override
  String get entryEditAttachmentReplace => 'Değiştir';

  @override
  String get entryEditAttachmentRename => 'İkisini de tut';

  @override
  String get entryAttachmentNoPreview => 'Bu dosya türü için önizleme yok.';

  @override
  String entryAttachmentSave(String name) {
    return '$name dosyasını kaydet';
  }

  @override
  String entryAttachmentSaveWarning(String name) {
    return '“$name” veritabanının şifreleme koruması olmadan kaydedilecek. Dosyaya erişebilen herkes içeriğini okuyabilir. Devam edilsin mi?';
  }

  @override
  String get entryAttachmentSaveConfirm => 'Kaydet';

  @override
  String entryAttachmentSaved(String name) {
    return 'Ek kaydedildi: $name';
  }

  @override
  String get entryAttachmentSaveFailed => 'Ek kaydedilemedi.';

  @override
  String get entryUrlOpen => 'Tarayıcıda aç';

  @override
  String get entryUrlNotSupported =>
      'Yalnızca http ve https adresleri açılabilir.';

  @override
  String get entryUrlNoApp => 'Bu adresi açabilecek uygulama yok.';

  @override
  String get unlockBiometric => 'Biyometriyle kilidi aç';

  @override
  String get biometricPromptTitle => 'Veritabanının kilidini aç';

  @override
  String get biometricPromptCancel => 'Parola kullan';

  @override
  String get biometricEnableTitle => 'Biyometrik kilit açmayı etkinleştir';

  @override
  String get biometricUpdateTitle => 'Biyometrik kilit açmayı güncelle';

  @override
  String get errorBiometricUnavailable =>
      'Biyometri kullanılamıyor. Cihaza parmak izi veya yüz kaydedin ve ekran kilidi ayarlayın.';

  @override
  String get errorBiometricFailed =>
      'Biyometrik kilit açma başarısız oldu. Parolayı kullanın.';

  @override
  String get errorBiometricInvalidated =>
      'Cihazdaki biyometrik bilgiler değiştiği için biyometrik kilit açma kapatıldı. Parolayla kilidi açıp veritabanı ayarlarından yeniden etkinleştirin.';

  @override
  String get errorBiometricStale =>
      'Veritabanı başka bir yerde değiştirildi veya anahtarı değişti. Parolayla kilidi açtığınızda biyometrik kilit açma güncellenir.';

  @override
  String get dbSettingsBiometric => 'Biyometrik kilit açma';

  @override
  String get dbSettingsBiometricInfo =>
      'Bu veritabanını parmak izinizle veya yüzünüzle açın. Cihazda yalnızca türetilen anahtar biyometrik koruma altında tutulur.';

  @override
  String get dbSettingsKdfLocked =>
      'Biyometrik kilit açma etkinken anahtar türetme ayarları sabittir. Değiştirmek için bu özelliği kapatın, veritabanını kilitleyin ve parolayla yeniden açın.';

  @override
  String get errorSaveKdfLocked =>
      'Bu oturumda anahtar türetme ayarları değiştirilemez. Veritabanını parolayla açın.';

  @override
  String get changeKeyDoneBiometricOff =>
      'Ana anahtar değiştirildi. Biyometrik kilit açma kapatıldı. Veritabanı ayarlarından yeniden açabilirsiniz.';

  @override
  String get biometricOfferTitle => 'Biyometrik kilit açma';

  @override
  String get biometricOfferBody =>
      'Bu veritabanını parmak izinizle veya yüzünüzle açmak ister misiniz? Türetilen anahtar bu cihazda kalır ve biyometriyle korunur. Bu veritabanı için tekrar sorulmasını istemiyorsanız “Bir daha sorma”yı seçin. Özelliği Ayarlar → Veritabanı ayarları bölümünden açabilirsiniz.';

  @override
  String get biometricOfferEnable => 'Etkinleştir';

  @override
  String get biometricOfferNever => 'Bir daha sorma';

  @override
  String get biometricOfferEnabled => 'Biyometrik kilit açma etkinleştirildi.';

  @override
  String get externalChangeTitle => 'Dosya başka yerde değiştirildi';

  @override
  String externalChangeBody(String name) {
    return '“$name” açıldıktan sonra başka bir uygulama veya cihaz tarafından değiştirildi. “Eşitle” iki sürümü birleştirir. “Üzerine yaz” geçerli sürümü kullanır ve diğer değişiklikler kaybolur.';
  }

  @override
  String get externalChangeSynchronize => 'Eşitle';

  @override
  String get externalChangeOverwrite => 'Üzerine yaz';

  @override
  String get externalChangeCancel => 'İptal';

  @override
  String get errorSaveExternalCanceled =>
      'Dosya başka yerde değiştiği için kaydetme iptal edildi. Değişiklikleriniz kaydedilmedi.';

  @override
  String get errorSyncKeyMismatch =>
      'Başka yerde değişen dosyanın ana anahtarı farklı. Eşitlenemedi ve hiçbir şey yazılmadı.';

  @override
  String get errorSyncNeedsPassword =>
      'Parola olmadan eşitlenemez. Veritabanını kilitleyip ana parolayla yeniden açın. Hiçbir şey yazılmadı.';

  @override
  String get errorSyncDifferentDatabase =>
      'Dosya başka bir veritabanıyla değiştirildiği için eşitlenemedi. Hiçbir şey yazılmadı.';

  @override
  String get syncNow => 'Şimdi eşitle';

  @override
  String get syncInProgress => 'Eşitleniyor…';

  @override
  String get syncUnchanged => 'Dosya değişmedi. Eşitlenecek bir şey yok.';

  @override
  String get syncDone =>
      'Başka yerde yapılan değişiklikler veritabanıyla eşitlendi.';

  @override
  String get remoteServerSftp => 'SFTP';

  @override
  String get remoteAddressHintSftp => 'sftp://server:22/folder/';

  @override
  String get sshUseKey => 'SSH özel anahtarı kullan';

  @override
  String get sshPrivateKey => 'OpenSSH özel anahtarı';

  @override
  String get sshChooseKey => 'Özel anahtar dosyası seç';

  @override
  String get sshPassphrase => 'Özel anahtar parola öbeği';

  @override
  String get sshHostTitle => 'SSH sunucusunu doğrula';

  @override
  String sshHostBody(String server) {
    return '$server sunucusuna ilk bağlantınız. Kabul etmeden önce bu parmak izini sunucu yöneticisinin verdiği parmak iziyle karşılaştırın.';
  }

  @override
  String get errorSshHostChanged =>
      'Sunucunun SSH anahtarı değiştiği için bağlantı engellendi. Sunucunun kimliğini yöneticisinden doğrulayın.';

  @override
  String get errorSshKey => 'Özel anahtar geçersiz veya parola öbeği yanlış.';

  @override
  String get errorSftp =>
      'SFTP işlemi başarısız oldu. İzinleri ve sunucunun yeniden adlandırmayı desteklediğini denetleyin.';

  @override
  String get errorRemoteConflict =>
      'Kaydetme sırasında sunucudaki dosya değişti. Sunucuya hiçbir şey yazılmadı. Eşitleyip yeniden deneyin.';

  @override
  String get settingsRemoteCache => 'Uzak veritabanlarının yerel önbelleği';

  @override
  String get settingsRemoteCacheHint =>
      'Yedeklemelere dahil edilmeyen şifreli bir KDBX kopyası tutar. Kapatmak, yüklenmeyi bekleyen değişiklikleri silmez.';

  @override
  String get settingsRemoteCacheClear => 'Eşitlenmiş yerel kopyaları sil';

  @override
  String get settingsRemoteCacheClearConfirm =>
      'Yüklenmeyi bekleyen değişiklikler saklanır. Yerel kopyaların yeniden oluşturulması için sunucu bağlantısı gerekir.';

  @override
  String get settingsRemoteCacheClearDone =>
      'Eşitlenmiş kopyaların temizliği tamamlandı.';

  @override
  String get settingsRemoteCacheClearIncomplete =>
      'Bazı kopyalar doğrulanamadı veya temizleme sırasında değişti.';

  @override
  String get cacheOffline => 'Çevrimdışı: şifreli yerel kopya kullanılıyor.';

  @override
  String get cachePending =>
      'Değişiklikler bu cihaza kaydedildi, sunucuya yüklenmeyi bekliyor.';

  @override
  String get cacheUnavailable =>
      'Yerel önbellek kullanılamıyor. Çevrimdışı bir kopya olmayabilir.';

  @override
  String get cacheChanged =>
      'Yerel kopya başka bir oturumda değişti. Eşitlemeden önce veritabanını yeniden açın. Hiçbir kopyanın üzerine yazılmadı.';

  @override
  String get unlockFromCache => 'Sunucuya bağlanmadan yerel kopyayı aç';

  @override
  String get cacheSyncFailed => 'Eşitleme başarısız oldu. Yerel kopya korundu.';

  @override
  String get unlockChooseAgain => 'Dosyayı yeniden seç';

  @override
  String get groupCreate => 'Yeni grup';

  @override
  String get groupEdit => 'Grubu düzenle';

  @override
  String get iconImport => 'Görsel içe aktar';

  @override
  String get iconCustom => 'Özel simge';

  @override
  String get databasesClose => 'Veritabanını kapat';

  @override
  String get databasesMove => 'Başka veritabanına taşı';

  @override
  String get databasesMoveIncomplete =>
      'Kopya kaydedildi ancak aslı kaldırılamadı.';

  @override
  String get databasesCopy => 'Başka veritabanına kopyala';

  @override
  String get linkedDatabaseFailure =>
      'Bağlantılı veritabanı açılamadı. Sunucudaysa önce elle açıp oturum açma bilgilerini kaydedin.';

  @override
  String get linkedDatabaseAdd => 'Bağlantılı veritabanı ekle';

  @override
  String get linkedDatabaseAddHint =>
      'Açık başka bir veritabanını bağlar ve bununla birlikte kilidinin otomatik olarak açılmasını sağlar.';

  @override
  String get linkedDatabasePassword =>
      'Bağlantılı veritabanının parolası (bu veritabanında saklanır)';

  @override
  String get linkedDatabaseDeviceWarning =>
      'Bu bağlantı cihaza özgü kurallar içeriyor. İzin verirseniz bu cihazda etkinleştirilir.';

  @override
  String get linkedDatabaseTitle => 'Bağlantılı veritabanı açılsın mı?';

  @override
  String linkedDatabaseBody(String database, String keyFile) {
    return '$database için erişime izin verilsin mi? Anahtar dosyası: $keyFile. Onayınız bu bağlantı için hatırlanır.';
  }

  @override
  String get linkedDatabaseAllow => 'İzin ver';

  @override
  String get databasesTitle => 'Açık veritabanları';

  @override
  String get databasesOpenAnother => 'Başka veritabanı aç';

  @override
  String get searchGoToGroup => 'Gruba git';

  @override
  String get groupName => 'Grup adı';

  @override
  String get groupNameRequired => 'Bir grup adı girin.';

  @override
  String get groupDelete => 'Grubu sil';

  @override
  String get groupDeleteToBin =>
      'Bu grup ve tüm içeriği geri dönüşüm kutusuna taşınsın mı?';

  @override
  String get groupDeletePermanent =>
      'Bu grup ve tüm içeriği kalıcı olarak silinsin mi? Bu işlem geri alınamaz.';

  @override
  String get itemMoveTitle => 'Taşı';

  @override
  String get itemNoDestination => 'Kullanılabilir hedef grup yok.';

  @override
  String get itemRestore => 'Geri yükle';

  @override
  String get itemDuplicate => 'Çoğalt';

  @override
  String get itemDuplicateSuffix => 'kopya';

  @override
  String get errorItemOperation =>
      'Öğe veya hedef grup için bu işleme izin verilmiyor.';

  @override
  String get errorFieldReference => 'Alan başvurusu çözümlenemedi.';

  @override
  String get searchOptions => 'Arama seçenekleri';

  @override
  String get searchFieldTitle => 'Başlık';

  @override
  String get searchFieldUserName => 'Kullanıcı adı';

  @override
  String get searchFieldUrl => 'URL';

  @override
  String get searchFieldPassword => 'Parola';

  @override
  String get searchFieldNotes => 'Notlar';

  @override
  String get searchFieldOther => 'Diğer alanlar';

  @override
  String get searchFieldTags => 'Etiketler';

  @override
  String get searchFieldGroup => 'Grup adı';

  @override
  String get searchCaseSensitive => 'Büyük/küçük harfe duyarlı';

  @override
  String get searchExcludeExpired => 'Süresi dolan kayıtları dışla';

  @override
  String get searchRegex => 'Düzenli ifade';

  @override
  String get searchRegexError =>
      'İfade geçersiz veya arama zaman aşımına uğradı.';

  @override
  String get searchRegexSubmit => 'İfadeyi çalıştırmak için aramayı başlatın.';

  @override
  String get autofillSaveTitle => 'Oturum açma bilgilerini kaydet';

  @override
  String get autofillSaveDescription =>
      'Bu bilgileri gözden geçirip yeni bir kayıt oluşturun.';

  @override
  String get autofillSaveTarget => 'Web sitesi veya uygulama';

  @override
  String get autofillSaveUser => 'Kullanıcı adı';

  @override
  String get autofillSaveDatabase => 'Veritabanı';

  @override
  String get autofillSavePassword => 'Parola';

  @override
  String get autofillSaveConfirm => 'Kayıt oluştur';

  @override
  String get autofillSaveRetry =>
      'Yeniden denemek için bu ekranı kapatıp oturum açma formunu tekrar gönderin.';

  @override
  String get groupAddTitle => 'Ekle';

  @override
  String get templatesInstall => 'Varsayılan şablonları ekle';

  @override
  String get templatesInstallHint =>
      'Kartlar, Wi-Fi ve kimlik belgeleri için hazır örnekler içeren bir Şablonlar grubu oluşturur.';

  @override
  String get templateShowAllFields => 'Tüm alanları göster';

  @override
  String get templatesInstallConfirm =>
      'Eksik varsayılan şablonlar veritabanına eklensin mi?';

  @override
  String get templatesInstallSuccess => 'Varsayılan şablonlar kullanıma hazır.';

  @override
  String get templateGroup => 'Şablonlar';

  @override
  String get templateIdCard => 'Kimlik kartı';

  @override
  String get templateWlan => 'Kablosuz ağ';

  @override
  String get templateNote => 'Güvenli not';

  @override
  String get templateCreditCard => 'Kredi kartı';

  @override
  String get templateMembership => 'Üyelik';

  @override
  String get templateNumber => 'Numara';

  @override
  String get templateName => 'Ad';

  @override
  String get templatePlace => 'Verildiği yer';

  @override
  String get templateIssueDate => 'Veriliş tarihi';

  @override
  String get templateHolder => 'Kart sahibi';

  @override
  String get entryTemplateEmpty => 'Yeni kayıt';

  @override
  String get entryMoreTemplates => 'Diğer şablonlar...';

  @override
  String get settingsExpireTan => 'Açılan TAN kayıtlarının süresini sonlandır';

  @override
  String get settingsExpireTanHint =>
      'Ayrıntıları açılan TAN’ı kullanılmış olarak işaretler.';

  @override
  String get entryEditTotpScan => 'QR kodu tara';

  @override
  String get entryEditTotpScanError =>
      'Kamera kullanılamıyor. İzinleri denetleyip yeniden deneyin.';

  @override
  String get entryColor => 'Renk';

  @override
  String get entryColorNone => 'Yok';

  @override
  String entryColorIndicator(String color) {
    return 'Renk: $color';
  }

  @override
  String get entryColorRed => 'Kırmızı';

  @override
  String get entryColorOrange => 'Turuncu';

  @override
  String get entryColorYellow => 'Sarı';

  @override
  String get entryColorGreen => 'Yeşil';

  @override
  String get entryColorTeal => 'Turkuaz';

  @override
  String get entryColorBlue => 'Mavi';

  @override
  String get entryColorPurple => 'Mor';

  @override
  String get entryColorPink => 'Pembe';

  @override
  String get entryColorBrown => 'Kahverengi';

  @override
  String get entryColorGray => 'Gri';

  @override
  String get settingsLockInBackground => 'Arka planda kilitle';

  @override
  String get settingsLockInBackgroundHint =>
      'Başka bir uygulamaya geçildiğinde veritabanı kilitlenir. Uygulamanın açtığı sistem ekranları buna dahil değildir.';

  @override
  String get generatorSaveAsEntry => 'Yeni kayıt olarak kaydet';

  @override
  String get generatorChooseGroup => 'Hedef grubu seç';

  @override
  String get checkAllGood => 'Sorun bulunmadı';

  @override
  String get checkImprove => 'İyileştirilebilir';

  @override
  String get checkAttention => 'Dikkat gerekiyor';

  @override
  String get checkEmpty => 'İncelenecek parola yok';

  @override
  String checkSummary(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count parola incelendi.',
      one: '$count parola incelendi.',
    );
    return '$_temp0 Denetim bu cihazda, yalnızca bellekte yapıldı.';
  }

  @override
  String get checkDuplicates => 'Yinelenenler';

  @override
  String get checkWeak => 'Zayıf parolalar';

  @override
  String get checkOtherProtected => 'Diğer korumalı alanlar';

  @override
  String checkExclusions(String references) {
    return 'Geri dönüşüm kutusundaki kayıtlar, şablonlar, boş alanlar, TOTP ve $references başvuruları hariç tutuldu.';
  }

  @override
  String checkSharedCount(int count) {
    return '$count kayıtta ortak';
  }

  @override
  String get checkVeryWeak => 'Çok zayıf';

  @override
  String get checkWeakLevel => 'Zayıf';

  @override
  String get checkTooShort => 'Çok kısa';

  @override
  String get checkDigitsOnly => 'Yalnızca rakam';

  @override
  String get checkLowVariety => 'Çeşitlilik az veya tekrar var';

  @override
  String get checkCommonPattern => 'Yaygın kalıp veya sözcük';

  @override
  String get checkLimitedComplexity => 'Karmaşıklık düşük';

  @override
  String get checkProtectedExplanation =>
      'PIN, CVV ve ikincil kodların uzunluğunu veya sayısal biçimini çoğu zaman hizmet belirler. Bunları yalnızca daha uzun veya benzersiz değerlere izin veriliyorsa değiştirin.';

  @override
  String get checkReused => 'Yeniden kullanılan değer';

  @override
  String get changeKeyCurrentPassword => 'Geçerli ana parola';

  @override
  String get changeKeyCurrentRequired => 'Geçerli parolayı girin.';

  @override
  String get changeKeyWrongCurrentPassword => 'Geçerli parola yanlış.';

  @override
  String get autofillNoFillableFields =>
      'Bu kayıtta uygulama veya sitenin istediği alanlar için değer yok. Bir kullanıcı adı veya parola ekleyip yeniden deneyin.';

  @override
  String get dialogSaveUnencryptedTitle => 'Şifrelemeden kaydet';

  @override
  String get dialogRestoreVersionTitle => 'Sürümü geri yükle';

  @override
  String get dialogDeleteVersionTitle => 'Sürümü sil';

  @override
  String get dialogDiscardBody =>
      'Kaydetmeden çıkarsanız değişiklikleriniz kaybolur.';

  @override
  String get dialogGroupBody => 'Grup adını ve simgesini seçin.';

  @override
  String get dialogLinkedDatabaseBody =>
      'Bağlanacak veritabanını seçip parolasını girin.';

  @override
  String get dialogRemoteCredentialsBody =>
      'Sunucuya bağlanmak için oturum açma bilgilerinizi girin.';

  @override
  String get dialogProfileBody => 'Bu seçenekleri kaydetmek için bir ad seçin.';

  @override
  String get dialogFill => 'Doldur';

  @override
  String get dialogAdd => 'Ekle';

  @override
  String get iconImportTooLarge =>
      'Kaynak görsel 15 MB sınırını aşıyor. Daha küçük bir dosya seçin.';

  @override
  String get iconImportUnsupported =>
      'Bu dosya bir raster görsel olarak çözülemiyor. PNG, JPEG veya WebP seçin.';

  @override
  String get iconImportReadError =>
      'Dosya okunamadı. Kullanılamıyor olabilir veya sağlayıcı erişimi reddetmiş olabilir. Yeniden seçin.';

  @override
  String get iconImportOutputError =>
      'Simge PNG’si oluşturulamadı (96 × 96, en fazla 1 MB). Başka bir görsel deneyin.';

  @override
  String get iconCropTitle => 'Simgeyi kırp';

  @override
  String get iconCropBody =>
      'Kare bir simge elde etmek için görseli taşıyıp yakınlaştırın veya uzaklaştırın.';

  @override
  String get iconCropConfirm => 'Kırpılan alanı kullan';

  @override
  String get iconCropZoomIn => 'Yakınlaştır';

  @override
  String get iconCropZoomOut => 'Uzaklaştır';

  @override
  String get generatorCombined => 'Birleşik';

  @override
  String get generatorSuffix => 'Rastgele son ek';

  @override
  String get generatorAdvanced => 'Gelişmiş seçenekler';

  @override
  String get generatorStrengthLow => 'Düşük entropi';

  @override
  String get generatorStrengthMedium => 'Orta entropi';

  @override
  String get generatorStrengthHigh => 'Yüksek entropi';

  @override
  String get generatorProfileSimple => '12 karakter: harf ve rakam';

  @override
  String get generatorProfileSpecial => 'Simgeler ve ayraçlarla 12 karakter';

  @override
  String get generatorProfileLong => 'Tüm gruplardan 64 karakter';

  @override
  String get generatorProfileWords => '7 küçük harfli EFF sözcüğü';

  @override
  String get generatorProfileCombined =>
      'İlk harfi büyük 5 sözcük + 2 karakter';

  @override
  String get generatorRequiredCharacters => 'Zorunlu karakterler';

  @override
  String get generatorRequiredCharactersHint =>
      'Benzer görünseler de her farklı karakter kullanılır.';

  @override
  String get generatorCustomSeparator => 'Özel ayırıcı';

  @override
  String get recycleBinEmpty => 'Geri dönüşüm kutusunu boşalt';

  @override
  String get recycleBinEmptyDescription =>
      'Geri dönüşüm kutusundaki tüm kayıtlar ve alt gruplar kalıcı olarak silinecek. Bu işlem geri alınamaz.';

  @override
  String get recycleBinEmptyConfirm => 'Boşalt';

  @override
  String get errorSaveRecovery =>
      'Asıl dosya eksik veya hasarlı olabilir. Kapatmadan önce doğrulanmış şifreli kopyayı şimdi dışa aktarın. Android’de özel kurtarma kopyası, bir kayıt doğrulanana kadar saklanır.';
}
