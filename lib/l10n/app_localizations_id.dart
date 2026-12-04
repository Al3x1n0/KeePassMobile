// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Indonesian (`id`).
class AppLocalizationsId extends AppLocalizations {
  AppLocalizationsId([String locale = 'id']) : super(locale);

  @override
  String get templatesEmpty =>
      'Belum ada templat. Buat dengan tombol + atau tambahkan templat bawaan dari Pengaturan.';

  @override
  String get generateKeyFile => 'Buat berkas kunci';

  @override
  String get errorCreateKeyFile =>
      'Berkas kunci gagal disimpan dan diverifikasi.';

  @override
  String get settingsLanguage => 'Bahasa';

  @override
  String get settingsLanguageSystem => 'Sistem';

  @override
  String get appTitle => 'KeePassMobile';

  @override
  String get navigationHome => 'Beranda';

  @override
  String get navigationGenerate => 'Buat';

  @override
  String get navigationCheck => 'Periksa';

  @override
  String get demoDatabaseSubtitle => 'Basis data contoh · Kata sandi: demo1234';

  @override
  String get demoDatabasePassword => 'Kata sandi contoh: demo1234';

  @override
  String get demoDatabaseRemoveTitle => 'Hapus basis data contoh';

  @override
  String get demoDatabaseRemoveMessage =>
      'Hapus basis data contoh? Setelah dihapus, basis data ini tidak dapat dipulihkan.';

  @override
  String get demoDatabaseRemoveWithRecents =>
      'Menonaktifkan “Ingat berkas terbaru” juga akan menghapus basis data contoh secara permanen. Lanjutkan?';

  @override
  String get demoDatabaseRemoveConfirm => 'Konfirmasi';

  @override
  String get fileSelectTitle => 'Buka basis data';

  @override
  String get fileSelectOpenMenu => 'Tindakan basis data';

  @override
  String get fileSelectOpenFile => 'Buka berkas';

  @override
  String get fileSelectNewDatabase => 'Basis data baru';

  @override
  String get fileSelectRecentFiles => 'Berkas terbaru';

  @override
  String get fileSelectNoRecent =>
      'Belum ada berkas terbaru. Buka basis data KeePass (.kdbx) untuk memulai.';

  @override
  String get fileSelectRemove => 'Hapus dari berkas terbaru';

  @override
  String get remoteOpenTitle => 'Buka dari server';

  @override
  String get remoteServerType => 'Jenis server';

  @override
  String get remoteServerWebDav => 'WebDAV';

  @override
  String get remoteServerNextcloud => 'Nextcloud';

  @override
  String get remoteServerOwnCloud => 'ownCloud';

  @override
  String get remoteAddress => 'Alamat';

  @override
  String get remoteAddressHintWebDav => 'https://server/folder/';

  @override
  String get remoteAddressHintCloud => 'https://server';

  @override
  String get remoteUserName => 'Nama pengguna';

  @override
  String get remotePassword => 'Kata sandi';

  @override
  String get remoteRemember => 'Ingat kredensial';

  @override
  String get remoteRememberHint =>
      'Kredensial disimpan di penyimpanan aman perangkat. Jika tidak disimpan, Anda harus memasukkannya setiap kali membuka berkas.';

  @override
  String get remoteConnect => 'Hubungkan';

  @override
  String get remoteUp => 'Folder induk';

  @override
  String get remoteEmptyFolder => 'Folder kosong';

  @override
  String get remoteCancel => 'Batal';

  @override
  String get remoteSignIn => 'Masuk';

  @override
  String remoteCredentialsTitle(String server) {
    return 'Masuk ke $server';
  }

  @override
  String get remoteCredentialsFailed =>
      'Server menolak nama pengguna atau kata sandi.';

  @override
  String get remoteCertificateTitle => 'Sertifikat tidak dikenal';

  @override
  String remoteCertificateBody(String server) {
    return 'Sistem tidak mengenali sertifikat $server. Terima hanya jika sidik jari SHA-256 berikut cocok dengan milik server Anda:';
  }

  @override
  String get remoteCertificateAccept => 'Terima';

  @override
  String get errorRemoteAuth => 'Server menolak nama pengguna atau kata sandi.';

  @override
  String get errorRemoteUnreachable =>
      'Server tidak dapat dijangkau. Periksa koneksi dan alamat.';

  @override
  String get errorRemoteNotFound =>
      'Berkas atau folder tidak ditemukan di server.';

  @override
  String errorRemoteServer(int status) {
    return 'Server mengembalikan galat ($status).';
  }

  @override
  String get errorRemoteInsecure =>
      'Gunakan alamat https:// karena koneksi harus terenkripsi.';

  @override
  String get errorRemoteCanceled => 'Akses ke server dibatalkan.';

  @override
  String get errorRemoteAddress => 'Alamat tidak valid.';

  @override
  String get unlockPassword => 'Kata sandi utama';

  @override
  String get unlockShowPassword => 'Tampilkan kata sandi';

  @override
  String get unlockHidePassword => 'Sembunyikan kata sandi';

  @override
  String get unlockKeyFile => 'Berkas kunci';

  @override
  String get unlockNoKeyFile => 'Tanpa berkas kunci';

  @override
  String get unlockChooseKeyFile => 'Pilih berkas kunci';

  @override
  String get unlockRemoveKeyFile => 'Lepas berkas kunci';

  @override
  String get unlockButton => 'Buka kunci';

  @override
  String get unlockInProgress => 'Membuka kunci…';

  @override
  String get errorInvalidCredentials => 'Kata sandi atau berkas kunci salah.';

  @override
  String get errorFileCorrupted =>
      'Berkas rusak atau bukan basis data KeePass.';

  @override
  String get errorUnsupported =>
      'Format basis data atau algoritme tidak didukung.';

  @override
  String get errorFileTooLarge => 'Ukuran berkas melebihi batas 128 MiB.';

  @override
  String get errorDatabasePayloadTooLarge =>
      'Ukuran basis data setelah dekompresi melebihi batas.';

  @override
  String get errorDatabaseKdfTooCostly =>
      'Pengaturan derivasi kunci melampaui batas memori atau komputasi yang didukung.';

  @override
  String get errorKeyFileUnavailable =>
      'Berkas kunci tidak dapat dibaca. Pilih kembali berkasnya.';

  @override
  String get errorFileUnavailable =>
      'Basis data tidak dapat dibaca. Buka kembali berkasnya.';

  @override
  String get errorGeneric => 'Basis data tidak dapat dibuka.';

  @override
  String get groupLock => 'Kunci basis data';

  @override
  String get groupEmpty => 'Grup ini kosong.';

  @override
  String get entryUntitled => '(tanpa judul)';

  @override
  String get cancel => 'Batal';

  @override
  String get saving => 'Menyimpan…';

  @override
  String get searchTitle => 'Cari';

  @override
  String get searchHint => 'Cari entri';

  @override
  String get searchClear => 'Bersihkan pencarian';

  @override
  String get searchNoResults => 'Entri tidak ditemukan.';

  @override
  String get favoritesTitle => 'Favorit';

  @override
  String get recentPasswordsTitle => 'Kata sandi terbaru';

  @override
  String get settingsRecentPasswordsHint =>
      'Tampilkan entri di Beranda saat Anda menyalin isian atau kode OTP dari entri tersebut.';

  @override
  String get settingsRecentPasswordLimit => 'Jumlah kata sandi terbaru';

  @override
  String get favoritesEmpty => 'Belum ada entri favorit.';

  @override
  String get entryFavoriteAdd => 'Tambahkan ke favorit';

  @override
  String get entryFavoriteRemove => 'Hapus dari favorit';

  @override
  String get groupAddEntry => 'Tambah entri atau grup';

  @override
  String get entryTitle => 'Judul';

  @override
  String get entryUserName => 'Nama pengguna';

  @override
  String get entryPassword => 'Kata sandi';

  @override
  String get entryUrl => 'URL';

  @override
  String get entryOverrideUrl => 'URL pengganti';

  @override
  String get entryNotes => 'Catatan';

  @override
  String entryCopy(String field) {
    return 'Salin $field';
  }

  @override
  String get entryShow => 'Tampilkan';

  @override
  String get entryHide => 'Sembunyikan';

  @override
  String get entryHiddenValue => 'Nilai tersembunyi';

  @override
  String entryCopied(int seconds) {
    String _temp0 = intl.Intl.pluralLogic(
      seconds,
      locale: localeName,
      other: 'Disalin. Papan klip akan dikosongkan dalam $seconds detik.',
    );
    return '$_temp0';
  }

  @override
  String get entryEdit => 'Edit';

  @override
  String get entryDelete => 'Hapus';

  @override
  String itemsSelected(int count) {
    return '$count dipilih';
  }

  @override
  String get itemsSelectAll => 'Pilih semua';

  @override
  String get itemsSelectAllShort => 'Pilih semua';

  @override
  String get itemsDeleteRecycle =>
      'Pindahkan item terpilih beserta isinya ke tempat sampah?';

  @override
  String get itemsDeletePermanent =>
      'Hapus permanen item terpilih beserta isinya? Tindakan ini tidak dapat diurungkan.';

  @override
  String get entryDeleteConfirmRecycle =>
      'Hapus entri ini? Entri akan dipindahkan ke tempat sampah.';

  @override
  String get entryDeleteConfirmPermanent =>
      'Hapus entri ini secara permanen? Tindakan ini tidak dapat diurungkan.';

  @override
  String get entryEditTitleNew => 'Entri baru';

  @override
  String get entryEditTitle => 'Edit entri';

  @override
  String get entryEditSave => 'Simpan';

  @override
  String get entryEditAddField => 'Tambah isian';

  @override
  String get entryEditFieldName => 'Nama isian';

  @override
  String get entryEditFieldValue => 'Nilai';

  @override
  String get entryEditFieldProtected => 'Terlindungi';

  @override
  String get entryEditRemoveField => 'Hapus isian';

  @override
  String get entryEditFieldNameRequired => 'Masukkan nama';

  @override
  String get entryEditFieldNameDuplicate => 'Nama ini sudah digunakan';

  @override
  String get entryEditFieldNameReserved =>
      'Nama ini dikhususkan untuk isian standar';

  @override
  String get entryEditDiscardTitle => 'Buang perubahan Anda?';

  @override
  String get entryEditDiscard => 'Buang';

  @override
  String get entryEditKeepEditing => 'Tetap di sini';

  @override
  String get errorSaveUnavailable =>
      'Berkas tidak dapat diakses lagi. Perubahan Anda belum tersimpan.';

  @override
  String get errorSaveFailed =>
      'Gagal menyimpan. Perubahan Anda belum tersimpan.';

  @override
  String get errorSaveBusy => 'Proses penyimpanan sedang berjalan.';

  @override
  String get errorSaveLocked => 'Basis data telah dikunci.';

  @override
  String get entryEditGenerate => 'Buat kata sandi';

  @override
  String get entryTotp => 'TOTP';

  @override
  String entryTotpRemaining(int seconds) {
    return '$seconds dtk';
  }

  @override
  String get entryTotpInvalid => 'Pengaturan TOTP tidak valid.';

  @override
  String get generatorTitle => 'Pembuat kata sandi';

  @override
  String get generatorUse => 'Gunakan';

  @override
  String get generatorRegenerate => 'Buat ulang';

  @override
  String generatorEntropy(int bits) {
    return 'Entropi $bits bit';
  }

  @override
  String get generatorInvalid =>
      'Pilih setidaknya satu jenis karakter atau tentukan jumlah kata.';

  @override
  String get generatorNoValue => 'Buat kata sandi baru';

  @override
  String get generatorProfile => 'Profil';

  @override
  String get generatorProfileCustom => 'Kustom';

  @override
  String get generatorCharacters => 'Karakter';

  @override
  String get generatorLength => 'Panjang';

  @override
  String get generatorUpperCase => 'Huruf besar (A-Z)';

  @override
  String get generatorLowerCase => 'Huruf kecil (a-z)';

  @override
  String get generatorDigits => 'Angka (0-9)';

  @override
  String get generatorMinus => 'Tanda minus (-)';

  @override
  String get generatorUnderline => 'Garis bawah (_)';

  @override
  String get generatorSpace => 'Spasi';

  @override
  String get generatorSpecials => 'Simbol khusus';

  @override
  String get generatorSpecialsExtended => 'Simbol khusus tambahan';

  @override
  String generatorBrackets(String chars) {
    return 'Tanda kurung ($chars)';
  }

  @override
  String generatorExcludeLookAlike(String chars) {
    return 'Kecualikan karakter yang tampak mirip ($chars)';
  }

  @override
  String get generatorAtLeastOne => 'Minimal satu karakter dari tiap grup';

  @override
  String get generatorPassphrase => 'Frasa sandi';

  @override
  String get generatorWordCount => 'Jumlah kata';

  @override
  String get generatorSeparator => 'Pemisah';

  @override
  String get generatorCaseLower => 'huruf kecil';

  @override
  String get generatorCaseUpper => 'HURUF BESAR';

  @override
  String get generatorCasePascal => 'Awal Kapital';

  @override
  String get settingsTitle => 'Pengaturan';

  @override
  String get settingsDatabase => 'Basis data';

  @override
  String get settingsSecurity => 'Keamanan';

  @override
  String get settingsDisplay => 'Tampilan';

  @override
  String get settingsFiles => 'Berkas';

  @override
  String get settingsSourceCode => 'Kode sumber';

  @override
  String get settingsSourceCodeHost => 'GitHub';

  @override
  String get settingsPrivacyPolicy => 'Kebijakan privasi';

  @override
  String get settingsAbout => 'Tentang';

  @override
  String get settingsAppVersion => 'Versi aplikasi';

  @override
  String get settingsClipboardTimeout => 'Kosongkan papan klip setelah';

  @override
  String get settingsLockTimeout => 'Kunci setelah tidak aktif';

  @override
  String get settingsLockNever => 'Jangan pernah';

  @override
  String settingsSeconds(int seconds) {
    String _temp0 = intl.Intl.pluralLogic(
      seconds,
      locale: localeName,
      other: '$seconds detik',
    );
    return '$_temp0';
  }

  @override
  String settingsMinutes(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes menit',
    );
    return '$_temp0';
  }

  @override
  String get settingsLockOnScreenOff => 'Kunci saat layar mati';

  @override
  String get settingsLockOnScreenOffHint =>
      'Di iOS, basis data ikut terkunci saat perangkat dikunci hanya jika kode sandi perangkat sudah diatur.';

  @override
  String get settingsSecureScreen => 'Perlindungan layar';

  @override
  String get screenProtectionWarning =>
      'Perlindungan layar gagal diterapkan. Jika dilanjutkan, isi basis data mungkin terlihat dalam tangkapan atau rekaman layar.';

  @override
  String get screenProtectionContinue => 'Terima risiko dan lanjutkan';

  @override
  String get settingsSecureScreenHint =>
      'Memblokir tangkapan dan rekaman layar serta menyembunyikan pratinjau di daftar aplikasi terbaru.';

  @override
  String get settingsOpenNotification => 'Notifikasi basis data terbuka';

  @override
  String get settingsOpenNotificationHint =>
      'Tampilkan notifikasi dengan tindakan Kunci selama basis data terbuka.';

  @override
  String get settingsAutofill => 'Isi otomatis';

  @override
  String get settingsAutofillOn => 'KeePassMobile adalah layanan isi otomatis';

  @override
  String get settingsAutofillOff =>
      'Ketuk untuk memilih KeePassMobile di pengaturan sistem';

  @override
  String get autofillChooseDatabase => 'Pilih basis data';

  @override
  String get autofillNoRecentFiles =>
      'Belum ada basis data terbaru. Buka basis data di KeePassMobile terlebih dahulu.';

  @override
  String get autofillClose => 'Tutup';

  @override
  String get autofillPickTitle => 'Pilih entri';

  @override
  String autofillFor(String target) {
    return 'Untuk $target';
  }

  @override
  String get autofillMatches => 'Entri untuk aplikasi atau situs ini';

  @override
  String autofillSiteInApp(String domain, String app) {
    return '$domain di $app';
  }

  @override
  String get autofillApproximateTitle => 'Konfirmasi penerima';

  @override
  String autofillApproximateBody(String entry, String target) {
    return '“$entry” hanya cocok dengan domain terkait atau teks pencarian. Isikan kredensialnya ke $target?';
  }

  @override
  String autofillAppIdentityWarning(String entry, String app) {
    return '“$entry” ditautkan ke $app. Pastikan Anda mengenali aplikasi yang terpasang ini sebelum mengisikan kredensial.';
  }

  @override
  String get autofillFillAndRememberApp => 'Ingat';

  @override
  String get autofillSaveAndRememberApp => 'Buat entri dan ingat aplikasi';

  @override
  String get autofillRememberAppSignature =>
      'Pilih “Ingat” untuk mengisi sekarang dan menyimpan sertifikat penandatangan aplikasi di perangkat ini untuk pengisian berikutnya.';

  @override
  String get autofillNoMatches =>
      'Entri tidak ditemukan. Cari di basis data di bawah ini.';

  @override
  String get autofillSearchAll => 'Cari di basis data';

  @override
  String get autofillSearchHint => 'Cari';

  @override
  String autofillDomainWarning(String app, String domain) {
    return 'Aplikasi $app mengaku menampilkan situs $domain. Aplikasi lain dapat membuat klaim serupa untuk mendapatkan kredensial situs. Gunakan entri situs hanya jika Anda memercayai aplikasi ini.';
  }

  @override
  String get autofillUseDomainOnce => 'Gunakan situs kali ini';

  @override
  String get autofillUseDomainAlways => 'Selalu gunakan situs di aplikasi ini';

  @override
  String get autofillRememberTitle => 'Ingat entri ini?';

  @override
  String autofillRememberBody(String target, String entry, String field) {
    return 'Isi dengan “$entry” dan ingat kaitannya dengan $target. Isian $field akan ditambahkan ke entri lalu basis data disimpan.';
  }

  @override
  String get autofillFillOnly => 'Sekali ini saja';

  @override
  String get autofillFillAndRemember => 'Ingat';

  @override
  String get openNotificationChannel => 'Basis data terbuka';

  @override
  String get openNotificationText => 'Basis data sedang terbuka';

  @override
  String get openNotificationLock => 'Kunci';

  @override
  String get settingsMaskPassword => 'Sembunyikan kata sandi';

  @override
  String get settingsMaskTotp => 'Sembunyikan kode TOTP';

  @override
  String get settingsShowGroupNameInSearch =>
      'Tampilkan nama grup di hasil pencarian';

  @override
  String get settingsShowGroupInEntry => 'Tampilkan grup dalam detail entri';

  @override
  String get settingsListTextSize => 'Ukuran teks daftar';

  @override
  String get settingsSizeSmall => 'Kecil';

  @override
  String get settingsSizeMedium => 'Sedang';

  @override
  String get settingsSizeLarge => 'Besar';

  @override
  String get entryGroup => 'Grup';

  @override
  String get entryCreated => 'Dibuat';

  @override
  String get entryModified => 'Terakhir diubah';

  @override
  String get settingsShowUserName => 'Tampilkan nama pengguna di daftar';

  @override
  String get settingsTheme => 'Tema';

  @override
  String get settingsThemeSystem => 'Sistem';

  @override
  String get settingsThemeLight => 'Terang';

  @override
  String get settingsThemeDark => 'Gelap';

  @override
  String get settingsRememberRecentFiles => 'Ingat berkas terbaru';

  @override
  String get settingsRememberKeyFile => 'Ingat berkas kunci';

  @override
  String get createDatabaseTitle => 'Basis data baru';

  @override
  String get createDatabaseConfirm => 'Konfirmasi kata sandi';

  @override
  String get createDatabaseButton => 'Buat basis data';

  @override
  String get createDatabaseInProgress => 'Membuat…';

  @override
  String get createDatabaseKeyRequired =>
      'Masukkan kata sandi atau pilih berkas kunci.';

  @override
  String get createDatabaseMismatch => 'Kata sandi tidak cocok.';

  @override
  String get createDatabaseInfo =>
      'Basis data menggunakan KDBX 4, AES-256, dan Argon2id (64 MiB). Selanjutnya, pilih lokasi penyimpanannya.';

  @override
  String get errorCreateFailed =>
      'Basis data gagal dibuat. Tidak ada berkas yang dibuka.';

  @override
  String get groupMore => 'Tindakan lainnya';

  @override
  String get groupSort => 'Urutkan';

  @override
  String get groupSortAscending => 'Nama: A–Z';

  @override
  String get groupSortDescending => 'Nama: Z–A';

  @override
  String get groupSortDatabase => 'Urutan basis data';

  @override
  String get groupSortModification => 'Terakhir diubah: terbaru dahulu';

  @override
  String get groupSortCreation => 'Dibuat: terlama dahulu';

  @override
  String get dbSettingsTitle => 'Pengaturan basis data';

  @override
  String get dbSettingsTemplatesGroup => 'Grup templat entri';

  @override
  String get dbSettingsTemplatesNone => 'Tidak ada';

  @override
  String get dbSettingsName => 'Nama basis data';

  @override
  String get dbSettingsRootGroupName => 'Nama grup akar';

  @override
  String get dbSettingsDefaultUserName => 'Nama pengguna bawaan';

  @override
  String get dbSettingsRecycleBin => 'Tempat sampah';

  @override
  String get dbSettingsHistoryMaxItems => 'Jumlah versi dalam riwayat entri';

  @override
  String get dbSettingsHistoryMaxSize => 'Ukuran maksimum riwayat entri (MiB)';

  @override
  String get dbSettingsEmptyUnlimited => 'Biarkan kosong jika tanpa batas';

  @override
  String dbSettingsEncryption(int version) {
    return 'Enkripsi (KDBX $version)';
  }

  @override
  String get dbSettingsCipher => 'Algoritme enkripsi';

  @override
  String get dbSettingsKdf => 'Derivasi kunci';

  @override
  String get dbSettingsRounds => 'Putaran transformasi';

  @override
  String get dbSettingsMemory => 'Memori (MiB)';

  @override
  String get dbSettingsIterations => 'Iterasi';

  @override
  String get dbSettingsParallelism => 'Paralelisme (utas)';

  @override
  String get dbSettingsMeasure => 'Ukur waktu pembukaan';

  @override
  String dbSettingsMeasured(String seconds) {
    return 'Di perangkat ini, pembukaan memerlukan sekitar $seconds detik.';
  }

  @override
  String dbSettingsRange(int min, int max) {
    return 'Masukkan nilai dari $min sampai $max.';
  }

  @override
  String get dbSettingsSaved => 'Pengaturan basis data disimpan.';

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
  String get changeKeyTitle => 'Ubah kunci utama';

  @override
  String get changeKeyNewPassword => 'Kata sandi utama baru';

  @override
  String get changeKeyButton => 'Ubah kunci';

  @override
  String get changeKeyInProgress => 'Mengubah kunci…';

  @override
  String get changeKeyInfo =>
      'Setelah perubahan, basis data hanya dapat dibuka dengan kunci baru.';

  @override
  String get changeKeyDone => 'Kunci utama telah diubah.';

  @override
  String get exportTitle => 'Ekspor salinan';

  @override
  String exportDone(String name) {
    return 'Salinan terenkripsi diekspor: $name';
  }

  @override
  String get entryEditTotpSetup => 'Atur TOTP';

  @override
  String get entryEditTotpUri => 'URI otpauth://';

  @override
  String get entryEditTotpHint =>
      'Tempel alamat otpauth:// dari layanan, yang biasanya ditampilkan di samping kode QR. Alamat ini akan menggantikan pengaturan TOTP entri.';

  @override
  String get entryEditTotpInvalid => 'URI otpauth:// tidak valid.';

  @override
  String get entryEditTotpApply => 'Terapkan';

  @override
  String get generatorSaveProfile => 'Simpan sebagai profil';

  @override
  String get generatorRemoveProfile => 'Hapus profil';

  @override
  String get generatorProfileName => 'Nama profil';

  @override
  String get generatorProfileReserved =>
      'Nama ini sudah digunakan oleh profil bawaan.';

  @override
  String get fileSelectNotPersistent =>
      'Berkas ini hanya dapat diakses selama aplikasi terbuka. Anda perlu memilihnya lagi nanti.';

  @override
  String get deviceBlockedTitle => 'Perangkat tidak aman';

  @override
  String get deviceBlockedBody =>
      'KeePassMobile tidak dapat digunakan pada perangkat yang di-root, di-jailbreak, atau dikonfigurasi secara tidak aman. Aplikasi akan tetap terkunci untuk melindungi basis data Anda.';

  @override
  String get entryIcon => 'Ikon';

  @override
  String get entryEditChooseIcon => 'Pilih ikon';

  @override
  String entryEditIconNumber(int number) {
    return 'Ikon $number';
  }

  @override
  String get entryExpires => 'Kedaluwarsa';

  @override
  String entryExpiresOn(String date) {
    return 'Kedaluwarsa pada $date';
  }

  @override
  String entryExpiredOn(String date) {
    return 'Telah kedaluwarsa pada $date';
  }

  @override
  String get entryEditExpiryDate => 'Tanggal kedaluwarsa';

  @override
  String get entryTags => 'Tag';

  @override
  String get entryEditTagsHint => 'Pisahkan dengan koma atau titik koma';

  @override
  String get entryHistory => 'Riwayat';

  @override
  String entryHistoryVersion(String date) {
    return 'Versi tanggal $date';
  }

  @override
  String entryHistoryReadOnly(String version) {
    return '$version, hanya baca.';
  }

  @override
  String get entryHistoryRestore => 'Pulihkan';

  @override
  String get entryHistoryDelete => 'Hapus versi';

  @override
  String get entryHistoryRestoreConfirm =>
      'Pulihkan versi ini? Versi saat ini akan tetap ada di riwayat.';

  @override
  String get entryHistoryDeleteConfirm =>
      'Hapus versi ini dari riwayat? Tindakan ini tidak dapat diurungkan.';

  @override
  String get entryHistoryUndated => 'Versi tanpa tanggal';

  @override
  String get close => 'Tutup';

  @override
  String get entryAttachments => 'Lampiran';

  @override
  String get entryEditAttachmentAdd => 'Tambah lampiran';

  @override
  String get entryEditAttachmentRemove => 'Hapus lampiran';

  @override
  String get entryEditAttachmentUnreadable =>
      'Berkas yang dipilih tidak dapat dibaca.';

  @override
  String entryEditAttachmentTooLarge(String size) {
    return 'Ukuran berkas melebihi batas $size.';
  }

  @override
  String get entryEditAttachmentExistsTitle => 'Lampiran sudah ada';

  @override
  String entryEditAttachmentExists(String name) {
    return 'Entri ini sudah memiliki lampiran bernama “$name”. Ganti atau simpan keduanya?';
  }

  @override
  String get entryEditAttachmentReplace => 'Ganti';

  @override
  String get entryEditAttachmentRename => 'Simpan keduanya';

  @override
  String get entryAttachmentNoPreview =>
      'Pratinjau tidak tersedia untuk jenis berkas ini.';

  @override
  String entryAttachmentSave(String name) {
    return 'Simpan $name';
  }

  @override
  String entryAttachmentSaveWarning(String name) {
    return '“$name” akan disimpan sebagai berkas yang tidak terenkripsi. Enkripsi basis data tidak melindungi berkas ini. Siapa pun yang memiliki akses ke berkas dapat membacanya. Lanjutkan?';
  }

  @override
  String get entryAttachmentSaveConfirm => 'Simpan';

  @override
  String entryAttachmentSaved(String name) {
    return 'Lampiran disimpan: $name';
  }

  @override
  String get entryAttachmentSaveFailed => 'Lampiran tidak dapat disimpan.';

  @override
  String get entryUrlOpen => 'Buka di peramban';

  @override
  String get entryUrlNotSupported =>
      'Hanya alamat http dan https yang dapat dibuka.';

  @override
  String get entryUrlNoApp =>
      'Tidak ada aplikasi yang dapat membuka alamat ini.';

  @override
  String get unlockBiometric => 'Buka kunci dengan biometrik';

  @override
  String get biometricPromptTitle => 'Buka kunci basis data';

  @override
  String get biometricPromptCancel => 'Gunakan kata sandi';

  @override
  String get biometricEnableTitle => 'Aktifkan buka kunci biometrik';

  @override
  String get biometricUpdateTitle => 'Perbarui buka kunci biometrik';

  @override
  String get errorBiometricUnavailable =>
      'Biometrik tidak tersedia. Daftarkan sidik jari atau wajah dan atur kunci layar perangkat.';

  @override
  String get errorBiometricFailed =>
      'Gagal membuka kunci dengan biometrik. Gunakan kata sandi.';

  @override
  String get errorBiometricInvalidated =>
      'Buka kunci biometrik dinonaktifkan karena data biometrik perangkat berubah. Buka kunci dengan kata sandi lalu aktifkan kembali di pengaturan basis data.';

  @override
  String get errorBiometricStale =>
      'Basis data telah diubah di tempat lain atau kuncinya berubah. Buka kunci dengan kata sandi untuk memperbarui buka kunci biometrik.';

  @override
  String get dbSettingsBiometric => 'Buka kunci biometrik';

  @override
  String get dbSettingsBiometricInfo =>
      'Buka basis data ini dengan sidik jari atau wajah. Hanya kunci turunan yang disimpan di perangkat dan dilindungi oleh biometrik.';

  @override
  String get dbSettingsKdfLocked =>
      'Derivasi kunci tidak dapat diubah saat buka kunci biometrik aktif. Nonaktifkan fitur tersebut, kunci basis data, lalu buka kembali dengan kata sandi untuk mengubahnya.';

  @override
  String get errorSaveKdfLocked =>
      'Derivasi kunci tidak dapat diubah dalam sesi ini. Buka basis data dengan kata sandi.';

  @override
  String get changeKeyDoneBiometricOff =>
      'Kunci utama diubah. Buka kunci biometrik dinonaktifkan. Aktifkan kembali di pengaturan basis data.';

  @override
  String get biometricOfferTitle => 'Buka kunci biometrik';

  @override
  String get biometricOfferBody =>
      'Buka basis data ini dengan sidik jari atau wajah? Kunci turunan akan tetap berada di perangkat ini dan dilindungi oleh biometrik. Pilih “Jangan pernah” agar tawaran ini tidak muncul lagi untuk basis data ini. Anda dapat mengaktifkannya di Pengaturan → Pengaturan basis data.';

  @override
  String get biometricOfferEnable => 'Aktifkan';

  @override
  String get biometricOfferNever => 'Jangan pernah';

  @override
  String get biometricOfferEnabled => 'Buka kunci biometrik diaktifkan.';

  @override
  String get externalChangeTitle => 'Berkas diubah di tempat lain';

  @override
  String externalChangeBody(String name) {
    return '“$name” diubah oleh aplikasi atau perangkat lain setelah dibuka. Sinkronisasi akan menggabungkan kedua versi. Timpa akan mengganti berkas dengan versi ini sehingga perubahan di tempat lain hilang.';
  }

  @override
  String get externalChangeSynchronize => 'Sinkronkan';

  @override
  String get externalChangeOverwrite => 'Timpa';

  @override
  String get externalChangeCancel => 'Batal';

  @override
  String get errorSaveExternalCanceled =>
      'Penyimpanan dibatalkan karena berkas diubah di tempat lain. Perubahan Anda belum tersimpan.';

  @override
  String get errorSyncKeyMismatch =>
      'Sinkronisasi gagal karena berkas yang diubah di tempat lain memiliki kunci utama berbeda. Tidak ada data yang ditulis.';

  @override
  String get errorSyncNeedsPassword =>
      'Sinkronisasi memerlukan kata sandi. Kunci basis data lalu buka kembali dengan kata sandi utama. Tidak ada data yang ditulis.';

  @override
  String get errorSyncDifferentDatabase =>
      'Sinkronisasi gagal karena berkas telah diganti dengan basis data lain. Tidak ada data yang ditulis.';

  @override
  String get syncNow => 'Sinkronkan sekarang';

  @override
  String get syncInProgress => 'Menyinkronkan…';

  @override
  String get syncUnchanged =>
      'Berkas belum berubah. Tidak ada yang perlu disinkronkan.';

  @override
  String get syncDone =>
      'Basis data disinkronkan dengan perubahan di tempat lain.';

  @override
  String get remoteServerSftp => 'SFTP';

  @override
  String get remoteAddressHintSftp => 'sftp://server:22/folder/';

  @override
  String get sshUseKey => 'Gunakan kunci privat SSH';

  @override
  String get sshPrivateKey => 'Kunci privat OpenSSH';

  @override
  String get sshChooseKey => 'Pilih berkas kunci privat';

  @override
  String get sshPassphrase => 'Frasa sandi kunci privat';

  @override
  String get sshHostTitle => 'Verifikasi server SSH';

  @override
  String sshHostBody(String server) {
    return 'Ini koneksi pertama ke $server. Sebelum menerima, bandingkan sidik jari ini dengan yang diberikan oleh administrator server.';
  }

  @override
  String get errorSshHostChanged =>
      'Kunci SSH server telah berubah. Koneksi diblokir. Verifikasi server dengan administratornya.';

  @override
  String get errorSshKey => 'Kunci privat tidak valid atau frasa sandi salah.';

  @override
  String get errorSftp =>
      'Operasi SFTP gagal. Periksa izin dan dukungan server untuk penggantian nama.';

  @override
  String get errorRemoteConflict =>
      'Berkas server berubah selama penyimpanan. Tidak ada data yang ditulis ke server. Sinkronkan lalu coba lagi.';

  @override
  String get settingsRemoteCache => 'Singgahan lokal basis data jarak jauh';

  @override
  String get settingsRemoteCacheHint =>
      'Simpan salinan KDBX terenkripsi yang dikecualikan dari pencadangan. Menonaktifkan opsi ini tidak menghapus perubahan yang menunggu diunggah.';

  @override
  String get settingsRemoteCacheClear =>
      'Hapus salinan lokal yang sudah disinkronkan';

  @override
  String get settingsRemoteCacheClearConfirm =>
      'Perubahan yang menunggu diunggah akan dipertahankan. Koneksi ke server diperlukan untuk membuat kembali salinan lokal.';

  @override
  String get settingsRemoteCacheClearDone =>
      'Salinan yang sudah disinkronkan selesai dibersihkan.';

  @override
  String get settingsRemoteCacheClearIncomplete =>
      'Beberapa salinan tidak dapat diverifikasi atau berubah selama pembersihan.';

  @override
  String get cacheOffline => 'Luring: menggunakan salinan lokal terenkripsi.';

  @override
  String get cachePending =>
      'Perubahan tersimpan di perangkat ini dan menunggu diunggah ke server.';

  @override
  String get cacheUnavailable =>
      'Singgahan lokal tidak tersedia. Salinan luring belum tentu tersedia.';

  @override
  String get cacheChanged =>
      'Salinan lokal berubah dalam sesi lain. Buka kembali basis data sebelum menyinkronkan. Tidak ada salinan yang ditimpa.';

  @override
  String get unlockFromCache => 'Buka salinan lokal tanpa menghubungi server';

  @override
  String get cacheSyncFailed =>
      'Sinkronisasi gagal. Salinan lokal tetap tersimpan.';

  @override
  String get unlockChooseAgain => 'Pilih berkas lagi';

  @override
  String get groupCreate => 'Grup baru';

  @override
  String get groupEdit => 'Edit grup';

  @override
  String get iconImport => 'Impor gambar';

  @override
  String get iconCustom => 'Ikon kustom';

  @override
  String get databasesClose => 'Tutup basis data';

  @override
  String get databasesMove => 'Pindahkan ke basis data lain';

  @override
  String get databasesMoveIncomplete =>
      'Salinan tersimpan, tetapi item asli tidak dapat dihapus.';

  @override
  String get databasesCopy => 'Salin ke basis data lain';

  @override
  String get linkedDatabaseFailure =>
      'Basis data tertaut tidak dapat dibuka. Jika berada di server, buka secara manual terlebih dahulu dan simpan kredensialnya.';

  @override
  String get linkedDatabaseAdd => 'Tambah basis data tertaut';

  @override
  String get linkedDatabaseAddHint =>
      'Tautkan basis data lain yang sedang terbuka agar kuncinya otomatis terbuka bersama basis data ini.';

  @override
  String get linkedDatabasePassword =>
      'Kata sandi basis data tertaut (disimpan di basis data ini)';

  @override
  String get linkedDatabaseDeviceWarning =>
      'Tautan ini berisi aturan khusus perangkat. Memberi izin akan mengaktifkannya di perangkat ini.';

  @override
  String get linkedDatabaseTitle => 'Buka basis data tertaut?';

  @override
  String linkedDatabaseBody(String database, String keyFile) {
    return 'Izinkan akses ke $database? Berkas kunci: $keyFile. Persetujuan akan diingat untuk tautan ini.';
  }

  @override
  String get linkedDatabaseAllow => 'Izinkan';

  @override
  String get databasesTitle => 'Basis data yang terbuka';

  @override
  String get databasesOpenAnother => 'Buka basis data lain';

  @override
  String get searchGoToGroup => 'Buka grup';

  @override
  String get groupName => 'Nama grup';

  @override
  String get groupNameRequired => 'Masukkan nama grup.';

  @override
  String get groupDelete => 'Hapus grup';

  @override
  String get groupDeleteToBin =>
      'Pindahkan grup ini beserta seluruh isinya ke tempat sampah?';

  @override
  String get groupDeletePermanent =>
      'Hapus permanen grup ini beserta seluruh isinya? Tindakan ini tidak dapat diurungkan.';

  @override
  String get itemMoveTitle => 'Pindahkan';

  @override
  String get itemNoDestination => 'Tidak ada grup tujuan yang tersedia.';

  @override
  String get itemRestore => 'Pulihkan';

  @override
  String get itemDuplicate => 'Gandakan';

  @override
  String get itemDuplicateSuffix => 'salinan';

  @override
  String get errorItemOperation =>
      'Tindakan ini tidak diizinkan untuk item atau grup tujuan.';

  @override
  String get errorFieldReference =>
      'Nilai rujukan isian tidak dapat ditemukan.';

  @override
  String get searchOptions => 'Opsi pencarian';

  @override
  String get searchFieldTitle => 'Judul';

  @override
  String get searchFieldUserName => 'Nama pengguna';

  @override
  String get searchFieldUrl => 'URL';

  @override
  String get searchFieldPassword => 'Kata sandi';

  @override
  String get searchFieldNotes => 'Catatan';

  @override
  String get searchFieldOther => 'Isian lain';

  @override
  String get searchFieldTags => 'Tag';

  @override
  String get searchFieldGroup => 'Nama grup';

  @override
  String get searchCaseSensitive => 'Bedakan huruf besar dan kecil';

  @override
  String get searchExcludeExpired => 'Kecualikan entri kedaluwarsa';

  @override
  String get searchRegex => 'Ekspresi reguler';

  @override
  String get searchRegexError =>
      'Ekspresi tidak valid atau waktu pencarian habis.';

  @override
  String get searchRegexSubmit => 'Kirim pencarian untuk menjalankan ekspresi.';

  @override
  String get autofillSaveTitle => 'Simpan kredensial';

  @override
  String get autofillSaveDescription =>
      'Tinjau detail ini lalu buat entri baru.';

  @override
  String get autofillSaveTarget => 'Situs web atau aplikasi';

  @override
  String get autofillSaveUser => 'Nama pengguna';

  @override
  String get autofillSaveDatabase => 'Basis data';

  @override
  String get autofillSavePassword => 'Kata sandi';

  @override
  String get autofillSaveConfirm => 'Buat entri';

  @override
  String get autofillSaveRetry =>
      'Untuk mencoba lagi, tutup layar ini lalu kirim ulang formulir masuk.';

  @override
  String get groupAddTitle => 'Tambah';

  @override
  String get templatesInstall => 'Tambah templat bawaan';

  @override
  String get templatesInstallHint =>
      'Membuat grup Templat berisi contoh siap pakai untuk kartu, Wi-Fi, dan identitas.';

  @override
  String get templateShowAllFields => 'Tampilkan semua isian';

  @override
  String get templatesInstallConfirm =>
      'Tambahkan templat bawaan yang belum ada ke basis data?';

  @override
  String get templatesInstallSuccess => 'Templat bawaan siap digunakan.';

  @override
  String get templateGroup => 'Templat';

  @override
  String get templateIdCard => 'Kartu identitas';

  @override
  String get templateWlan => 'LAN nirkabel';

  @override
  String get templateNote => 'Catatan aman';

  @override
  String get templateCreditCard => 'Kartu kredit';

  @override
  String get templateMembership => 'Keanggotaan';

  @override
  String get templateNumber => 'Nomor';

  @override
  String get templateName => 'Nama';

  @override
  String get templatePlace => 'Tempat penerbitan';

  @override
  String get templateIssueDate => 'Tanggal penerbitan';

  @override
  String get templateHolder => 'Pemegang kartu';

  @override
  String get entryTemplateEmpty => 'Entri baru';

  @override
  String get entryMoreTemplates => 'Templat lainnya...';

  @override
  String get settingsExpireTan => 'Kedaluwarsakan entri TAN saat dibuka';

  @override
  String get settingsExpireTanHint =>
      'Tandai TAN sebagai sudah digunakan saat detailnya dibuka.';

  @override
  String get entryEditTotpScan => 'Pindai kode QR';

  @override
  String get entryEditTotpScanError =>
      'Kamera tidak tersedia. Periksa izin lalu coba lagi.';

  @override
  String get entryColor => 'Warna';

  @override
  String get entryColorNone => 'Tidak ada';

  @override
  String entryColorIndicator(String color) {
    return 'Warna: $color';
  }

  @override
  String get entryColorRed => 'Merah';

  @override
  String get entryColorOrange => 'Jingga';

  @override
  String get entryColorYellow => 'Kuning';

  @override
  String get entryColorGreen => 'Hijau';

  @override
  String get entryColorTeal => 'Hijau kebiruan';

  @override
  String get entryColorBlue => 'Biru';

  @override
  String get entryColorPurple => 'Ungu';

  @override
  String get entryColorPink => 'Merah muda';

  @override
  String get entryColorBrown => 'Cokelat';

  @override
  String get entryColorGray => 'Abu-abu';

  @override
  String get settingsLockInBackground => 'Kunci di latar belakang';

  @override
  String get settingsLockInBackgroundHint =>
      'Kunci basis data saat Anda beralih ke aplikasi lain, kecuali untuk aktivitas sistem yang dibuka oleh aplikasi ini.';

  @override
  String get generatorSaveAsEntry => 'Simpan sebagai entri baru';

  @override
  String get generatorChooseGroup => 'Pilih grup tujuan';

  @override
  String get checkAllGood => 'Tidak ada masalah';

  @override
  String get checkImprove => 'Masih dapat ditingkatkan';

  @override
  String get checkAttention => 'Perlu perhatian';

  @override
  String get checkEmpty => 'Tidak ada kata sandi untuk dianalisis';

  @override
  String checkSummary(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count kata sandi dianalisis',
    );
    return '$_temp0. Pemeriksaan dilakukan di perangkat ini, hanya di memori.';
  }

  @override
  String get checkDuplicates => 'Duplikat';

  @override
  String get checkWeak => 'Lemah';

  @override
  String get checkOtherProtected => 'Isian terlindungi lainnya';

  @override
  String checkExclusions(String references) {
    return 'Dikecualikan: entri tempat sampah, templat, isian kosong, TOTP, dan rujukan $references.';
  }

  @override
  String checkSharedCount(int count) {
    return 'Digunakan di $count entri';
  }

  @override
  String get checkVeryWeak => 'Sangat lemah';

  @override
  String get checkWeakLevel => 'Lemah';

  @override
  String get checkTooShort => 'Terlalu pendek';

  @override
  String get checkDigitsOnly => 'Hanya angka';

  @override
  String get checkLowVariety => 'Variasi rendah atau berulang';

  @override
  String get checkCommonPattern => 'Pola atau kata umum';

  @override
  String get checkLimitedComplexity => 'Kompleksitas terbatas';

  @override
  String get checkProtectedExplanation =>
      'Layanan sering menetapkan panjang atau format angka untuk PIN, CVV, dan kode sekunder. Ubah hanya jika layanan mengizinkan nilai yang lebih panjang atau unik.';

  @override
  String get checkReused => 'Nilai digunakan kembali';

  @override
  String get changeKeyCurrentPassword => 'Kata sandi utama saat ini';

  @override
  String get changeKeyCurrentRequired => 'Masukkan kata sandi saat ini.';

  @override
  String get changeKeyWrongCurrentPassword => 'Kata sandi saat ini salah.';

  @override
  String get autofillNoFillableFields =>
      'Entri ini tidak memiliki nilai untuk isian yang diminta aplikasi atau situs web. Tambahkan nama pengguna atau kata sandi lalu coba lagi.';

  @override
  String get dialogSaveUnencryptedTitle => 'Simpan tanpa enkripsi';

  @override
  String get dialogRestoreVersionTitle => 'Pulihkan versi';

  @override
  String get dialogDeleteVersionTitle => 'Hapus versi';

  @override
  String get dialogDiscardBody =>
      'Jika Anda keluar tanpa menyimpan, perubahan akan hilang.';

  @override
  String get dialogGroupBody => 'Pilih nama dan ikon grup.';

  @override
  String get dialogLinkedDatabaseBody =>
      'Pilih basis data yang akan ditautkan lalu masukkan kata sandinya.';

  @override
  String get dialogRemoteCredentialsBody =>
      'Masukkan kredensial Anda untuk terhubung ke server.';

  @override
  String get dialogProfileBody => 'Pilih nama untuk menyimpan opsi ini.';

  @override
  String get dialogFill => 'Isi';

  @override
  String get dialogAdd => 'Tambah';

  @override
  String get iconImportTooLarge =>
      'Gambar sumber melebihi batas 15 MB. Pilih berkas yang lebih kecil.';

  @override
  String get iconImportUnsupported =>
      'Berkas ini tidak dapat dibaca sebagai gambar raster. Pilih PNG, JPEG, atau WebP.';

  @override
  String get iconImportReadError =>
      'Berkas tidak dapat dibaca. Berkas mungkin tidak tersedia atau penyedia menolak akses. Pilih kembali berkasnya.';

  @override
  String get iconImportOutputError =>
      'Gagal membuat PNG ikon (96 × 96, maksimum 1 MB). Coba gambar lain.';

  @override
  String get iconCropTitle => 'Pangkas ikon';

  @override
  String get iconCropBody =>
      'Geser dan perbesar atau perkecil gambar untuk membingkai ikon persegi.';

  @override
  String get iconCropConfirm => 'Gunakan hasil pangkas';

  @override
  String get iconCropZoomIn => 'Perbesar';

  @override
  String get iconCropZoomOut => 'Perkecil';

  @override
  String get generatorCombined => 'Gabungan';

  @override
  String get generatorSuffix => 'Akhiran acak';

  @override
  String get generatorAdvanced => 'Opsi lanjutan';

  @override
  String get generatorStrengthLow => 'Entropi rendah';

  @override
  String get generatorStrengthMedium => 'Entropi sedang';

  @override
  String get generatorStrengthHigh => 'Entropi tinggi';

  @override
  String get generatorProfileSimple => '12 karakter berupa huruf dan angka';

  @override
  String get generatorProfileSpecial =>
      '12 karakter dengan simbol dan tanda kurung';

  @override
  String get generatorProfileLong => '64 karakter dari semua grup';

  @override
  String get generatorProfileWords => '7 kata EFF berhuruf kecil';

  @override
  String get generatorProfileCombined =>
      '5 kata berawalan huruf kapital + 2 karakter';

  @override
  String get generatorRequiredCharacters => 'Karakter wajib';

  @override
  String get generatorRequiredCharactersHint =>
      'Setiap karakter yang berbeda akan disertakan, meskipun tampak mirip.';

  @override
  String get generatorCustomSeparator => 'Pemisah kustom';

  @override
  String get recycleBinEmpty => 'Kosongkan tempat sampah';

  @override
  String get recycleBinEmptyDescription =>
      'Semua entri dan subgrup di tempat sampah akan dihapus permanen. Tindakan ini tidak dapat diurungkan.';

  @override
  String get recycleBinEmptyConfirm => 'Kosongkan';

  @override
  String get errorSaveRecovery =>
      'File asli mungkin tidak lengkap atau rusak. Ekspor salinan terenkripsi yang telah diverifikasi sebelum menutup. Di Android, salinan pemulihan pribadi disimpan hingga penyimpanan diverifikasi.';
}
