# KeePassMobile

[English](#lang-en) | [Italiano](#lang-it) | [Bahasa Indonesia](#lang-id) | [Deutsch](#lang-de) | [Español](#lang-es) | [Français](#lang-fr) | [Polski](#lang-pl) | [Português](#lang-pt) | [Türkçe](#lang-tr) | [Tiếng Việt](#lang-vi) | [Русский](#lang-ru) | [اردو](#lang-ur) | [العربية](#lang-ar) | [فارسی](#lang-fa) | [मराठी](#lang-mr) | [हिन्दी](#lang-hi) | [বাংলা](#lang-bn) | [简体中文](#lang-zh) | [繁體中文](#lang-zh-Hant) | [日本語](#lang-ja) | [한국어](#lang-ko)

<a id="lang-en"></a>

## English

KeePassMobile is a password manager for KeePass databases, built with Flutter,
with a redesigned interface and integrated tools to generate, organize and check
your credentials.

Your data stays in an encrypted KDBX database, compatible with KeePass, KeePassXC
and Keepass2Android. Work with local files or connect to your own WebDAV or SFTP
server, with offline access and synchronization.

The first distribution is planned for Android. The project also includes the iOS
app; iOS distribution and credential autofill are planned for a later phase.

### Highlights

- **Generate passwords without opening an entry.** The Generate tab in the bottom
  navigation bar lets you create passwords and passphrases, copy them or save
  them as a new credential in the group of your choice.
- **Check your credentials.** The Check tab identifies weak and reused passwords
  and lets you open entries to update them. Additional protected fields are
  analyzed in a separate section. All checks run locally: passwords are evaluated
  without sending them to external services or querying breached credential
  databases.
- **Quick access to what you need.** Favorites, search and recent passwords help
  you find frequently used credentials.
- **Organize entries your way.** Groups, tags, colors, custom fields, reusable
  templates and operations on multiple items help you manage your database.
- **An interface designed for everyday use.** Bottom navigation connects Home,
  Generate, Check and Settings, with light and dark themes and an interface
  available in 21 languages.
- **Explore the app right away.** An included demo database lets you try its
  features with sample data.

### Databases and features

- Open and save KDBX 3.1, 4.0 and 4.1 databases in the original file through the
  system file picker (Android Storage Access Framework, iOS Files)
- AES-256, ChaCha20 and Twofish ciphers; Argon2d/Argon2id and AES-KDF key derivation
- Master key using a password, a key file (including XML v2 `.keyx`) or both
- Database creation, master key changes and export of an encrypted KDBX copy
- Group and entry management, expiry dates, icons, history, attachments and
  recycle bin
- Configurable password and passphrase generator using the EFF Large Wordlist
- TOTP codes, set up through offline QR scanning or manual entry of an
  `otpauth://` URI
- Credential autofill on Android
- Open and save databases on WebDAV servers over HTTPS and on SFTP servers
- Encrypted local KDBX cache for remote databases, offline use and synchronization
  when returning to the app
- Detection of changes made by other apps and merging on save

### Privacy and protection

[Privacy policy](https://al3x1n0.github.io/KeePassMobile/privacy/).

No telemetry. Network connections are limited to storage chosen by the user.

- Biometric unlock with the derived key held in the Keystore/Keychain
- Automatic clipboard clearing after the configured timeout
- Configurable screen protection against screenshots and recordings
- Lock on inactivity and when the screen turns off, with an option to lock in
  the background
- Keyboard configured not to learn from entered data
- Release builds block use on rooted or jailbroken devices

To report a vulnerability, read [SECURITY.md](SECURITY.md); do not open a public
issue.

### Building

[FVM](https://fvm.app) is required: the Flutter version is pinned in `.fvmrc`.

```sh
fvm install
fvm flutter pub get
fvm flutter analyze
fvm flutter test
fvm flutter build apk --release      # Android
fvm flutter build ios --release      # iOS (an Apple team is required for signing)
```

For iOS, set your development team in Xcode (`ios/Runner.xcworkspace`). Android
release builds require a signing key configured locally in
`android/local.properties` (`release.storeFile`, `release.storePassword`,
`release.keyAlias`, `release.keyPassword`). Keep the key and credentials in a safe
place; do not include them in the repository.

For testing on development devices, `--dart-define=KPM_DEVICE_TEST=true` disables
screen protection and skips developer options and debugger checks in release
builds. Builds using this flag are not intended for distribution.

### Repository structure

| Path | Contents |
|---|---|
| `lib/app/` | Startup, routing, session and device protection |
| `lib/features/` | Screens and features (MVVM with Riverpod) |
| `lib/shared/` | Database, security, storage, settings and UI components |
| `packages/` | Local plugins (`document_access`, `secure_clipboard`, `app_security`, `argon2_native`) and modified copies of `kpasslib` and `flutter_secure_storage` |
| `test/`, `integration_test/` | Unit, widget and integration tests |

### Origins and acknowledgments

The project grew out of work on [Keepass2Android](https://github.com/PhilippC/keepass2android),
by Philipp Crocoll and contributors, from which parts of the code and behavior
are derived. KeePassMobile builds on that foundation with a redesigned interface
and features of its own.

KeePassMobile is not affiliated with KeePass or Keepass2Android.

### License

[GPLv3](LICENSE). Third-party components, attributions and licenses are listed in
[NOTICE](NOTICE).

---

<a id="lang-it"></a>

## Italiano

KeePassMobile è un gestore di password per database KeePass, sviluppato in Flutter,
con un’interfaccia rinnovata e strumenti integrati per generare, organizzare e
controllare le proprie credenziali.

I tuoi dati restano in un database KDBX cifrato, compatibile con KeePass, KeePassXC e
Keepass2Android. Puoi lavorare con file locali oppure collegarti al tuo server
WebDAV o SFTP, con disponibilità offline e sincronizzazione.

La prima distribuzione è prevista su Android. Il progetto include anche l’app iOS;
la distribuzione iOS e la relativa compilazione automatica delle credenziali sono
previste in una fase successiva.

### In evidenza

- **Genera password senza aprire una voce.** La scheda Genera, raggiungibile dalla
  barra di navigazione inferiore, permette di creare password e passphrase,
  copiarle oppure salvarle come nuova credenziale nel gruppo scelto.
- **Controlla le tue credenziali.** La scheda Controllo individua password deboli e
  riutilizzate e permette di aprire le voci da aggiornare. I campi protetti
  aggiuntivi sono analizzati in una sezione separata. Il controllo è locale:
  valuta le password senza inviarle a servizi esterni e non consulta archivi di
  credenziali compromesse.
- **Ritrova rapidamente ciò che ti serve.** Preferiti, ricerca e password recenti
  consentono di accedere alle credenziali usate di frequente.
- **Organizza le voci a modo tuo.** Gruppi, tag, colori, campi personalizzati,
  modelli riutilizzabili e operazioni su più elementi aiutano a gestire il database.
- **Un’interfaccia pensata per l’uso quotidiano.** Navigazione inferiore fra Home,
  Genera, Controllo e Impostazioni, con temi chiaro e scuro e interfaccia disponibile in 21 lingue.
- **Esplora subito l’app.** Un database dimostrativo incluso permette di provare
  le funzionalità con dati di esempio.

### Database e funzionalità

- Apertura e salvataggio di database KDBX 3.1, 4.0 e 4.1 nel file originale tramite
  il selettore di sistema (Android Storage Access Framework, iOS Files)
- Cifrari AES-256, ChaCha20 e Twofish; KDF Argon2d/Argon2id e AES-KDF
- Chiave principale con password, file chiave (anche XML v2 `.keyx`) o entrambi
- Creazione di database, cambio della chiave principale ed esportazione di una
  copia KDBX cifrata
- Gestione di gruppi e voci, scadenza, icone, cronologia, allegati e cestino
- Generatore configurabile di password e passphrase basato sulla EFF Large Wordlist
- Codici TOTP, configurabili tramite scansione QR offline o inserimento manuale
  dell’indirizzo `otpauth://`
- Compilazione automatica delle credenziali su Android
- Apertura e salvataggio su server WebDAV tramite HTTPS e su server SFTP
- Cache locale KDBX cifrata per i database remoti, uso offline e sincronizzazione
  al ritorno nell’app
- Rilevamento delle modifiche effettuate da altre app e merge al salvataggio

### Privacy e protezione

[Informativa sulla privacy](https://al3x1n0.github.io/KeePassMobile/privacy/).

Nessuna telemetria. Le connessioni di rete sono limitate allo storage scelto
dall’utente.

- Sblocco biometrico con la chiave derivata custodita nel Keystore/Keychain
- Cancellazione automatica degli appunti dopo il timeout configurato
- Protezione dello schermo da screenshot e registrazioni, configurabile
- Blocco per inattività e a schermo spento, con opzione di blocco in background
- Tastiera configurata senza apprendimento dei dati inseriti
- Nelle build di release, blocco su dispositivi con root o jailbreak

Per segnalare una vulnerabilità leggi [SECURITY.md](SECURITY.md): non aprire una
issue pubblica.

### Compilazione

Serve [FVM](https://fvm.app): la versione di Flutter è fissata in `.fvmrc`.

```sh
fvm install
fvm flutter pub get
fvm flutter analyze
fvm flutter test
fvm flutter build apk --release      # Android
fvm flutter build ios --release      # iOS (serve un team Apple per la firma)
```

Per iOS imposta il tuo team di sviluppo in Xcode (`ios/Runner.xcworkspace`). Le build
di release Android richiedono una chiave di firma configurata localmente in
`android/local.properties` (`release.storeFile`, `release.storePassword`,
`release.keyAlias`, `release.keyPassword`). Conserva la chiave e le credenziali in
un luogo sicuro; non includerle nel repository.

Per prove su dispositivi di sviluppo è disponibile
`--dart-define=KPM_DEVICE_TEST=true`: in release disabilita la protezione dello
schermo e ignora i controlli delle opzioni sviluppatore e del debugger. Le build
con questo flag non sono destinate alla distribuzione.

### Struttura

| Percorso | Contenuto |
|---|---|
| `lib/app/` | Avvio, router, protezione della sessione e del dispositivo |
| `lib/features/` | Schermate e funzionalità (MVVM con Riverpod) |
| `lib/shared/` | Database, sicurezza, archiviazione, impostazioni, componenti grafici |
| `packages/` | Plugin locali (`document_access`, `secure_clipboard`, `app_security`, `argon2_native`) e copie modificate di `kpasslib` e `flutter_secure_storage` |
| `test/`, `integration_test/` | Test unitari, di widget e di integrazione |

### Origini e riconoscimenti

Il progetto nasce dal lavoro su [Keepass2Android](https://github.com/PhilippC/keepass2android),
di Philipp Crocoll e contributori, da cui derivano parte del codice e dei
comportamenti. KeePassMobile ne prosegue lo sviluppo con un’interfaccia
riprogettata e funzionalità proprie.

KeePassMobile non è affiliato a KeePass né a Keepass2Android.

### Licenza

[GPLv3](LICENSE). Componenti di terze parti e relative attribuzioni e licenze in
[NOTICE](NOTICE).

---

<a id="lang-id"></a>

## Bahasa Indonesia

KeePassMobile adalah pengelola kata sandi untuk database KeePass, yang dikembangkan di Flutter, dengan antarmuka yang diperbarui dan alat terintegrasi untuk menghasilkan, mengatur, dan mengontrol kredensial Anda.

Data Anda tetap berada dalam basis data KDBX terenkripsi, kompatibel dengan KeePass, KeePassXC, dan Keepass2Android. Anda dapat bekerja dengan file lokal atau terhubung ke server WebDAV atau SFTP, dengan ketersediaan dan sinkronisasi offline.

Distribusi pertama direncanakan untuk Android. Proyek ini juga mencakup aplikasi iOS; distribusi iOS dan pengisian otomatis kredensialnya direncanakan pada tahap selanjutnya.

### Sorotan

- **Buat kata sandi tanpa membuka entri.** Tab Hasilkan, yang dapat diakses dari bilah navigasi bawah, memungkinkan Anda membuat kata sandi dan frasa sandi, menyalinnya, atau menyimpannya sebagai kredensial baru di grup yang dipilih.
- **Periksa kredensial Anda.** Tab Periksa mengidentifikasi sandi yang lemah dan digunakan kembali serta memungkinkan Anda membuka entri untuk memperbarui. Bidang pelindung tambahan dianalisis di bagian terpisah. Kontrolnya bersifat lokal: ia mengevaluasi sandi tanpa mengirimkannya ke layanan eksternal dan tidak melihat arsip kredensial yang disusupi.
- **Temukan apa yang Anda perlukan dengan cepat.** Bookmark, penelusuran, dan sandi terbaru memberi Anda akses ke kredensial yang sering digunakan.
- **Atur entri sesuai keinginan Anda.** Grup, tag, warna, bidang khusus, templat yang dapat digunakan kembali, dan operasi multi-item membantu mengelola database Anda.
- **Antarmuka yang dirancang untuk penggunaan sehari-hari.** Navigasi bawah antara Beranda, Hasilkan, Kontrol, dan Setelan, dengan tema terang dan gelap serta antarmuka tersedia dalam 21 bahasa.
- **Jelajahi aplikasinya sekarang.** Basis data demo yang disertakan memungkinkan Anda menguji fitur dengan data sampel.

### Database dan fitur

- Membuka dan menyimpan database KDBX 3.1, 4.0, dan 4.1 ke file asli menggunakan pemilih sistem (Android Storage Access Framework, File iOS)
- AES-256, ChaCha20, dan Twofish cipher; KDF Argon2d/Argon2id dan AES-KDF
- Kunci master dengan sandi, file kunci (juga `.keyx` XML v2) atau keduanya
- Buat database, ubah kunci master, dan ekspor salinan KDBX terenkripsi
- Kelola grup dan entri, masa berlaku, ikon, riwayat, lampiran, dan sampah
- Pembuat kata sandi dan frasa sandi yang dapat dikonfigurasi berdasarkan EFF Large Wordlist
- Kode TOTP, dapat dikonfigurasi melalui pemindaian QR offline atau entri alamat manual `otpauth://`
- Pengisian otomatis kredensial di Android
- Membuka dan menyimpan di server WebDAV melalui HTTPS dan di server SFTP
- Cache lokal KDBX dienkripsi untuk database jarak jauh, penggunaan offline, dan sinkronisasi saat kembali ke aplikasi
- Deteksi perubahan yang dibuat oleh aplikasi lain dan gabungkan saat disimpan

### Privasi dan perlindungan

[Kebijakan Privasi](https://al3x1n0.github.io/KeePassMobile/privacy/).

Tidak ada telemetri. Koneksi jaringan dibatasi pada penyimpanan yang dipilih oleh pengguna.

- Buka kunci biometrik dengan kunci turunan yang disimpan di Keystore/Rantai Kunci
- Penghapusan clipboard secara otomatis setelah batas waktu yang dikonfigurasi
- Perlindungan layar dari tangkapan layar dan rekaman, dapat dikonfigurasi
- Kunci idle dan layar mati, dengan opsi kunci latar belakang
- Keyboard dikonfigurasikan tanpa mempelajari data yang dimasukkan
- Dalam versi rilis, blokir pada perangkat yang di-rooting atau di-jailbreak

Untuk melaporkan kerentanan, baca [SECURITY.md](SECURITY.md): jangan buka terbitan publik.

### Kompilasi

Sajikan [FVM](https://fvm.app): Versi Flutter telah diperbaiki di `.fvmrc`.

```sh
fvm install
fvm flutter pub get
fvm flutter analyze
fvm flutter test
fvm flutter build apk --release      # Android
fvm flutter build ios --release      # iOS (an Apple team is required for signing)
```

Untuk iOS, siapkan tim pengembangan Anda di Xcode (`ios/Runner.xcworkspace`). Versi rilis Android memerlukan kunci penandatanganan yang dikonfigurasi secara lokal di `android/local.properties` (`release.storeFile`, `release.storePassword`, `release.keyAlias`, `release.keyPassword`). Simpan kunci dan kredensial Anda di tempat yang aman; jangan sertakan mereka dalam repositori.

Untuk pengujian pada perangkat pengembangan, `--dart-define=KPM_DEVICE_TEST=true` tersedia: dalam rilis, ini menonaktifkan perlindungan layar dan mengabaikan pemeriksaan opsi pengembang dan debugger. Build dengan tanda ini tidak dimaksudkan untuk didistribusikan.

### Struktur

| Jalur | Isi |
|---|---|
| `lib/app/` | Boot, router, sesi, dan keamanan perangkat |
| `lib/features/` | Layar dan fitur (MVVM dengan Riverpod) |
| `lib/shared/` | Database, keamanan, penyimpanan, pengaturan, komponen grafis |
| `packages/` | Plugin lokal (`document_access`, `secure_clipboard`, `app_security`, `argon2_native`) dan salinan `kpasslib` dan `flutter_secure_storage` |
| `test/`, `integration_test/` | Uji unit, widget, dan integrasi |

### Asal dan kredit

Proyek ini lahir dari pengerjaan [Keepass2Android](https://github.com/PhilippC/keepass2android), oleh Philipp Crocoll dan kontributor, yang merupakan sumber dari bagian kode dan perilaku. KeePassMobile melanjutkan pengembangannya dengan antarmuka yang didesain ulang dan fitur-fiturnya sendiri.

KeePassMobile tidak berafiliasi dengan KeePass atau Keepass2Android.

### Lisensi

[GPLv3](LICENSE). Komponen pihak ketiga serta atribusi dan lisensinya di [PEMBERITAHUAN](NOTICE).

---

<a id="lang-de"></a>

## Deutsch

KeePassMobile ist ein in Flutter entwickelter Passwort-Manager für KeePass-Datenbanken mit einer erneuerten Benutzeroberfläche und integrierten Tools zum Generieren, Organisieren und Steuern Ihrer Anmeldeinformationen.

Ihre Daten bleiben in einer verschlüsselten KDBX-Datenbank, kompatibel mit KeePass, KeePassXC und Keepass2Android. Sie können mit lokalen Dateien arbeiten oder eine Verbindung zu Ihrem WebDAV- oder SFTP-Server herstellen, mit Offline-Verfügbarkeit und Synchronisierung.

Die erste Veröffentlichung ist für Android geplant. Das Projekt umfasst auch die iOS-App; die Veröffentlichung für iOS und das automatische Ausfüllen von Zugangsdaten unter iOS sind für eine spätere Phase vorgesehen.

### Highlights

- **Passwörter generieren, ohne einen Eintrag zu öffnen.** Auf der Registerkarte „Generieren“, die über die untere Navigationsleiste zugänglich ist, können Sie Passwörter und Passphrasen erstellen, kopieren oder als neue Anmeldeinformationen in der ausgewählten Gruppe speichern.
- **Überprüfen Sie Ihre Anmeldeinformationen.** Die Registerkarte „Überprüfen“ identifiziert schwache und wiederverwendete Passwörter und ermöglicht Ihnen das Öffnen von Einträgen zur Aktualisierung. Weitere Schutzfelder werden in einem separaten Abschnitt analysiert. Die Kontrolle erfolgt lokal: Sie wertet Passwörter aus, ohne sie an externe Dienste zu senden, und konsultiert keine Archive kompromittierter Anmeldeinformationen.
- **Finden Sie schnell, was Sie brauchen.** Mit Lesezeichen, Suche und aktuellen Passwörtern haben Sie Zugriff auf häufig verwendete Anmeldeinformationen.
- **Organisieren Sie Einträge nach Ihren Wünschen.** Gruppen, Tags, Farben, benutzerdefinierte Felder, wiederverwendbare Vorlagen und Vorgänge mit mehreren Elementen helfen bei der Verwaltung Ihrer Datenbank.
- **Eine für den täglichen Gebrauch konzipierte Benutzeroberfläche.** Untere Navigation zwischen Startseite, Generieren, Steuerung und Einstellungen, mit hellen und dunklen Themen und Benutzeroberfläche in 21 Sprachen verfügbar.
- **Entdecken Sie die App jetzt.** Eine enthaltene Demo-Datenbank ermöglicht es Ihnen, die Funktionen mit Beispieldaten zu testen.

### Datenbanken und Funktionen

- Öffnen und Speichern von KDBX 3.1-, 4.0- und 4.1-Datenbanken in der Originaldatei mithilfe der Systemauswahl (Android Storage Access Framework, iOS-Dateien)
- AES-256, ChaCha20 und Twofish-Chiffren; KDF Argon2d/Argon2id und AES-KDF
- Masterschlüssel mit Passwort, Schlüsseldatei (auch XML v2 `.keyx`) oder beides
- Datenbank erstellen, Hauptschlüssel ändern und eine verschlüsselte KDBX-Kopie
- Gruppen und Einträge, Ablauf, Symbole, Verlauf, Anhänge und Papierkorb verwalten
- Konfigurierbarer Passwort- und Passphrasengenerator basierend auf der EFF Large Wordlist
- TOTP-Codes, konfigurierbar über Offline-QR-Scan oder manuelle Adresseingabe `otpauth://`
- Automatisches Ausfüllen von Zugangsdaten unter Android
- Öffnen und Speichern auf dem WebDAV-Server über HTTPS und auf dem SFTP-Server
- Lokaler Cache KDBX verschlüsselt für Remote-Datenbanken, Offline-Nutzung und Synchronisierung bei der Rückkehr zur App
- Erkennen Sie von anderen Apps vorgenommene Änderungen und führen Sie sie beim Speichern zusammen

### Datenschutz und Schutz

[Datenschutzerklärung](https://al3x1n0.github.io/KeePassMobile/privacy/).

Keine Telemetrie. Netzwerkverbindungen sind auf den vom Benutzer gewählten Speicher beschränkt.

- Biometrisches Entsperren mit dem abgeleiteten Schlüssel, der im Keystore/Schlüsselbund aufbewahrt wird
- Automatisches Löschen der Zwischenablage nach konfiguriertem Timeout
- Bildschirmschutz vor Screenshots und Aufnahmen, konfigurierbar
- Leerlauf- und Bildschirmsperre mit Hintergrundsperroption
- Tastatur konfiguriert, ohne die eingegebenen Daten zu lernen
- Blockieren Sie in Release-Builds auf gerooteten oder jailbreakten Geräten

Um eine Sicherheitslücke zu melden, lesen Sie [SECURITY.md](SECURITY.md): Öffnen Sie kein öffentliches Problem.

### Zusammenstellung

Serve [FVM](https://fvm.app): Die Flutter-Version ist in `.fvmrc` behoben.

```sh
fvm install
fvm flutter pub get
fvm flutter analyze
fvm flutter test
fvm flutter build apk --release      # Android
fvm flutter build ios --release      # iOS (an Apple team is required for signing)
```

Für iOS richten Sie Ihr Entwicklungsteam in Xcode ein (`ios/Runner.xcworkspace`). Für Android-Release-Builds ist ein lokal in `android/local.properties` konfigurierter Signaturschlüssel erforderlich (`release.storeFile`, `release.storePassword`, `release.keyAlias`, `release.keyPassword`). Bewahren Sie Ihren Schlüssel und Ihre Ausweise an einem sicheren Ort auf. Fügen Sie sie nicht in das Repository ein.

Zum Testen auf Entwicklungsgeräten ist `--dart-define=KPM_DEVICE_TEST=true` verfügbar: In der Version wird der Bildschirmschutz deaktiviert und die Prüfungen der Entwickler- und Debugger-Optionen ignoriert. Builds mit diesem Flag sind nicht für die Verteilung vorgesehen.

### Struktur

| Pfad | Inhalt |
|---|---|
| `lib/app/` | Boot-, Router-, Sitzungs- und Gerätesicherheit |
| `lib/features/` | Bildschirme und Funktionen (MVVM mit Riverpod) |
| `lib/shared/` | Datenbank, Sicherheit, Speicher, Einstellungen, Grafikkomponenten |
| `packages/` | Lokale Plugins (`document_access`, `secure_clipboard`, `app_security`, `argon2_native`) und modifizierte Kopien von `kpasslib` und `flutter_secure_storage` |
| `test/`, `integration_test/` | Einheiten-, Widget- und Integrationstests |

### Ursprünge und Credits

Das Projekt entstand aus der Arbeit von [Philipp Crocoll](https://github.com/PhilippC/keepass2android) und Mitwirkenden an Philipp Crocoll, von der ein Teil des Codes und der Verhaltensweisen abgeleitet ist. KeePassMobile setzt seine Entwicklung mit einer neu gestalteten Benutzeroberfläche und eigenen Funktionen fort.

KeePassMobile ist nicht mit KeePass oder Keepass2Android verbunden.

### Lizenz

[GPLv3](LICENSE). Komponenten von Drittanbietern und deren Zuweisungen und Lizenzen finden Sie in [HINWEIS](NOTICE).

---

<a id="lang-es"></a>

## Español

KeePassMobile es un administrador de contraseñas para bases de datos KeePass, desarrollado en Flutter, con una interfaz renovada y herramientas integradas para generar, organizar y controlar tus credenciales.

Tus datos permanecen en una base de datos cifrada KDBX, compatible con KeePass, KeePassXC y Keepass2Android. Puedes trabajar con archivos locales o conectarte a tu servidor WebDAV o SFTP, con disponibilidad y sincronización sin conexión.

La primera distribución está prevista para Android. El proyecto también incluye la aplicación para iOS; su distribución y el autocompletado de credenciales en iOS están previstos para una fase posterior.

### Aspectos destacados

- **Genera contraseñas sin abrir una entrada.** La pestaña Generar, accesible desde la barra de navegación inferior, te permite crear contraseñas y frases de contraseña, copiarlas o guardarlas como una nueva credencial en el grupo elegido.
- **Verifique sus credenciales.** La pestaña Verificar identifica contraseñas débiles y reutilizadas y le permite abrir entradas para actualizar. Los campos de protección adicionales se analizan en una sección separada. El control es local: evalúa las contraseñas sin enviarlas a servicios externos y no consulta archivos de credenciales comprometidas.
- **Encuentre lo que necesita rápidamente.** Los marcadores, la búsqueda y las contraseñas recientes le brindan acceso a las credenciales utilizadas con frecuencia.
- **Organiza las entradas a tu manera.** Los grupos, etiquetas, colores, campos personalizados, plantillas reutilizables y operaciones de varios elementos ayudan a administrar tu base de datos.
- **Una interfaz diseñada para el uso diario.** Navegación inferior entre Inicio, Generar, Control y Configuración, con temas claros y oscuros e interfaz disponible en 21 idiomas.
- **Explore la aplicación ahora.** Una base de datos de demostración incluida le permite probar las funciones con datos de muestra.

### Bases de datos y funciones

- Abrir y guardar bases de datos KDBX 3.1, 4.0 y 4.1 en el archivo original usando el selector del sistema (Marco de acceso al almacenamiento de Android, archivos de iOS)
- AES-256, ChaCha20 y Twofish; KDF Argon2d/Argon2id y AES-KDF
- Clave maestra con contraseña, archivo de clave (también XML v2 `.keyx`) o ambos
- Cree una base de datos, cambie la clave maestra y exporte una copia cifrada KDBX
- Administrar grupos y entradas, caducidad, íconos, historial, archivos adjuntos y papelera
- Generador de contraseñas y frases de contraseña configurables basado en la EFF Large Wordlist
- Códigos TOTP, configurables mediante escaneo QR sin conexión o entrada manual de dirección `otpauth://`
- Autocompletado de credenciales en Android
- Abrir y guardar en el servidor WebDAV a través de HTTPS y en el servidor SFTP
- Caché local KDBX cifrado para bases de datos remotas, uso sin conexión y sincronización al regresar a la aplicación
- Detectar cambios realizados por otras aplicaciones y fusionarlos al guardar

### Privacidad y protección

[Política de privacidad](https://al3x1n0.github.io/KeePassMobile/privacy/).

Sin telemetría. Las conexiones de red están limitadas al almacenamiento elegido por el usuario.

- Desbloqueo biométrico con la clave derivada guardada en Keystore/Keychain
- Borrado automático del portapapeles después del tiempo de espera configurado
- Protección de pantalla contra capturas de pantalla y grabaciones, configurable
- Bloqueo de pantalla inactiva y apagada, con opción de bloqueo en segundo plano
- Teclado configurado sin aprender los datos ingresados
- En las versiones de lanzamiento, bloquear en dispositivos rooteados o con jailbreak

Para informar una vulnerabilidad, lea [SECURITY.md](SECURITY.md): no abra una incidencia pública.

### Compilación

Servir [FVM](https://fvm.app): la versión de Flutter está fijada en `.fvmrc`.

```sh
fvm install
fvm flutter pub get
fvm flutter analyze
fvm flutter test
fvm flutter build apk --release      # Android
fvm flutter build ios --release      # iOS (an Apple team is required for signing)
```

Para iOS, configure su equipo de desarrollo en Xcode (`ios/Runner.xcworkspace`). Las versiones de Android requieren una clave de firma configurada localmente en `android/local.properties` (`release.storeFile`, `release.storePassword`, `release.keyAlias`, `release.keyPassword`). Guarde su clave y credenciales en un lugar seguro; no los incluyas en el repositorio.

Para realizar pruebas en dispositivos de desarrollo, `--dart-define=KPM_DEVICE_TEST=true` está disponible: en la versión deshabilita la protección de pantalla e ignora las comprobaciones de las opciones del desarrollador y del depurador. Las compilaciones con esta bandera no están destinadas a la distribución.

### Estructura

| Ruta | Contenido |
|---|---|
| `lib/app/` | Seguridad de arranque, enrutador, sesión y dispositivo |
| `lib/features/` | Pantallas y funciones (MVVM con Riverpod) |
| `lib/shared/` | Base de datos, seguridad, almacenamiento, configuración, componentes gráficos |
| `packages/` | Complementos locales (`document_access`, `secure_clipboard`, `app_security`, `argon2_native`) y copias modificadas de `kpasslib` y `flutter_secure_storage` |
| `test/`, `integration_test/` | Pruebas unitarias, de widgets y de integración |

### Orígenes y créditos

El proyecto nació del trabajo en [Keepass2Android](https://github.com/PhilippC/keepass2android), de Philipp Crocoll y colaboradores, del cual se deriva parte del código y los comportamientos. KeePassMobile continúa su desarrollo con una interfaz rediseñada y características propias.

KeePassMobile no está afiliado a KeePass ni a Keepass2Android.

### Licencia

[GPLv3](LICENSE). Componentes de terceros y sus atribuciones y licencias en [NOTICE](NOTICE).

---

<a id="lang-fr"></a>

## Français

KeePassMobile est un gestionnaire de mots de passe pour les bases de données KeePass, développé dans Flutter, avec une interface renouvelée et des outils intégrés pour générer, organiser et contrôler vos informations d'identification.

Vos données restent dans une base de données cryptée KDBX, compatible avec KeePass, KeePassXC et Keepass2Android. Vous pouvez travailler avec des fichiers locaux ou vous connecter à votre serveur WebDAV ou SFTP, avec disponibilité et synchronisation hors ligne.

La première distribution est prévue sur Android. Le projet comprend également l’application iOS ; sa distribution et le remplissage automatique des identifiants sous iOS sont prévus dans une phase ultérieure.

### Points forts

- **Générer des mots de passe sans ouvrir d'entrée.** L'onglet Générer, accessible depuis la barre de navigation inférieure, vous permet de créer des mots de passe et des phrases secrètes, de les copier ou de les enregistrer en tant que nouvel identifiant dans le groupe choisi.
- **Vérifiez vos informations d'identification.** L'onglet Vérifier identifie les mots de passe faibles et réutilisés et vous permet d'ouvrir les entrées à mettre à jour. Des champs de protection supplémentaires sont analysés dans une section distincte. Le contrôle est local : il évalue les mots de passe sans les envoyer à des services externes et ne consulte pas les archives des identifiants compromis.
- **Trouvez rapidement ce dont vous avez besoin.** Les favoris, la recherche et les mots de passe récents vous donnent accès aux informations d'identification fréquemment utilisées.
- **Organisez les entrées à votre manière.** Les groupes, les balises, les couleurs, les champs personnalisés, les modèles réutilisables et les opérations multi-éléments vous aident à gérer votre base de données.
- **Une interface conçue pour un usage quotidien.** Navigation inférieure entre Accueil, Générer, Contrôle et Paramètres, avec des thèmes clairs et sombres et une interface disponible en 21 langues.
- **Explorez l'application maintenant.** Une base de données de démonstration incluse vous permet de tester les fonctionnalités avec des exemples de données.

### Bases de données et fonctionnalités

- Ouverture et enregistrement des bases de données KDBX 3.1, 4.0 et 4.1 dans le fichier d'origine à l'aide du sélecteur de système (Android Storage Access Framework, iOS Files)
- AES-256, ChaCha20 et Twofish ; KDF Argon2d/Argon2id et AES-KDF
- Clé principale avec mot de passe, fichier de clé (également XML v2 `.keyx`) ou les deux
- Créez une base de données, modifiez la clé principale et exportez une copie KDBX cryptée
- Gérer les groupes et les entrées, l'expiration, les icônes, l'historique, les pièces jointes et la corbeille
- Générateur de mots de passe et de phrases secrètes configurables basé sur la EFF Large Wordlist
- Codes TOTP, configurables via un scan QR hors ligne ou une saisie manuelle de l'adresse `otpauth://`
- Remplissage automatique des identifiants sur Android
- Ouverture et sauvegarde sur serveur WebDAV via HTTPS et sur serveur SFTP
- Cache local KDBX chiffré pour les bases de données distantes, utilisation hors ligne et synchronisation lors du retour à l'application
- Détecter les modifications apportées par d'autres applications et les fusionner lors de l'enregistrement

### Confidentialité et protection

[Politique de confidentialité](https://al3x1n0.github.io/KeePassMobile/privacy/).

Pas de télémétrie. Les connexions réseau sont limitées au stockage choisi par l'utilisateur.

- Déverrouillage biométrique avec la clé dérivée conservée dans le Keystore/Keychain
- Effacement automatique du presse-papiers après un délai d'attente configuré
- Protection d'écran contre les captures d'écran et les enregistrements, configurable
- Verrouillage en veille et hors écran, avec option de verrouillage en arrière-plan
- Clavier configuré sans apprentissage des données saisies
- Dans les versions release, bloquez sur les appareils rootés ou jailbreakés

Pour signaler une vulnérabilité, lisez [SECURITY.md](SECURITY.md) : n'ouvrez pas de problème public.

### Compilation

Server [FVM](https://fvm.app) : la version Flutter est corrigée dans `.fvmrc`.

```sh
fvm install
fvm flutter pub get
fvm flutter analyze
fvm flutter test
fvm flutter build apk --release      # Android
fvm flutter build ios --release      # iOS (an Apple team is required for signing)
```

Pour iOS, configurez votre équipe de développement dans Xcode (`ios/Runner.xcworkspace`). Les versions Android nécessitent une clé de signature configurée localement dans `android/local.properties` (`release.storeFile`, `release.storePassword`, `release.keyAlias`, `release.keyPassword`). Conservez votre clé et vos identifiants dans un endroit sûr ; ne les incluez pas dans le référentiel.

Pour les tests sur les appareils de développement, `--dart-define=KPM_DEVICE_TEST=true` est disponible : dans la version, il désactive la protection d'écran et ignore les vérifications des options du développeur et du débogueur. Les builds avec cet indicateur ne sont pas destinés à la distribution.

### Structure

| Chemin | Contenu |
|---|---|
| `lib/app/` | Sécurité du démarrage, du routeur, de la session et de l'appareil |
| `lib/features/` | Écrans et fonctionnalités (MVVM avec Riverpod) |
| `lib/shared/` | Base de données, sécurité, stockage, paramètres, composants graphiques |
| `packages/` | Plugins locaux (`document_access`, `secure_clipboard`, `app_security`, `argon2_native`) et copies modifiées de `kpasslib` et `flutter_secure_storage` |
| `test/`, `integration_test/` | Tests unitaires, widgets et d'intégration |

### Origines et crédits

Le projet est né du travail sur [Keepass2Android](https://github.com/PhilippC/keepass2android), par Philipp Crocoll et des contributeurs, dont sont dérivées une partie du code et des comportements. KeePassMobile poursuit son développement avec une interface repensée et ses propres fonctionnalités.

KeePassMobile n'est pas affilié à KeePass ou Keepass2Android.

### Licence

[GPLv3](LICENSE). Composants tiers et leurs attributions et licences dans [AVIS](NOTICE).

---

<a id="lang-pl"></a>

## Polski

KeePassMobile to menedżer haseł do baz danych KeePass, opracowany w Flutter, z odnowionym interfejsem i zintegrowanymi narzędziami do generowania, organizowania i kontrolowania Twoich danych uwierzytelniających.

Twoje dane pozostają w zaszyfrowanej bazie danych KDBX, kompatybilnej z KeePass, KeePassXC i Keepass2Android. Możesz pracować z plikami lokalnymi lub łączyć się z serwerem WebDAV lub SFTP, zapewniając dostępność i synchronizację w trybie offline.

Pierwsza dystrybucja jest planowana na Androida. Projekt obejmuje również aplikację na iOS; jej dystrybucja i automatyczne uzupełnianie danych logowania na iOS są planowane na późniejszy etap.

### Najciekawsze

- **Generuj hasła bez otwierania wpisu.** Karta Generuj, dostępna z dolnego paska nawigacyjnego, umożliwia tworzenie haseł i fraz, kopiowanie ich lub zapisywanie jako nowe dane uwierzytelniające w wybranej grupie.
- **Sprawdź swoje dane uwierzytelniające.** Karta Sprawdź identyfikuje słabe i ponownie użyte hasła oraz umożliwia otwieranie wpisów w celu aktualizacji. Dodatkowe pola ochronne są analizowane w osobnym rozdziale. Kontrola jest lokalna: ocenia hasła bez wysyłania ich do usług zewnętrznych i nie sprawdza archiwów naruszonych danych uwierzytelniających.
- **Szybko znajduj to, czego potrzebujesz.** Zakładki, wyszukiwanie i ostatnie hasła zapewniają dostęp do często używanych danych uwierzytelniających.
- **Uporządkuj wpisy według własnego uznania.** Grupy, tagi, kolory, pola niestandardowe, szablony do wielokrotnego użytku i operacje na wielu elementach pomagają zarządzać bazą danych.
- **Interfejs przeznaczony do codziennego użytku.** Nawigacja od dołu między Strona główna, Generowanie, Sterowanie i Ustawienia, z jasnymi i ciemnymi motywami oraz interfejsem dostępnym w 21 językach.
- **Odkryj aplikację już teraz.** Dołączona baza danych demonstracyjnych umożliwia przetestowanie funkcji na przykładowych danych.

### Bazy danych i funkcje

- Otwieranie i zapisywanie baz danych KDBX 3.1, 4.0 i 4.1 do oryginalnego pliku za pomocą selektora systemu (Android Storage Access Framework, iOS Files)
- AES-256, ChaCha20 i Twofish; KDF Argon2d/Argon2id i AES-KDF
- Klucz główny z hasłem, plik klucza (również XML v2 `.keyx`) lub oba
- Utwórz bazę danych, zmień klucz główny i wyeksportuj zaszyfrowaną kopię KDBX
- Zarządzaj grupami i wpisami, wygaśnięciem, ikonami, historią, załącznikami i koszem
- Konfigurowalny generator haseł i haseł oparty na EFF Large Wordlist
- Kody TOTP, konfigurowalne poprzez skanowanie QR w trybie offline lub ręczne wprowadzanie adresu `otpauth://`
- Automatyczne uzupełnianie danych logowania na Androidzie
- Otwieranie i zapisywanie na serwerze WebDAV przez HTTPS i na serwerze SFTP
- Lokalna pamięć podręczna KDBX zaszyfrowana na potrzeby zdalnych baz danych, użycia w trybie offline i synchronizacji po powrocie do aplikacji
- Wykryj zmiany wprowadzone przez inne aplikacje i połącz je po zapisaniu

### Prywatność i ochrona

[Polityka prywatności](https://al3x1n0.github.io/KeePassMobile/privacy/).

Brak telemetrii. Połączenia sieciowe są ograniczone do pamięci wybranej przez użytkownika.

- Odblokowanie biometryczne za pomocą klucza pochodnego przechowywanego w magazynie kluczy/pęku kluczy
- Automatyczne czyszczenie schowka po skonfigurowanym przekroczeniu limitu czasu
- Ochrona ekranu przed zrzutami ekranu i nagraniami, konfigurowalna
- Blokada w trybie bezczynności i przy wyłączonym ekranie z opcją blokady w tle
- Klawiatura skonfigurowana bez uczenia się wprowadzonych danych
- W kompilacjach wersji blokuj na urządzeniach zrootowanych lub po jailbreaku

Aby zgłosić lukę, przeczytaj [SECURITY.md](SECURITY.md): nie otwieraj problemu publicznego.

### Kompilacja

Udostępnij [FVM](https://fvm.app): wersja Fluttera została naprawiona w `.fvmrc`.

```sh
fvm install
fvm flutter pub get
fvm flutter analyze
fvm flutter test
fvm flutter build apk --release      # Android
fvm flutter build ios --release      # iOS (an Apple team is required for signing)
```

W przypadku iOS skonfiguruj zespół programistów w Xcode (`ios/Runner.xcworkspace`). Kompilacje wersji Androida wymagają klucza podpisu skonfigurowanego lokalnie w `android/local.properties` (`release.storeFile`, `release.storePassword`, `release.keyAlias`, `release.keyPassword`). Przechowuj swój klucz i dane uwierzytelniające w bezpiecznym miejscu; nie umieszczaj ich w repozytorium.

Do testowania na urządzeniach programistycznych dostępna jest opcja `--dart-define=KPM_DEVICE_TEST=true`: w wersji ta wyłącza ochronę ekranu i ignoruje sprawdzanie opcji programisty i debugera. Kompilacje z tą flagą nie są przeznaczone do dystrybucji.

### Struktura

| Ścieżka | Spis treści |
|---|---|
| `lib/app/` | Bezpieczeństwo rozruchu, routera, sesji i urządzenia |
| `lib/features/` | Ekrany i funkcje (MVVM z Riverpodem) |
| `lib/shared/` | Baza danych, bezpieczeństwo, pamięć, ustawienia, komponenty graficzne |
| `packages/` | Wtyczki lokalne (`document_access`, `secure_clipboard`, `app_security`, `argon2_native`) i zmodyfikowane kopie `kpasslib` i `flutter_secure_storage` |
| `test/`, `integration_test/` | Testy jednostkowe, widżetowe i integracyjne |

### Pochodzenie i autorzy

Projekt powstał w wyniku pracy [Keepass2Android](https://github.com/PhilippC/keepass2android) przez Philipp Crocoll i współpracowników, z której wywodzi się część kodu i zachowania. KeePassMobile kontynuuje rozwój dzięki przeprojektowanemu interfejsowi i własnym funkcjom.

KeePassMobile nie jest powiązany z KeePass ani Keepass2Android.

### Licencja

[GPLv3](LICENSE). Komponenty innych firm oraz ich przypisania i licencje w [UWAGA](NOTICE).

---

<a id="lang-pt"></a>

## Português

KeePassMobile é um gerenciador de senhas para bancos de dados KeePass, desenvolvido em Flutter, com interface renovada e ferramentas integradas para gerar, organizar e controlar suas credenciais.

Seus dados permanecem em um banco de dados KDBX criptografado, compatível com KeePass, KeePassXC e Keepass2Android. Você pode trabalhar com arquivos locais ou conectar-se ao seu servidor WebDAV ou SFTP, com disponibilidade e sincronização offline.

A primeira distribuição está prevista para Android. O projeto inclui também a aplicação iOS; a distribuição para iOS e o respetivo preenchimento automático de credenciais estão previstos para uma fase posterior.

### Destaques

- **Gere senhas sem abrir uma entrada.** A guia Gerar, acessível na barra de navegação inferior, permite criar senhas e frases secretas, copiá-las ou salvá-las como uma nova credencial no grupo escolhido.
- **Verifique suas credenciais.** A guia Verificar identifica senhas fracas e reutilizadas e permite que você abra entradas para atualização. Campos de proteção adicionais são analisados ​​em uma seção separada. O controle é local: avalia senhas sem enviá-las a serviços externos e não consulta arquivos de credenciais comprometidas.
- **Encontre o que você precisa rapidamente.** Favoritos, pesquisas e senhas recentes fornecem acesso a credenciais usadas com frequência.
- **Organize as entradas do seu jeito.** Grupos, tags, cores, campos personalizados, modelos reutilizáveis e operações com vários itens ajudam a gerenciar seu banco de dados.
- **Uma interface projetada para uso diário.** Navegação inferior entre Início, Gerar, Controle e Configurações, com temas claros e escuros e interface disponível em 21 idiomas.
- **Explore o aplicativo agora.** Um banco de dados de demonstração incluído permite testar os recursos com dados de amostra.

### Bancos de dados e recursos

- Abrir e salvar bancos de dados KDBX 3.1, 4.0 e 4.1 no arquivo original usando o seletor de sistema (Android Storage Access Framework, iOS Files)
- AES-256, ChaCha20 e Twofish; KDF Argon2d/Argon2id e AES-KDF
- Chave mestra com senha, arquivo de chave (também XML v2 `.keyx`) ou ambos
- Criar banco de dados, alterar a chave mestra e exportar uma cópia criptografada do KDBX
- Gerenciar grupos e entradas, expiração, ícones, histórico, anexos e lixeira
- Gerador de senha e frase secreta configurável com base na EFF Large Wordlist
- Códigos TOTP, configuráveis via leitura QR off-line ou entrada manual de endereço `otpauth://`
- Preenchimento automático de credenciais no Android
- Abrir e salvar no servidor WebDAV via HTTPS e no servidor SFTP
- Cache local KDBX criptografado para bancos de dados remotos, uso offline e sincronização ao retornar ao aplicativo
- Detectar alterações feitas por outros aplicativos e mesclar ao salvar

### Privacidade e proteção

[Política de Privacidade](https://al3x1n0.github.io/KeePassMobile/privacy/).

Sem telemetria. As conexões de rede são limitadas ao armazenamento escolhido pelo usuário.

- Desbloqueio biométrico com a chave derivada mantida no Keystore/Keychain
- Limpeza automática da área de transferência após o tempo limite configurado
- Proteção de tela contra capturas de tela e gravações, configurável
- Bloqueio de inatividade e tela desligada, com opção de bloqueio em segundo plano
- Teclado configurado sem aprender os dados inseridos
- Em versões de lançamento, bloqueie dispositivos com root ou jailbroken

Para relatar uma vulnerabilidade, leia [SECURITY.md](SECURITY.md): não abra um problema público.

### Compilação

Servir [FVM](https://fvm.app): a versão do Flutter é corrigida em `.fvmrc`.

```sh
fvm install
fvm flutter pub get
fvm flutter analyze
fvm flutter test
fvm flutter build apk --release      # Android
fvm flutter build ios --release      # iOS (an Apple team is required for signing)
```

Para iOS, configure sua equipe de desenvolvimento no Xcode (`ios/Runner.xcworkspace`). As versões do Android exigem uma chave de assinatura configurada localmente em `android/local.properties` (`release.storeFile`, `release.storePassword`, `release.keyAlias`, `release.keyPassword`). Guarde sua chave e credenciais em local seguro; não os inclua no repositório.

Para testes em dispositivos de desenvolvimento, `--dart-define=KPM_DEVICE_TEST=true` está disponível: na versão, ele desativa a proteção de tela e ignora as verificações de opções do desenvolvedor e do depurador. Builds com esse sinalizador não são destinados à distribuição.

### Estrutura

| Caminho | Conteúdo |
|---|---|
| `lib/app/` | Segurança de inicialização, roteador, sessão e dispositivo |
| `lib/features/` | Telas e recursos (MVVM com Riverpod) |
| `lib/shared/` | Banco de dados, segurança, armazenamento, configurações, componentes gráficos |
| `packages/` | Plugins locais (`document_access`, `secure_clipboard`, `app_security`, `argon2_native`) e cópias modificadas de `kpasslib` e `flutter_secure_storage` |
| `test/`, `integration_test/` | Testes de unidade, widget e integração |

### Origens e créditos

O projeto nasceu do trabalho em [Keepass2Android](https://github.com/PhilippC/keepass2android), de Philipp Crocoll e colaboradores, dos quais parte do código e dos comportamentos são derivados. KeePassMobile continua seu desenvolvimento com uma interface redesenhada e recursos próprios.

KeePassMobile não é afiliado ao KeePass ou Keepass2Android.

### Licença

[GPLv3](LICENSE). Componentes de terceiros e suas atribuições e licenças em [AVISO](NOTICE).

---

<a id="lang-tr"></a>

## Türkçe

KeePassMobile, Flutter'da geliştirilmiş, kimlik bilgilerinizi oluşturmak, düzenlemek ve kontrol etmek için yenilenmiş bir arayüze ve entegre araçlara sahip, KeePass veritabanları için bir şifre yöneticisidir.

Verileriniz, KeePass, KeePassXC ve Keepass2Android ile uyumlu, şifrelenmiş bir KDBX veritabanında kalır. Çevrimdışı kullanılabilirlik ve senkronizasyonla yerel dosyalarla çalışabilir veya WebDAV ya da SFTP sunucunuza bağlanabilirsiniz.

İlk dağıtım Android için planlanmaktadır. Proje iOS uygulamasını da içerir; iOS dağıtımı ve iOS’ta kimlik bilgilerinin otomatik doldurulması daha sonraki bir aşama için planlanmaktadır.

### Öne Çıkanlar

- **Bir girişi açmadan şifreler oluşturun.** Alttaki gezinme çubuğundan erişilebilen Oluştur sekmesi, şifreler ve parola cümleleri oluşturmanıza, bunları kopyalamanıza veya seçilen grupta yeni bir kimlik bilgisi olarak kaydetmenize olanak tanır.
- **Kimlik bilgilerinizi kontrol edin.** Kontrol sekmesi, zayıf ve yeniden kullanılan şifreleri tanımlar ve güncellenecek girişleri açmanıza olanak tanır. Ek koruma alanları ayrı bir bölümde analiz edilmektedir. Denetim yereldir: Şifreleri harici hizmetlere göndermeden değerlendirir ve güvenliği ihlal edilmiş kimlik bilgilerinin bulunduğu arşivlere başvurmaz.
- **İhtiyacınız olanı hızlı bir şekilde bulun.** Yer işaretleri, arama ve en son şifreler, sık kullanılan kimlik bilgilerine erişmenizi sağlar.
- **Girişleri istediğiniz gibi düzenleyin.** Gruplar, etiketler, renkler, özel alanlar, yeniden kullanılabilir şablonlar ve çok öğeli işlemler veritabanınızı yönetmenize yardımcı olur.
- **Günlük kullanım için tasarlanmış bir arayüz.** Açık ve koyu temalar ve 21 dilde kullanılabilen arayüz ile Ana Sayfa, Oluştur, Kontrol ve Ayarlar arasında alt gezinme.
- **Uygulamayı şimdi keşfedin.** Dahil edilen demo veritabanı, özellikleri örnek verilerle test etmenize olanak tanır.

### Veritabanları ve özellikler

- Sistem seçiciyi (Android Depolama Erişim Çerçevesi, iOS Dosyaları) kullanarak KDBX 3.1, 4.0 ve 4.1 veritabanlarını açma ve orijinal dosyaya kaydetme
- AES-256, ChaCha20 ve Twofish şifreleri; KDF Argon2d/Argon2id ve AES-KDF
- Şifreli ana anahtar, anahtar dosyası (ayrıca XML v2 `.keyx`) veya her ikisi
- Veritabanı oluşturun, ana anahtarı değiştirin ve şifrelenmiş bir KDBX kopyasını dışa aktarın
- Grupları ve girişleri, son kullanma tarihini, simgeleri, geçmişi, ekleri ve çöp kutusunu yönetin
- EFF Large Wordlist
- TOTP kodları, çevrimdışı QR taraması veya manuel adres girişi yoluyla yapılandırılabilir `otpauth://`
- Android’de kimlik bilgilerinin otomatik doldurulması
- WebDAV sunucusunda HTTPS üzerinden ve SFTP sunucusunda açma ve kaydetme
- Uzak veritabanları, çevrimdışı kullanım ve uygulamaya geri dönerken senkronizasyon için şifrelenmiş yerel önbellek KDBX
- Diğer uygulamalar tarafından yapılan değişiklikleri tespit edin ve kaydederek birleştirin

### Gizlilik ve koruma

[Gizlilik Politikası](https://al3x1n0.github.io/KeePassMobile/privacy/).

Telemetri yok. Ağ bağlantıları, kullanıcı tarafından seçilen depolama alanıyla sınırlıdır.

- Anahtar Deposu/Anahtarlık'ta saklanan türetilmiş anahtarla biyometrik kilit açma
- Yapılandırılan zaman aşımından sonra panonun otomatik olarak temizlenmesi
- Ekran görüntüleri ve kayıtlara karşı ekran koruması, yapılandırılabilir
- Arka plan kilidi seçeneğiyle birlikte boşta kalma ve ekran kapalı kilidi
- Girilen verileri öğrenmeden klavye yapılandırıldı
- Sürüm sürümlerinde, root erişimli veya jailbreakli cihazlarda engelleme

Bir güvenlik açığını bildirmek için [SECURITY.md](SECURITY.md) dosyasını okuyun: herkese açık bir konu açmayın.

### Derleme

Sunum [FVM](https://fvm.app): Flutter sürümü `.fvmrc`'de düzeltildi.

```sh
fvm install
fvm flutter pub get
fvm flutter analyze
fvm flutter test
fvm flutter build apk --release      # Android
fvm flutter build ios --release      # iOS (an Apple team is required for signing)
```

iOS için geliştirme ekibinizi Xcode'da (`ios/Runner.xcworkspace`) ayarlayın. Android sürümü derlemeleri, `android/local.properties` (`release.storeFile`, `release.storePassword`, `release.keyAlias`, `release.keyPassword`) konumunda yerel olarak yapılandırılmış bir imzalama anahtarı gerektirir. Anahtarınızı ve kimlik bilgilerinizi güvenli bir yerde saklayın; bunları depoya dahil etmeyin.

Geliştirme cihazlarında test yapmak için `--dart-define=KPM_DEVICE_TEST=true` kullanılabilir: sürümde ekran korumasını devre dışı bırakır ve geliştirici ve hata ayıklayıcı seçenekleri kontrollerini yok sayar. Bu işarete sahip derlemeler dağıtım amaçlı değildir.

### Yapı

| Yol | İçindekiler |
|---|---|
| `lib/app/` | Önyükleme, yönlendirici, oturum ve cihaz güvenliği |
| `lib/features/` | Ekranlar ve özellikler (Riverpod ile MVVM) |
| `lib/shared/` | Veritabanı, güvenlik, depolama, ayarlar, grafik bileşenleri |
| `packages/` | Yerel eklentiler (`document_access`, `secure_clipboard`, `app_security`, `argon2_native`) ve `kpasslib` ile `flutter_secure_storage` |
| `test/`, `integration_test/` | Birim, widget ve entegrasyon testleri |

### Kökenler ve katkılar

Proje, kodun ve davranışların türetildiği [Philipp Crocoll](https://github.com/PhilippC/keepass2android) ve katkıda bulunanların Philipp Crocoll üzerinde yaptığı çalışmadan doğdu. KeePassMobile, yeniden tasarlanan arayüzü ve kendine has özellikleriyle gelişimini sürdürüyor.

KeePassMobile'ın KeePass veya Keepass2Android ile bağlantısı yoktur.

### Lisans

[GPLv3](LICENSE). [NOTICE](NOTICE)'da üçüncü taraf bileşenler ve bunların nitelikleri ve lisansları.

---

<a id="lang-vi"></a>

## Tiếng Việt

KeePassMobile là trình quản lý mật khẩu cho cơ sở dữ liệu KeePass, được phát triển trong Flutter, với giao diện được đổi mới và các công cụ tích hợp để tạo, sắp xếp và kiểm soát thông tin xác thực của bạn.

Dữ liệu của bạn vẫn nằm trong cơ sở dữ liệu KDBX được mã hóa, tương thích với KeePass, KeePassXC và Keepass2Android. Bạn có thể làm việc với các tệp cục bộ hoặc kết nối với máy chủ WebDAV hoặc SFTP của mình với tính khả dụng và đồng bộ hóa ngoại tuyến.

Đợt phân phối đầu tiên được dự kiến cho Android. Dự án cũng bao gồm ứng dụng iOS; việc phân phối cho iOS và tự động điền thông tin đăng nhập trên iOS được dự kiến ở giai đoạn sau.

### Điểm nổi bật

- **Tạo mật khẩu mà không cần mở mục nhập.** Tab Tạo, có thể truy cập từ thanh điều hướng phía dưới, cho phép bạn tạo mật khẩu và cụm mật khẩu, sao chép hoặc lưu chúng làm thông tin xác thực mới trong nhóm đã chọn.
- **Kiểm tra thông tin xác thực của bạn.** Tab Kiểm tra xác định các mật khẩu yếu và được sử dụng lại, đồng thời cho phép bạn mở các mục để cập nhật. Các trường bảo vệ bổ sung được phân tích trong một phần riêng biệt. Quyền kiểm soát mang tính cục bộ: nó đánh giá mật khẩu mà không gửi chúng đến các dịch vụ bên ngoài và không tham khảo kho lưu trữ thông tin xác thực bị xâm phạm.
- **Tìm thấy những gì bạn cần một cách nhanh chóng.** Dấu trang, tìm kiếm và mật khẩu gần đây cung cấp cho bạn quyền truy cập vào thông tin xác thực được sử dụng thường xuyên.
- **Sắp xếp các mục theo cách của bạn.** Nhóm, thẻ, màu sắc, trường tùy chỉnh, mẫu có thể sử dụng lại và thao tác nhiều mục giúp quản lý cơ sở dữ liệu của bạn.
- **Giao diện được thiết kế để sử dụng hàng ngày.** Điều hướng dưới cùng giữa Trang chủ, Tạo, Điều khiển và Cài đặt, với giao diện và giao diện sáng và tối có sẵn bằng 21 ngôn ngữ.
- **Khám phá ứng dụng ngay bây giờ.** Cơ sở dữ liệu demo đi kèm cho phép bạn kiểm tra các tính năng bằng dữ liệu mẫu.

### Cơ sở dữ liệu và tính năng

- Mở và lưu cơ sở dữ liệu KDBX 3.1, 4.0 và 4.1 vào tệp gốc bằng bộ chọn hệ thống (Khung truy cập lưu trữ Android, Tệp iOS)
- AES-256, ChaCha20 và Twofish; KDF Argon2d/Argon2id và AES-KDF
- Khóa chính có mật khẩu, tệp khóa (cũng là XML v2 `.keyx`) hoặc cả hai
- Tạo cơ sở dữ liệu, thay đổi khóa chính và xuất bản sao KDBX
- Quản lý nhóm và mục nhập, thời hạn sử dụng, biểu tượng, lịch sử, tệp đính kèm và thùng rác
- Trình tạo cụm mật khẩu và mật khẩu có thể định cấu hình dựa trên EFF Large Wordlist
- Mã TOTP, có thể định cấu hình thông qua quét QR ngoại tuyến hoặc nhập địa chỉ thủ công `otpauth://`
- Tự động điền thông tin đăng nhập trên Android
- Mở và lưu trên máy chủ WebDAV qua HTTPS và trên máy chủ SFTP
- Bộ đệm cục bộ KDBX được mã hóa cho cơ sở dữ liệu từ xa, sử dụng ngoại tuyến và đồng bộ hóa khi quay lại ứng dụng
- Phát hiện các thay đổi được thực hiện bởi các ứng dụng khác và hợp nhất khi lưu

### Quyền riêng tư và bảo vệ

[Chính sách quyền riêng tư](https://al3x1n0.github.io/KeePassMobile/privacy/).

Không có phép đo từ xa. Kết nối mạng bị giới hạn ở bộ nhớ do người dùng chọn.

- Mở khóa sinh trắc học bằng khóa dẫn xuất được lưu trong Kho khóa/Móc khóa
- Tự động xóa bảng tạm sau khi hết thời gian định cấu hình
- Bảo vệ màn hình khỏi ảnh chụp màn hình và bản ghi, có thể định cấu hình
- Khóa khi ở chế độ chờ và tắt màn hình, với tùy chọn khóa trong nền
- Bàn phím được định cấu hình mà không cần tìm hiểu dữ liệu đã nhập
- Trong các bản phát hành, hãy chặn trên các thiết bị đã root hoặc đã bẻ khóa

Để báo cáo lỗ hổng, hãy đọc [SECURITY.md](SECURITY.md): không mở một vấn đề công khai.

### Biên dịch

Phục vụ [FVM](https://fvm.app): Phiên bản Flutter được sửa trong `.fvmrc`.

```sh
fvm install
fvm flutter pub get
fvm flutter analyze
fvm flutter test
fvm flutter build apk --release      # Android
fvm flutter build ios --release      # iOS (an Apple team is required for signing)
```

Đối với iOS, hãy thiết lập nhóm phát triển của bạn trong Xcode (`ios/Runner.xcworkspace`). Bản phát hành Android yêu cầu khóa ký được định cấu hình cục bộ trong `android/local.properties` (`release.storeFile`, `release.storePassword`, `release.keyAlias`, `release.keyPassword`). Giữ chìa khóa và thông tin xác thực của bạn ở nơi an toàn; không đưa chúng vào kho lưu trữ.

Để thử nghiệm trên các thiết bị phát triển, `--dart-define=KPM_DEVICE_TEST=true` có sẵn: khi phát hành, nó vô hiệu hóa tính năng bảo vệ màn hình và bỏ qua việc kiểm tra các tùy chọn của nhà phát triển và trình gỡ lỗi. Các bản dựng có cờ này không nhằm mục đích phân phối.

### Cấu trúc

| Đường dẫn | Nội dung |
|---|---|
| `lib/app/` | Bảo mật khởi động, bộ định tuyến, phiên và thiết bị |
| `lib/features/` | Màn hình và tính năng (MVVM với Riverpod) |
| `lib/shared/` | Cơ sở dữ liệu, bảo mật, lưu trữ, cài đặt, thành phần đồ họa |
| `packages/` | Các plugin cục bộ (`document_access`, `secure_clipboard`, `app_security`, `argon2_native`) và các bản sao đã sửa đổi của `kpasslib` và `flutter_secure_storage` |
| `test/`, `integration_test/` | Kiểm tra đơn vị, tiện ích và tích hợp |

### Nguồn gốc và tín dụng

Dự án ra đời từ công việc trên [Keepass2Android](https://github.com/PhilippC/keepass2android), bởi Philipp Crocoll và những người đóng góp, từ đó bắt nguồn một phần của mã và hành vi. KeePassMobile tiếp tục phát triển với giao diện được thiết kế lại và các tính năng riêng.

KeePassMobile không liên kết với KeePass hoặc Keepass2Android.

### Giấy phép

[GPLv3](LICENSE). Các thành phần của bên thứ ba cũng như quyền tác giả và giấy phép của họ trong [NOTICE](NOTICE).

---

<a id="lang-ru"></a>

## Русский

KeePassMobile — это менеджер паролей для баз данных KeePass, разработанный на Flutter, с обновленным интерфейсом и интегрированными инструментами для создания, организации и контроля ваших учетных данных.

Ваши данные остаются в зашифрованной базе данных KDBX, совместимой с KeePass, KeePassXC и Keepass2Android. Вы можете работать с локальными файлами или подключаться к серверу WebDAV или SFTP с автономной доступностью и синхронизацией.

Первое распространение планируется на Android. Проект также включает приложение для iOS; распространение версии для iOS и автозаполнение учётных данных на iOS запланированы на более поздний этап.

### Основные моменты

- **Создавать пароли, не открывая запись.** Вкладка «Создать», доступная из нижней панели навигации, позволяет создавать пароли и кодовые фразы, копировать их или сохранять как новые учетные данные в выбранной группе.
- **Проверьте свои учетные данные.** Вкладка «Проверка» определяет слабые и повторно используемые пароли и позволяет открывать записи для обновления. Дополнительные защитные поля рассмотрены в отдельном разделе. Контроль локальный: он оценивает пароли, не отправляя их во внешние службы, и не обращается к архивам скомпрометированных учетных данных.
- **Быстро находите то, что вам нужно.** Закладки, поиск и недавние пароли дают вам доступ к часто используемым учетным данным.
- **Упорядочивайте записи по своему усмотрению.** Группы, теги, цвета, настраиваемые поля, шаблоны многократного использования и операции с несколькими элементами помогают управлять базой данных.
- **Интерфейс, предназначенный для повседневного использования.** Нижняя навигация между главным меню, созданием, управлением и настройками, со светлыми и темными темами и интерфейсом, доступным на 21 языке.
- **Изучите приложение прямо сейчас.** Включенная демонстрационная база данных позволяет протестировать функции с помощью образцов данных.

### Базы данных и функции

- Открытие и сохранение баз данных KDBX 3.1, 4.0 и 4.1 в исходный файл с помощью системного селектора (Android Storage Access Framework, файлы iOS)
- AES-256, ChaCha20 и Twofish; KDF Argon2d/Argon2id и AES-KDF
- Главный ключ с паролем, файлом ключа (также XML v2 `.keyx`) или и тем, и другим
- Создать базу данных, изменить главный ключ и экспортировать зашифрованную копию KDBX
- Управление группами и записями, сроком действия, значками, историей, вложениями и корзиной
- Настраиваемый генератор паролей и парольных фраз на основе EFF Large Wordlist
- Коды TOTP, настраиваемые с помощью автономного сканирования QR или ввода адреса вручную `otpauth://`
- Автозаполнение учётных данных на Android
- Открытие и сохранение на сервере WebDAV через HTTPS и на сервере SFTP
- Локальный кеш KDBX зашифрован для удаленных баз данных, автономного использования и синхронизации при возврате в приложение
- Обнаруживать изменения, внесенные другими приложениями, и объединять их при сохранении

### Конфиденциальность и защита

[Политика конфиденциальности](https://al3x1n0.github.io/KeePassMobile/privacy/).

Нет телеметрии. Сетевые подключения ограничены объемом памяти, выбранным пользователем.

- Биометрическая разблокировка с помощью производного ключа, хранящегося в хранилище ключей/связке ключей
- Автоматическая очистка буфера обмена после настроенного таймаута
- Защита экрана от снимков экрана и записей, настраиваемая
- Блокировка в режиме ожидания и при выключенном экране с возможностью блокировки в фоновом режиме
- Клавиатура настроена без изучения вводимых данных
- В выпускных сборках блокировать на устройствах с root-правами или взломанными устройствами

Чтобы сообщить об уязвимости, прочтите [SECURITY.md](SECURITY.md): не открывайте общедоступную проблему.

### Компиляция

Обслуживание [FVM](https://fvm.app): версия Flutter исправлена в `.fvmrc`.

```sh
fvm install
fvm flutter pub get
fvm flutter analyze
fvm flutter test
fvm flutter build apk --release      # Android
fvm flutter build ios --release      # iOS (an Apple team is required for signing)
```

Для iOS настройте свою команду разработчиков в Xcode (`ios/Runner.xcworkspace`). Для сборок выпусков Android требуется ключ подписи, настроенный локально в `android/local.properties` (`release.storeFile`, `release.storePassword`, `release.keyAlias`, `release.keyPassword`). Храните ключ и учетные данные в надежном месте; не включайте их в репозиторий.

Для тестирования на устройствах разработки доступен `--dart-define=KPM_DEVICE_TEST=true`: в выпуске он отключает защиту экрана и игнорирует проверки параметров разработчика и отладчика. Сборки с этим флагом не предназначены для распространения.

### Структура

| Путь | Содержание |
|---|---|
| `lib/app/` | Безопасность загрузки, маршрутизатора, сеанса и устройства |
| `lib/features/` | Экраны и функции (MVVM с Riverpod) |
| `lib/shared/` | База данных, безопасность, хранилище, настройки, графические компоненты |
| `packages/` | Локальные плагины (`document_access`, `secure_clipboard`, `app_security`, `argon2_native`) и модифицированные копии `kpasslib` и `flutter_secure_storage` |
| `test/`, `integration_test/` | Модульные тесты, виджеты и интеграционные тесты |

### Происхождение и авторы

Проект родился в результате работы над [Keepass2Android](https://github.com/PhilippC/keepass2android) Philipp Crocoll и его участниками, от которых взята часть кода и поведения. KeePassMobile продолжает развитие, предлагая обновленный интерфейс и собственные функции.

KeePassMobile не связан с KeePass или Keepass2Android.

### Лицензия

[GPLv3](LICENSE). Сторонние компоненты, их авторство и лицензии в [ПРИМЕЧАНИИ](NOTICE).

---

<a id="lang-ur"></a>

## اردو

<div dir="rtl" lang="ur">

KeePassMobile KeePass ڈیٹابیسز کے لیے ایک پاس ورڈ مینیجر ہے، جو Flutter میں تیار کیا گیا ہے، جس میں ایک تجدید شدہ انٹرفیس اور مربوط ٹولز ہیں تاکہ آپ کی اسناد کو تخلیق، منظم اور کنٹرول کیا جا سکے۔

آپ کا ڈیٹا ایک خفیہ کردہ KDBX ڈیٹا بیس میں رہتا ہے، جو KeePass، KeePassXC اور Keepass2Android کے ساتھ مطابقت رکھتا ہے۔ آپ مقامی فائلوں کے ساتھ کام کر سکتے ہیں یا اپنے WebDAV یا SFTP سرور سے منسلک ہو سکتے ہیں، آف لائن دستیابی اور مطابقت پذیری کے ساتھ۔

پہلی تقسیم Android کے لیے منصوبہ بند ہے۔ منصوبے میں iOS ایپ بھی شامل ہے؛ iOS پر تقسیم اور وہاں اسناد کی خودکار تکمیل بعد کے مرحلے کے لیے منصوبہ بند ہیں۔

### ہائی لائٹس

- **انٹری کھولے بغیر پاس ورڈ بنائیں۔** جنریٹ ٹیب، جو نچلے نیویگیشن بار سے قابل رسائی ہے، آپ کو پاس ورڈز اور پاسفریز بنانے، انہیں کاپی کرنے یا منتخب کردہ گروپ میں ایک نئی سند کے طور پر محفوظ کرنے کی اجازت دیتا ہے۔
- **اپنے اسناد کی جانچ کریں۔** چیک ٹیب کمزور اور دوبارہ استعمال شدہ پاس ورڈز کی نشاندہی کرتا ہے اور آپ کو اپ ڈیٹ کرنے کے لیے اندراجات کھولنے کی اجازت دیتا ہے۔ اضافی حفاظتی شعبوں کا الگ الگ حصے میں تجزیہ کیا جاتا ہے۔ کنٹرول مقامی ہے: یہ پاس ورڈز کو بیرونی خدمات کو بھیجے بغیر جانچتا ہے اور سمجھوتہ شدہ اسناد کے آرکائیوز سے مشورہ نہیں کرتا ہے۔
- **اپنی ضرورت کو تیزی سے تلاش کریں۔** بُک مارکس، تلاش اور حالیہ پاس ورڈز آپ کو اکثر استعمال ہونے والی اسناد تک رسائی فراہم کرتے ہیں۔
- **انٹریز کو اپنے طریقے سے ترتیب دیں۔** گروپس، ٹیگز، رنگ، کسٹم فیلڈز، دوبارہ قابل استعمال ٹیمپلیٹس، اور ملٹی آئٹم آپریشنز آپ کے ڈیٹا بیس کو منظم کرنے میں مدد کرتے ہیں۔
- **روزمرہ کے استعمال کے لیے ڈیزائن کیا گیا ایک انٹرفیس۔** 21 زبانوں میں دستیاب ہلکے اور گہرے تھیمز اور انٹرفیس کے ساتھ ہوم، جنریٹ، کنٹرول اور سیٹنگز کے درمیان نیچے نیویگیشن۔
- **ابھی ایپ کو دریافت کریں۔** ایک شامل ڈیمو ڈیٹا بیس آپ کو نمونہ ڈیٹا کے ساتھ خصوصیات کی جانچ کرنے کی اجازت دیتا ہے۔

### ڈیٹا بیسز اور فیچرز

- سسٹم سلیکٹر (Android Storage Access Framework, iOS Files) کا استعمال کرتے ہوئے KDBX 3.1، 4.0، اور 4.1 ڈیٹا بیس کو اصل فائل میں کھولنا اور محفوظ کرنا
- AES-256, ChaCha20، اور Twofish سائفرز؛ KDF Argon2d/Argon2id اور AES-KDF
- پاس ورڈ کے ساتھ ماسٹر کلید، کلیدی فائل (XML v2 `.keyx` بھی) یا دونوں
- ڈیٹا بیس بنائیں، ماسٹر کلید تبدیل کریں، اور ایک خفیہ کردہ KDBX کاپی برآمد کریں
- گروپ اور اندراجات، میعاد ختم ہونے، شبیہیں، تاریخ، منسلکات اور ردی کی ٹوکری کا نظم کریں
- EFF Large Wordlist
- TOTP کوڈز، آف لائن QR اسکین یا دستی ایڈریس کے اندراج کے ذریعے قابل ترتیب `otpauth://`
- Android پر اسناد کی خودکار تکمیل
- HTTPS اور SFTP سرور کے ذریعے WebDAV سرور پر کھولنا اور محفوظ کرنا
- مقامی کیشے KDBX ایپ پر واپس آنے پر ریموٹ ڈیٹا بیس، آف لائن استعمال اور مطابقت پذیری کے لیے خفیہ کردہ
- دیگر ایپس کی طرف سے کی گئی تبدیلیوں کا پتہ لگائیں اور محفوظ پر ضم کریں

### رازداری اور تحفظ

[رازداری کی پالیسی](https://al3x1n0.github.io/KeePassMobile/privacy/)۔

کوئی ٹیلی میٹری نہیں۔ نیٹ ورک کنکشن صارف کے منتخب کردہ اسٹوریج تک محدود ہیں۔

- کی اسٹور/کیچین میں رکھی گئی اخذ کردہ کلید کے ساتھ بائیو میٹرک انلاکنگ
- کنفیگر شدہ ٹائم آؤٹ کے بعد کلپ بورڈ کی خودکار کلیئرنگ
- اسکرین شاٹس اور ریکارڈنگز سے اسکرین کا تحفظ، قابل ترتیب
- بیکار اور اسکرین آف لاک، بیک گراؤنڈ لاک آپشن کے ساتھ
- درج کردہ ڈیٹا کو سیکھے بغیر کی بورڈ تشکیل دیا گیا
- ریلیز کی تعمیر میں، جڑوں یا جیل ٹوٹے ہوئے آلات پر بلاک کریں

کسی خطرے کی اطلاع دینے کے لیے [SECURITY.md](SECURITY.md) پڑھیں: عوامی مسئلہ نہ کھولیں۔

### تالیف

سروس کریں [FVM](https://fvm.app): فلٹر ورژن کو `.fvmrc` میں طے کیا گیا ہے۔

```sh
fvm install
fvm flutter pub get
fvm flutter analyze
fvm flutter test
fvm flutter build apk --release      # Android
fvm flutter build ios --release      # iOS (an Apple team is required for signing)
```

iOS کے لیے اپنی ڈیولپمنٹ ٹیم کو Xcode (`ios/Runner.xcworkspace`) میں ترتیب دیں۔ اینڈرائیڈ ریلیز کی تعمیر کے لیے ایک سائننگ کلید کی ضرورت ہوتی ہے جو مقامی طور پر `android/local.properties` (`release.storeFile`, `release.storePassword`, `release.keyAlias`, `release.keyPassword`) میں ترتیب دی گئی ہو۔ اپنی کلید اور اسناد کو محفوظ جگہ پر رکھیں؛ انہیں ذخیرہ میں شامل نہ کریں۔

ترقیاتی آلات پر جانچ کے لیے، `--dart-define=KPM_DEVICE_TEST=true` دستیاب ہے: ریلیز میں یہ اسکرین کے تحفظ کو غیر فعال کر دیتا ہے اور ڈویلپر اور ڈیبگر کے اختیارات کی جانچ کو نظر انداز کر دیتا ہے۔ اس جھنڈے والی عمارتیں تقسیم کے لیے نہیں ہیں۔

### سٹرکچر

| راستہ | مواد |
|---|---|
| `lib/app/` | بوٹ، روٹر، سیشن اور ڈیوائس سیکیورٹی |
| `lib/features/` | اسکرین اور خصوصیات (MVVM with Riverpod) |
| `lib/shared/` | ڈیٹا بیس، سیکورٹی، اسٹوریج، سیٹنگز، گرافکس کے اجزاء |
| `packages/` | مقامی پلگ ان (`document_access`, `secure_clipboard`, `app_security`, `argon2_native`) اور `kpasslib` اور `flutter_secure_storage` کی ترمیم شدہ کاپیاں |
| `test/`, `integration_test/` | یونٹ، ویجیٹ، اور انضمام کے ٹیسٹ |

### اصل اور کریڈٹ

یہ پروجیکٹ [Keepass2Android](https://github.com/PhilippC/keepass2android) پر Philipp Crocoll اور تعاون کنندگان کے کام سے پیدا ہوا تھا، جس سے کوڈ اور طرز عمل کا حصہ اخذ کیا گیا ہے۔ KeePassMobile ایک نئے ڈیزائن کردہ انٹرفیس اور اپنی خصوصیات کے ساتھ اپنی ترقی جاری رکھے ہوئے ہے۔

KeePassMobile KeePass یا Keepass2Android سے وابستہ نہیں ہے۔

### لائسنس

[GPLv3](LICENSE)۔ [NOTICE](NOTICE) میں فریق ثالث کے اجزاء اور ان کے انتساب اور لائسنس۔

</div>

---

<a id="lang-ar"></a>

## العربية

<div dir="rtl" lang="ar">

KeePassMobile هو مدير كلمات مرور لقواعد بيانات KeePass، تم تطويره في Flutter، مع واجهة متجددة وأدوات متكاملة لإنشاء بيانات الاعتماد الخاصة بك وتنظيمها والتحكم فيها.

تظل بياناتك في قاعدة بيانات مشفرة KDBX، متوافقة مع KeePass، وKeePassXC، وKepass2Android. يمكنك العمل مع الملفات المحلية أو الاتصال بخادم WebDAV أو خادم SFTP، مع توفر المزامنة دون اتصال بالإنترنت.

من المقرر أن يكون التوزيع الأول على Android. يتضمن المشروع تطبيق iOS أيضًا؛ ومن المقرر توزيع إصدار iOS والتعبئة التلقائية لبيانات الاعتماد عليه في مرحلة لاحقة.

### الإضاءات

- **إنشاء كلمات مرور دون فتح إدخال.** تتيح لك علامة التبويب "إنشاء"، التي يمكن الوصول إليها من شريط التنقل السفلي، إنشاء كلمات مرور وعبارات مرور، أو نسخها أو حفظها كبيانات اعتماد جديدة في المجموعة المختارة.
- **تحقق من بيانات الاعتماد الخاصة بك.** تحدد علامة التبويب "التحقق" كلمات المرور الضعيفة والمعاد استخدامها وتسمح لك بفتح الإدخالات للتحديث. يتم تحليل مجالات الحماية الإضافية في قسم منفصل. التحكم محلي: فهو يقيم كلمات المرور دون إرسالها إلى خدمات خارجية ولا يراجع أرشيفات بيانات الاعتماد المخترقة.
- **اعثر على ما تحتاجه بسرعة.** تمنحك الإشارات المرجعية والبحث وكلمات المرور الحديثة إمكانية الوصول إلى بيانات الاعتماد المستخدمة بشكل متكرر.
- **تنظيم الإدخالات بطريقتك.** تساعد المجموعات والعلامات والألوان والحقول المخصصة والقوالب القابلة لإعادة الاستخدام والعمليات متعددة العناصر في إدارة قاعدة البيانات الخاصة بك.
- **واجهة مصممة للاستخدام اليومي.** التنقل السفلي بين الصفحة الرئيسية والإنشاء والتحكم والإعدادات، مع السمات الفاتحة والداكنة والواجهة المتاحة بـ 21 لغة.
- **استكشف التطبيق الآن.** تتيح لك قاعدة البيانات التجريبية المضمنة اختبار الميزات باستخدام نماذج البيانات.

### قواعد البيانات والميزات

- فتح وحفظ قواعد بيانات KDBX 3.1 و4.0 و4.1 إلى الملف الأصلي باستخدام محدد النظام (Android Storage Access Framework، وملفات iOS)
- AES-256، وChaCha20، وTwofish الأصفار؛ KDF Argon2d/Argon2id وAES-KDF
- مفتاح رئيسي بكلمة مرور، أو ملف مفتاح (أيضًا XML v2 `.keyx`) أو كليهما
- إنشاء قاعدة بيانات، وتغيير المفتاح الرئيسي، وتصدير نسخة مشفرة من KDBX
- إدارة المجموعات والإدخالات وانتهاء الصلاحية والأيقونات والسجل والمرفقات والمهملات
- كلمة مرور قابلة للتكوين ومولد عبارة المرور استنادًا إلى EFF Large Wordlist
- رموز TOTP، قابلة للتكوين عبر مسح QR دون الاتصال بالإنترنت أو إدخال العنوان يدويًا `otpauth://`
- التعبئة التلقائية لبيانات الاعتماد على Android
- الفتح والحفظ على خادم WebDAV عبر HTTPS وعلى خادم SFTP
- ذاكرة التخزين المؤقت المحلية KDBX مشفرة لقواعد البيانات البعيدة والاستخدام دون اتصال بالإنترنت والمزامنة عند العودة إلى التطبيق
- اكتشف التغييرات التي تجريها التطبيقات الأخرى وادمجها عند الحفظ

### الخصوصية والحماية

[سياسة الخصوصية](https://al3x1n0.github.io/KeePassMobile/privacy/).

لا يوجد قياس عن بعد. تقتصر اتصالات الشبكة على مساحة التخزين التي يختارها المستخدم.

- فتح القفل البيومتري باستخدام المفتاح المشتق المحفوظ في Keystore/Keychain
- المسح التلقائي للحافظة بعد انتهاء المهلة المحددة
- حماية الشاشة من لقطات الشاشة والتسجيلات، قابلة للتهيئة
- قفل وضع الخمول وقفل الشاشة، مع خيار قفل الخلفية
- تم تكوين لوحة المفاتيح دون التعرف على البيانات المدخلة
- في إصدارات الإصدار، قم بالحظر على الأجهزة التي تم الوصول إلى الجذر أو كسر حمايتها

للإبلاغ عن ثغرة أمنية، اقرأ [SECURITY.md](SECURITY.md): لا تفتح مشكلة عامة.

### التجميع

عرض [FVM](https://fvm.app): تم إصلاح إصدار Flutter في `.fvmrc`.

```sh
fvm install
fvm flutter pub get
fvm flutter analyze
fvm flutter test
fvm flutter build apk --release      # Android
fvm flutter build ios --release      # iOS (an Apple team is required for signing)
```

بالنسبة لنظام التشغيل iOS، قم بإعداد فريق التطوير الخاص بك في Xcode (`ios/Runner.xcworkspace`). تتطلب إصدارات Android مفتاح توقيع تم تكوينه محليًا في `android/local.properties` (`release.storeFile`، `release.storePassword`، `release.keyAlias`، `release.keyPassword`). احتفظ بمفتاحك وبيانات اعتمادك في مكان آمن؛ لا تقم بتضمينها في المستودع.

للاختبار على أجهزة التطوير، يتوفر `--dart-define=KPM_DEVICE_TEST=true`: في الإصدار، يقوم بتعطيل حماية الشاشة ويتجاهل عمليات التحقق من خيارات المطور ومصحح الأخطاء. الإصدارات التي تحمل هذه العلامة غير مخصصة للتوزيع.

### البنية

| المسار | المحتويات |
|---|---|
| `lib/app/` | أمان التمهيد وجهاز التوجيه والجلسة والجهاز |
| `lib/features/` | الشاشات والميزات (MVVM مع Riverpod) |
| `lib/shared/` | قاعدة البيانات، الأمان، التخزين، الإعدادات، مكونات الرسومات |
| `packages/` | المكونات الإضافية المحلية (`document_access`، `secure_clipboard`، `app_security`، `argon2_native`) والنسخ المعدلة من `kpasslib` و`flutter_secure_storage` |
| `test/`، `integration_test/` | اختبارات الوحدة والقطعة والتكامل |

### الأصول والاعتمادات

نشأ المشروع من العمل على [Keepass2Android](https://github.com/PhilippC/keepass2android)، بواسطة Philipp Crocoll والمساهمين، والذي تم اشتقاق جزء من التعليمات البرمجية والسلوكيات منه. يواصل KeePassMobile تطويره من خلال واجهة مُعاد تصميمها وميزاته الخاصة.

لا ينتمي KeePassMobile إلى KeePass أو Keepass2Android.

### الترخيص

[GPLv3](LICENSE). مكونات الجهات الخارجية وصلاحياتها وتراخيصها في [إشعار](NOTICE).

</div>

---

<a id="lang-fa"></a>

## فارسی

<div dir="rtl" lang="fa">

KeePassMobile یک مدیر رمز عبور برای پایگاه های داده KeePass است که در Flutter توسعه یافته است، با یک رابط جدید و ابزارهای یکپارچه برای تولید، سازماندهی و کنترل اعتبار شما.

داده های شما در پایگاه داده KDBX رمزگذاری شده، سازگار با KeePass، KeePassXC و Keepass2Android باقی می مانند. می‌توانید با فایل‌های محلی کار کنید یا به سرور WebDAV یا SFTP خود، با در دسترس بودن و همگام‌سازی آفلاین، متصل شوید.

نخستین عرضه برای Android برنامه‌ریزی شده است. این پروژه برنامهٔ iOS را هم شامل می‌شود؛ عرضهٔ نسخهٔ iOS و تکمیل خودکار اطلاعات ورود در آن برای مرحله‌ای بعد برنامه‌ریزی شده‌اند.

### نکات برجسته

- **گذرواژه‌ها را بدون باز کردن ورودی ایجاد کنید.** برگه Generate که از نوار پیمایش پایین قابل دسترسی است، به شما امکان می‌دهد گذرواژه‌ها و عبارت‌های عبور ایجاد کنید، آن‌ها را کپی کنید یا به‌عنوان یک اعتبار جدید در گروه انتخابی ذخیره کنید.
- **اطلاعات اعتباری خود را بررسی کنید.** برگه بررسی رمزهای عبور ضعیف و استفاده مجدد را شناسایی می کند و به شما امکان می دهد ورودی ها را برای به روز رسانی باز کنید. زمینه های حفاظتی اضافی در بخش جداگانه ای تجزیه و تحلیل می شوند. کنترل محلی است: گذرواژه‌ها را بدون ارسال آنها به سرویس‌های خارجی ارزیابی می‌کند و بایگانی اعتبارنامه‌های در معرض خطر را بررسی نمی‌کند.
- **آنچه را که نیاز دارید به سرعت پیدا کنید.** نشانک‌ها، جستجو و گذرواژه‌های اخیر به شما امکان دسترسی به اعتبارنامه‌های پرکاربرد را می‌دهند.
- **ورودی‌ها را به روش خود سازماندهی کنید.** گروه‌ها، برچسب‌ها، رنگ‌ها، فیلدهای سفارشی، الگوهای قابل استفاده مجدد و عملیات چند موردی به مدیریت پایگاه داده شما کمک می‌کنند.
- **واسطی که برای استفاده روزمره طراحی شده است.** پیمایش پایین بین صفحه اصلی، تولید، کنترل و تنظیمات، با تم‌های روشن و تاریک و رابط موجود به ۲۱ زبان.
- **اکنون برنامه را کاوش کنید.** یک پایگاه داده نمایشی همراه به شما امکان می‌دهد ویژگی‌ها را با داده‌های نمونه آزمایش کنید.

### پایگاه‌های داده و ویژگی‌ها

- باز کردن و ذخیره پایگاه‌های داده KDBX 3.1، 4.0 و 4.1 در فایل اصلی با استفاده از انتخابگر سیستم (Android Storage Access Framework، فایل‌های iOS)
- AES-256، ChaCha20 و Twofish. KDF Argon2d/Argon2id و AES-KDF
- کلید اصلی با رمز عبور، فایل کلید (همچنین XML v2 `.keyx`) یا هر دو
- ایجاد پایگاه داده، تغییر کلید اصلی، و صادر کردن یک KDBX کپی رمزگذاری شده
- مدیریت گروه‌ها و ورودی‌ها، انقضا، نمادها، تاریخچه، پیوست‌ها و حذف‌شده‌ها
- قالب رمز عبور و عبارت عبور قابل تنظیم بر اساس EFF Large Wordlist
- کدهای TOTP، قابل تنظیم از طریق اسکن QR آفلاین یا ورود دستی آدرس `otpauth://`
- تکمیل خودکار اطلاعات ورود در Android
- باز کردن و ذخیره در سرور WebDAV از طریق HTTPS و در سرور SFTP
- حافظه محلی KDBX رمزگذاری شده برای پایگاه داده های راه دور، استفاده آفلاین و همگام سازی هنگام بازگشت به برنامه
- تغییرات ایجاد شده توسط برنامه های دیگر را شناسایی کنید و در ذخیره ادغام کنید

### حریم خصوصی و حفاظت

[خط‌مشی رازداری](https://al3x1n0.github.io/KeePassMobile/privacy/).

بدون تله متری. اتصالات شبکه به فضای ذخیره سازی انتخاب شده توسط کاربر محدود می شود.

- باز کردن قفل بیومتریک با کلید مشتق شده در Keystore/Keychain
- پاک کردن خودکار کلیپ بورد پس از زمان تنظیم شده
- محافظت از صفحه نمایش در برابر اسکرین شات ها و ضبط شده، قابل تنظیم
- قفل غیرفعال و خاموش صفحه، با گزینه قفل پس‌زمینه
- صفحه کلید بدون یادگیری اطلاعات وارد شده پیکربندی شد
- در نسخه‌های انتشار، دستگاه‌های روت شده یا جیلبریک را مسدود کنید

برای گزارش آسیب‌پذیری [SECURITY.md](SECURITY.md) را بخوانید: مشکل عمومی را باز نکنید.

### کامپایل

خدمات [FVM](https://fvm.app): نسخه Flutter در `.fvmrc` رفع شده است.

```sh
fvm install
fvm flutter pub get
fvm flutter analyze
fvm flutter test
fvm flutter build apk --release      # Android
fvm flutter build ios --release      # iOS (an Apple team is required for signing)
```

برای iOS تیم توسعه خود را در Xcode راه اندازی کنید (`ios/Runner.xcworkspace`). نسخه‌های نسخه اندرویدی به یک کلید امضایی نیاز دارند که به صورت محلی در `android/local.properties` پیکربندی شده باشد (`release.storeFile`، `release.storePassword`، `release.keyAlias`، `release.keyPassword`). کلید و مدارک خود را در مکانی امن نگه دارید؛ آنها را در مخزن وارد نکنید.

برای آزمایش بر روی دستگاه‌های توسعه، `--dart-define=KPM_DEVICE_TEST=true` موجود است: در نسخه، حفاظت از صفحه را غیرفعال می‌کند و بررسی‌های گزینه‌های توسعه‌دهنده و اشکال‌زدا را نادیده می‌گیرد. ساختمان های دارای این پرچم برای توزیع در نظر گرفته نشده اند.

### ساختار

| مسیر | محتوا |
|---|---|
| `lib/app/` | راه‌اندازی، روتر، جلسه و امنیت دستگاه |
| `lib/features/` | صفحه‌ها و ویژگی‌ها (MVVM با Riverpod) |
| `lib/shared/` | پایگاه داده، امنیت، ذخیره سازی، تنظیمات، اجزای گرافیکی |
| `packages/` | افزونه‌های محلی (`document_access`، `secure_clipboard`، `app_security`، `argon2_native`) و نسخه‌های تغییر یافته `kpasslib` و `flutter_secure_storage` |
| `test/`، `integration_test/` | آزمون‌های واحد، ویجت و ادغام |

### منشاء و اعتبار

این پروژه از کار بر روی [Keepass2Android](https://github.com/PhilippC/keepass2android) توسط Philipp Crocoll و مشارکت‌کنندگان، کد و بخشی از آن مشتق شده است. KeePassMobile توسعه خود را با یک رابط طراحی مجدد و ویژگی های خاص خود ادامه می دهد.

KeePassMobile به KeePass یا Keepass2Android وابسته نیست.

### مجوز

[GPLv3](LICENSE). اجزای شخص ثالث و اسناد و مجوزهای آنها در [NOTICE](NOTICE).

</div>

---

<a id="lang-mr"></a>

## मराठी

KeePassMobile हा KeePass डेटाबेससाठी पासवर्ड व्यवस्थापक आहे, जो फ्लटरमध्ये विकसित केला आहे, नूतनीकरण केलेल्या इंटरफेससह आणि तुमची क्रेडेन्शियल्स व्युत्पन्न, व्यवस्थापित आणि नियंत्रित करण्यासाठी एकात्मिक साधनांसह.

तुमचा डेटा एनक्रिप्टेड KDBX डेटाबेसमध्ये राहतो, KeePass, KeePassXC आणि Keepass2Android शी सुसंगत. तुम्ही ऑफलाइन उपलब्धता आणि सिंक्रोनाइझेशनसह स्थानिक फाइल्ससह कार्य करू शकता किंवा तुमच्या WebDAV किंवा SFTP सर्व्हरशी कनेक्ट करू शकता.

पहिले वितरण Android वर नियोजित आहे. प्रकल्पात iOS ॲपचाही समावेश आहे; iOS वरील वितरण आणि तेथील लॉगिन माहिती आपोआप भरण्याची सुविधा पुढील टप्प्यात नियोजित आहेत.

### हायलाइट्स

- **एंट्री न उघडता पासवर्ड व्युत्पन्न करा.** व्युत्पन्न करा टॅब, खालच्या नेव्हिगेशन बारमधून प्रवेश करण्यायोग्य, तुम्हाला पासवर्ड आणि सांकेतिक वाक्यांश तयार करण्यास, ते कॉपी करण्यास किंवा निवडलेल्या गटामध्ये नवीन क्रेडेन्शियल म्हणून सेव्ह करण्यास अनुमती देतो.
- **तुमची क्रेडेंशियल तपासा.** तपासा टॅब कमकुवत आणि पुन्हा वापरलेले पासवर्ड ओळखतो आणि तुम्हाला अपडेट करण्यासाठी एंट्री उघडण्याची परवानगी देतो. अतिरिक्त संरक्षणात्मक फील्डचे विश्लेषण वेगळ्या विभागात केले जाते. नियंत्रण स्थानिक आहे: ते बाह्य सेवांना न पाठवता पासवर्डचे मूल्यांकन करते आणि तडजोड केलेल्या क्रेडेन्शियल्सच्या संग्रहणांचा सल्ला घेत नाही.
- **तुम्हाला जे हवे आहे ते पटकन शोधा.** बुकमार्क, शोध आणि अलीकडील पासवर्ड तुम्हाला वारंवार वापरल्या जाणाऱ्या क्रेडेंशियलमध्ये प्रवेश देतात.
- **प्रविष्टी तुमच्या पद्धतीने व्यवस्थित करा.** गट, टॅग, रंग, सानुकूल फील्ड, पुन्हा वापरता येण्याजोगे टेम्पलेट्स आणि मल्टी-आयटम ऑपरेशन्स तुमचा डेटाबेस व्यवस्थापित करण्यात मदत करतात.
- **रोजच्या वापरासाठी डिझाइन केलेला इंटरफेस.** 21 भाषांमध्ये उपलब्ध प्रकाश आणि गडद थीम आणि इंटरफेससह होम, जनरेट, कंट्रोल आणि सेटिंग्ज दरम्यान तळाशी नेव्हिगेशन.
- **आता ॲप एक्सप्लोर करा.** समाविष्ट केलेला डेमो डेटाबेस तुम्हाला नमुना डेटासह वैशिष्ट्यांची चाचणी घेण्याची अनुमती देतो.

### डेटाबेस आणि वैशिष्ट्ये

- KDBX 3.1, 4.0, आणि 4.1 डेटाबेसेस सिस्टम सिलेक्टर (Android Storage Access Framework, iOS Files) वापरून मूळ फाइलमध्ये उघडणे आणि जतन करणे
- AES-256, ChaCha20, आणि Twofish सिफर; KDF Argon2d/Argon2id आणि AES-KDF
- पासवर्डसह मास्टर की, की फाइल (XML v2 `.keyx` देखील) किंवा दोन्ही
- डेटाबेस तयार करा, मास्टर की बदला आणि एन्क्रिप्टेड KDBX कॉपी
- गट आणि नोंदी, कालबाह्यता, चिन्ह, इतिहास, संलग्नक आणि कचरा व्यवस्थापित करा
- EFF Large Wordlist
- TOTP कोड, ऑफलाइन QR स्कॅनद्वारे कॉन्फिगर करण्यायोग्य किंवा मॅन्युअल ॲड्रेस एंट्री `otpauth://`
- Android वर लॉगिन माहिती आपोआप भरण्याची सुविधा
- HTTPS द्वारे आणि SFTP सर्व्हरवर WebDAV सर्व्हर उघडणे आणि जतन करणे
- स्थानिक कॅशे KDBX रिमोट डेटाबेस, ऑफलाइन वापर आणि ॲपवर परत येताना सिंक्रोनाइझेशनसाठी एन्क्रिप्ट केलेले
- इतर ॲप्सद्वारे केलेले बदल शोधा आणि सेव्ह वर विलीन करा

### गोपनीयता आणि संरक्षण

[गोपनीयता धोरण](https://al3x1n0.github.io/KeePassMobile/privacy/).

कोणतीही टेलिमेट्री नाही. नेटवर्क कनेक्शन वापरकर्त्याने निवडलेल्या स्टोरेजपुरते मर्यादित आहेत.

- कीस्टोअर/कीचेनमध्ये ठेवलेल्या व्युत्पन्न कीसह बायोमेट्रिक अनलॉकिंग
- कॉन्फिगर केलेल्या कालबाह्यतेनंतर क्लिपबोर्डचे स्वयंचलित क्लिअरिंग
- स्क्रीनशॉट आणि रेकॉर्डिंगपासून स्क्रीन संरक्षण, कॉन्फिगर करण्यायोग्य
- बॅकग्राउंड लॉक पर्यायासह निष्क्रिय आणि स्क्रीन-ऑफ लॉक
- प्रविष्ट केलेला डेटा न शिकता कीबोर्ड कॉन्फिगर केला आहे
- रिलीझ बिल्डमध्ये, रूट केलेल्या किंवा जेलब्रोकन डिव्हाइसेसवर ब्लॉक करा

असुरक्षिततेचा अहवाल देण्यासाठी [SECURITY.md](SECURITY.md) वाचा: सार्वजनिक समस्या उघडू नका.

### संकलन

सर्व्ह [FVM](https://fvm.app): फ्लटर आवृत्ती `.fvmrc` मध्ये निश्चित केली आहे.

```sh
fvm install
fvm flutter pub get
fvm flutter analyze
fvm flutter test
fvm flutter build apk --release      # Android
fvm flutter build ios --release      # iOS (an Apple team is required for signing)
```

iOS साठी Xcode (`ios/Runner.xcworkspace`) मध्ये तुमचा विकास कार्यसंघ सेट करा. Android रिलीझ बिल्डसाठी `android/local.properties` (`release.storeFile`, `release.storePassword`, `release.keyAlias`, `release.keyPassword`) मध्ये कॉन्फिगर केलेली साइनिंग की आवश्यक असते. तुमची की आणि क्रेडेन्शियल्स सुरक्षित ठिकाणी ठेवा; त्यांना रेपॉजिटरीमध्ये समाविष्ट करू नका.

विकास उपकरणांवर चाचणीसाठी, `--dart-define=KPM_DEVICE_TEST=true` उपलब्ध आहे: रिलीझमध्ये ते स्क्रीन संरक्षण अक्षम करते आणि विकसक आणि डीबगर पर्याय तपासणीकडे दुर्लक्ष करते. या ध्वजासह बिल्ड वितरणाचा हेतू नाही.

### रचना

| पथ | सामग्री |
|---|---|
| `lib/app/` | बूट, राउटर, सत्र आणि डिव्हाइस सुरक्षा |
| `lib/features/` | स्क्रीन आणि वैशिष्ट्ये (MVVM with Riverpod) |
| `lib/shared/` | डेटाबेस, सुरक्षा, स्टोरेज, सेटिंग्ज, ग्राफिक्स घटक |
| `packages/` | स्थानिक प्लगइन (`document_access`, `secure_clipboard`, `app_security`, `argon2_native`) आणि `kpasslib` आणि `flutter_secure_storage` च्या सुधारित प्रती |
| `test/`, `integration_test/` | युनिट, विजेट आणि एकत्रीकरण चाचण्या |

### उत्पत्ति आणि क्रेडिट्स

प्रोजेक्टचा जन्म [Keepass2Android](https://github.com/PhilippC/keepass2android) वरील Philipp Crocoll आणि योगदानकर्त्यांच्या कार्यातून झाला आहे, ज्यातून कोड आणि वर्तनाचा भाग घेतला जातो. KeePassMobile रीडिझाइन केलेल्या इंटरफेस आणि स्वतःच्या वैशिष्ट्यांसह त्याचा विकास सुरू ठेवतो.

KeePassMobile हे KeePass किंवा Keepass2Android शी संलग्न नाही.

### परवाना

[GPLv3](LICENSE). [सूचना](NOTICE) मधील तृतीय-पक्ष घटक आणि त्यांचे गुणधर्म आणि परवाने.

---

<a id="lang-hi"></a>

## हिन्दी

KeePassMobile, KeePass डेटाबेस के लिए एक पासवर्ड मैनेजर है, जिसे फ़्लटर में विकसित किया गया है, जिसमें आपके क्रेडेंशियल्स को उत्पन्न करने, व्यवस्थित करने और नियंत्रित करने के लिए एक नवीनीकृत इंटरफ़ेस और एकीकृत टूल हैं।

आपका डेटा एक एन्क्रिप्टेड KDBX डेटाबेस में रहता है, जो KeePass, KeePassXC और Keepass2Android के साथ संगत है। आप स्थानीय फ़ाइलों के साथ काम कर सकते हैं या ऑफ़लाइन उपलब्धता और सिंक्रनाइज़ेशन के साथ अपने WebDAV या SFTP सर्वर से जुड़ सकते हैं।

पहला वितरण Android के लिए निर्धारित है। परियोजना में iOS ऐप भी शामिल है; iOS पर वितरण और वहाँ लॉगिन जानकारी अपने आप भरने की सुविधा बाद के चरण के लिए निर्धारित हैं।

### हाइलाइट

- **किसी प्रविष्टि को खोले बिना पासवर्ड जेनरेट करें।** जेनरेट टैब, जिसे निचले नेविगेशन बार से एक्सेस किया जा सकता है, आपको पासवर्ड और पासफ़्रेज़ बनाने, उन्हें कॉपी करने या चुने हुए समूह में एक नए क्रेडेंशियल के रूप में सहेजने की अनुमति देता है।
- **अपने क्रेडेंशियल जांचें।** चेक टैब कमजोर और पुन: उपयोग किए गए पासवर्ड की पहचान करता है और आपको अपडेट करने के लिए प्रविष्टियां खोलने की अनुमति देता है। अतिरिक्त सुरक्षात्मक क्षेत्रों का विश्लेषण एक अलग अनुभाग में किया गया है। नियंत्रण स्थानीय है: यह बाहरी सेवाओं को भेजे बिना पासवर्ड का मूल्यांकन करता है और समझौता किए गए क्रेडेंशियल्स के संग्रह से परामर्श नहीं करता है।
- **आपको जो चाहिए उसे तुरंत ढूंढें।** बुकमार्क, खोज और हाल के पासवर्ड आपको अक्सर उपयोग किए जाने वाले क्रेडेंशियल तक पहुंच प्रदान करते हैं।
- **प्रविष्टियों को अपने तरीके से व्यवस्थित करें।** समूह, टैग, रंग, कस्टम फ़ील्ड, पुन: प्रयोज्य टेम्पलेट और बहु-आइटम संचालन आपके डेटाबेस को प्रबंधित करने में मदद करते हैं।
- **रोजमर्रा के उपयोग के लिए डिज़ाइन किया गया एक इंटरफ़ेस।** हल्के और गहरे थीम और 21 भाषाओं में उपलब्ध इंटरफ़ेस के साथ होम, जेनरेट, कंट्रोल और सेटिंग्स के बीच निचला नेविगेशन।
- **अभी ऐप को एक्सप्लोर करें।** इसमें शामिल डेमो डेटाबेस आपको नमूना डेटा के साथ सुविधाओं का परीक्षण करने की अनुमति देता है।

### डेटाबेस और सुविधाएं

- सिस्टम चयनकर्ता (एंड्रॉइड स्टोरेज एक्सेस फ्रेमवर्क, iOS फ़ाइलें) का उपयोग करके KDBX 3.1, 4.0, और 4.1 डेटाबेस को मूल फ़ाइल में खोलना और सहेजना
- AES-256, ChaCha20, और Twofish सिफर; केडीएफ Argon2d/Argon2id और AES-KDF
- पासवर्ड के साथ मास्टर कुंजी, कुंजी फ़ाइल (XML v2 `.keyx` भी) या दोनों
- डेटाबेस बनाएं, मास्टर कुंजी बदलें, और एक एन्क्रिप्टेड KDBX कॉपी
- समूह और प्रविष्टियाँ, समाप्ति, आइकन, इतिहास, अनुलग्नक और ट्रैश प्रबंधित करें
- EFF Large Wordlist
- TOTP कोड, ऑफ़लाइन QR स्कैन या मैन्युअल पता प्रविष्टि के माध्यम से कॉन्फ़िगर करने योग्य `otpauth://`
- Android पर लॉगिन जानकारी अपने आप भरने की सुविधा
- HTTPS के माध्यम से WebDAV सर्वर पर और SFTP सर्वर पर खोलना और सहेजना
- स्थानीय कैश KDBX दूरस्थ डेटाबेस, ऑफ़लाइन उपयोग और ऐप पर लौटने पर सिंक्रनाइज़ेशन के लिए एन्क्रिप्ट किया गया है
- अन्य ऐप्स द्वारा किए गए परिवर्तनों का पता लगाएं और सेव पर मर्ज करें

### गोपनीयता और सुरक्षा

[गोपनीयता नीति](https://al3x1n0.github.io/KeePassMobile/privacy/).

कोई टेलीमेट्री नहीं। नेटवर्क कनेक्शन उपयोगकर्ता द्वारा चुने गए स्टोरेज तक सीमित हैं।

- कीस्टोर/कीचेन में रखी गई व्युत्पन्न कुंजी के साथ बायोमेट्रिक अनलॉकिंग
- कॉन्फ़िगर टाइमआउट के बाद क्लिपबोर्ड की स्वचालित सफाई
- स्क्रीनशॉट और रिकॉर्डिंग से स्क्रीन सुरक्षा, कॉन्फ़िगर करने योग्य
- निष्क्रिय और स्क्रीन-ऑफ लॉक, बैकग्राउंड लॉक विकल्प के साथ
- कीबोर्ड दर्ज किए गए डेटा को सीखे बिना कॉन्फ़िगर किया गया है
- रिलीज़ बिल्ड में, रूट किए गए या जेलब्रेक किए गए डिवाइस पर ब्लॉक करें

किसी भेद्यता की रिपोर्ट करने के लिए [SECURITY.md](SECURITY.md) पढ़ें: कोई सार्वजनिक समस्या न खोलें।

### संकलन

सर्व करें [FVM](https://fvm.app): फ़्लटर संस्करण `.fvmrc` में तय किया गया है।

```sh
fvm install
fvm flutter pub get
fvm flutter analyze
fvm flutter test
fvm flutter build apk --release      # Android
fvm flutter build ios --release      # iOS (an Apple team is required for signing)
```

iOS के लिए Xcode (`ios/Runner.xcworkspace`) में अपनी डेवलपमेंट टीम सेट करें। एंड्रॉइड रिलीज़ बिल्ड के लिए `android/local.properties` (`release.storeFile`, `release.storePassword`, `release.keyAlias`, `release.keyPassword`) में स्थानीय रूप से कॉन्फ़िगर की गई एक हस्ताक्षर कुंजी की आवश्यकता होती है। अपनी चाबी और साख सुरक्षित स्थान पर रखें; उन्हें भंडार में शामिल न करें.

विकास उपकरणों पर परीक्षण के लिए, `--dart-define=KPM_DEVICE_TEST=true` उपलब्ध है: रिलीज में यह स्क्रीन सुरक्षा को अक्षम कर देता है और डेवलपर और डीबगर विकल्पों की जांच को अनदेखा कर देता है। इस ध्वज वाले निर्माण वितरण के लिए नहीं हैं।

### संरचना

| पथ | सामग्री |
|---|---|
| `lib/app/` | बूट, राउटर, सत्र और डिवाइस सुरक्षा |
| `lib/features/` | स्क्रीन और सुविधाएँ (रिवरपॉड के साथ एमवीवीएम) |
| `lib/shared/` | डेटाबेस, सुरक्षा, भंडारण, सेटिंग्स, ग्राफिक्स घटक |
| `packages/` | स्थानीय प्लगइन्स (`document_access`, `secure_clipboard`, `app_security`, `argon2_native`) और `kpasslib` और `flutter_secure_storage` |
| `test/`, `integration_test/` | यूनिट, विजेट और एकीकरण परीक्षण |

### उत्पत्ति और श्रेय

प्रोजेक्ट का जन्म [Keepass2Android](https://github.com/PhilippC/keepass2android) पर Philipp Crocoll और योगदानकर्ताओं के काम से हुआ, जिससे कोड और व्यवहार का हिस्सा प्राप्त होता है। KeePassMobile ने पुन: डिज़ाइन किए गए इंटरफ़ेस और अपनी सुविधाओं के साथ अपना विकास जारी रखा है।

KeePassMobile, KeePass या Keepass2Android से संबद्ध नहीं है।

### लाइसेंस

[GPLv3](LICENSE)। [नोटिस](NOTICE) में तृतीय-पक्ष घटक और उनके गुण और लाइसेंस।

---

<a id="lang-bn"></a>

## বাংলা

KeePassMobile হল KeePass ডাটাবেসের জন্য একটি পাসওয়ার্ড ম্যানেজার, যা ফ্লটারে তৈরি করা হয়েছে, একটি পুনর্নবীকরণ ইন্টারফেস এবং আপনার শংসাপত্রগুলি তৈরি, সংগঠিত এবং নিয়ন্ত্রণ করার জন্য সমন্বিত সরঞ্জামগুলির সাথে৷

আপনার ডেটা একটি এনক্রিপ্ট করা KDBX ডেটাবেসে থেকে যায়, KeePass, KeePassXC এবং Keepass2Android-এর সাথে সামঞ্জস্যপূর্ণ। আপনি স্থানীয় ফাইলগুলির সাথে কাজ করতে পারেন বা অফলাইন উপলব্ধতা এবং সিঙ্ক্রোনাইজেশন সহ আপনার WebDAV বা SFTP সার্ভারের সাথে সংযোগ করতে পারেন৷

প্রথম বিতরণ Android-এর জন্য পরিকল্পিত। প্রকল্পে iOS অ্যাপও অন্তর্ভুক্ত; iOS-এ বিতরণ ও সেখানে লগইন তথ্য স্বয়ংক্রিয়ভাবে পূরণের সুবিধা পরবর্তী পর্যায়ের জন্য পরিকল্পিত।

### হাইলাইট

- **কোনও এন্ট্রি না খুলেই পাসওয়ার্ড তৈরি করুন৷** নিচের নেভিগেশন বার থেকে অ্যাক্সেসযোগ্য জেনারেট ট্যাবটি আপনাকে পাসওয়ার্ড এবং পাসফ্রেজ তৈরি করতে, তাদের অনুলিপি করতে বা নির্বাচিত গোষ্ঠীতে একটি নতুন শংসাপত্র হিসাবে সংরক্ষণ করতে দেয়৷
- **আপনার শংসাপত্রগুলি পরীক্ষা করুন৷** চেক ট্যাবটি দুর্বল এবং পুনঃব্যবহৃত পাসওয়ার্ডগুলি সনাক্ত করে এবং আপনাকে আপডেট করার জন্য এন্ট্রিগুলি খুলতে দেয়৷ অতিরিক্ত প্রতিরক্ষামূলক ক্ষেত্রগুলি একটি পৃথক বিভাগে বিশ্লেষণ করা হয়। নিয়ন্ত্রণটি স্থানীয়: এটি বহিরাগত পরিষেবাগুলিতে না পাঠিয়ে পাসওয়ার্ডগুলি মূল্যায়ন করে এবং আপোসকৃত শংসাপত্রগুলির সংরক্ষণাগারগুলির সাথে পরামর্শ করে না৷
- **আপনার যা প্রয়োজন তা দ্রুত খুঁজুন।** বুকমার্ক, সার্চ এবং সাম্প্রতিক পাসওয়ার্ড আপনাকে প্রায়শই ব্যবহৃত শংসাপত্রগুলিতে অ্যাক্সেস দেয়।
- **আপনার উপায়ে এন্ট্রিগুলি সংগঠিত করুন৷** গোষ্ঠী, ট্যাগ, রঙ, কাস্টম ক্ষেত্র, পুনঃব্যবহারযোগ্য টেমপ্লেট, এবং বহু-আইটেম অপারেশনগুলি আপনার ডাটাবেস পরিচালনা করতে সহায়তা করে৷
- **প্রতিদিন ব্যবহারের জন্য ডিজাইন করা একটি ইন্টারফেস৷** 21টি ভাষায় উপলব্ধ হালকা এবং অন্ধকার থিম এবং ইন্টারফেস সহ হোম, জেনারেট, নিয়ন্ত্রণ এবং সেটিংসের মধ্যে নীচের নেভিগেশন৷
- **এখনই অ্যাপটি অন্বেষণ করুন৷** একটি অন্তর্ভুক্ত ডেমো ডেটাবেস আপনাকে নমুনা ডেটা সহ বৈশিষ্ট্যগুলি পরীক্ষা করতে দেয়৷

### ডাটাবেস এবং বৈশিষ্ট্য

- সিস্টেম সিলেক্টর (Android স্টোরেজ অ্যাক্সেস ফ্রেমওয়ার্ক, iOS ফাইল) ব্যবহার করে মূল ফাইলে KDBX 3.1, 4.0, এবং 4.1 ডেটাবেস খোলা ও সংরক্ষণ করা হচ্ছে
- AES-256, ChaCha20, এবং Twofish সাইফার; KDF Argon2d/Argon2id এবং AES-KDF
- পাসওয়ার্ড সহ মাস্টার কী, কী ফাইল (এছাড়াও XML v2 `.keyx`) বা উভয়ই
- ডাটাবেস তৈরি করুন, মাস্টার কী পরিবর্তন করুন এবং একটি এনক্রিপ্ট করা KDBX অনুলিপি রপ্তানি করুন
- গোষ্ঠী এবং এন্ট্রি, মেয়াদ, আইকন, ইতিহাস, সংযুক্তি এবং ট্র্যাশ পরিচালনা করুন
- EFF Large Wordlist
- TOTP কোড, অফলাইন QR স্ক্যান বা ম্যানুয়াল ঠিকানা এন্ট্রির মাধ্যমে কনফিগারযোগ্য `otpauth://`
- Android-এ লগইন তথ্য স্বয়ংক্রিয়ভাবে পূরণ
- HTTPS এর মাধ্যমে WebDAV সার্ভারে এবং SFTP সার্ভারে খোলা ও সংরক্ষণ করা হচ্ছে
- স্থানীয় ক্যাশে KDBX দূরবর্তী ডেটাবেস, অফলাইন ব্যবহার এবং অ্যাপে ফিরে আসার সময় সিঙ্ক্রোনাইজেশনের জন্য এনক্রিপ্ট করা হয়েছে
- অন্যান্য অ্যাপের দ্বারা করা পরিবর্তনগুলি সনাক্ত করুন এবং সংরক্ষণে একত্রিত করুন

### গোপনীয়তা এবং সুরক্ষা

[গোপনীয়তা নীতি](https://al3x1n0.github.io/KeePassMobile/privacy/)।

কোন টেলিমেট্রি নেই৷ নেটওয়ার্ক সংযোগগুলি ব্যবহারকারীর দ্বারা নির্বাচিত স্টোরেজের মধ্যে সীমাবদ্ধ৷

- কীস্টোর/কিচেইনে রাখা প্রাপ্ত কী দিয়ে বায়োমেট্রিক আনলকিং
- কনফিগার করা টাইমআউটের পরে ক্লিপবোর্ডের স্বয়ংক্রিয় ক্লিয়ারিং
- স্ক্রিনশট এবং রেকর্ডিং থেকে স্ক্রীন সুরক্ষা, কনফিগারযোগ্য
- অলস এবং স্ক্রিন-অফ লক, ব্যাকগ্রাউন্ড লক বিকল্প সহ
- ডাটা না শিখে কীবোর্ড কনফিগার করা হয়েছে
- রিলিজ বিল্ডে, রুটেড বা জেলব্রোকেন ডিভাইসে ব্লক করুন

একটি দুর্বলতার প্রতিবেদন করতে [SECURITY.md](SECURITY.md) পড়ুন: একটি সর্বজনীন সমস্যা খুলবেন না৷

### সংকলন

সার্ভ [FVM](https://fvm.app): ফ্লটার ভার্সন `.fvmrc`-এ ঠিক করা আছে।

```sh
fvm install
fvm flutter pub get
fvm flutter analyze
fvm flutter test
fvm flutter build apk --release      # Android
fvm flutter build ios --release      # iOS (an Apple team is required for signing)
```

iOS-এর জন্য Xcode (`ios/Runner.xcworkspace`) এ আপনার ডেভেলপমেন্ট টিম সেট আপ করুন। Android রিলিজ বিল্ডের জন্য স্থানীয়ভাবে `android/local.properties` (`release.storeFile`, `release.storePassword`, `release.keyAlias`, `release.keyPassword`) কনফিগার করা সাইনিং কী প্রয়োজন। আপনার কী এবং শংসাপত্রগুলি একটি নিরাপদ জায়গায় রাখুন; তাদের সংগ্রহস্থলে অন্তর্ভুক্ত করবেন না।

ডেভেলপমেন্ট ডিভাইসে পরীক্ষার জন্য, `--dart-define=KPM_DEVICE_TEST=true` উপলব্ধ: রিলিজে এটি স্ক্রিন সুরক্ষা অক্ষম করে এবং বিকাশকারী এবং ডিবাগার বিকল্প পরীক্ষাগুলিকে উপেক্ষা করে৷ এই পতাকা সহ বিল্ডগুলি বিতরণের উদ্দেশ্যে নয়৷

### গঠন

| পাথ | সামগ্রী |
|---|---|
| `lib/app/` | বুট, রাউটার, সেশন এবং ডিভাইস নিরাপত্তা |
| `lib/features/` | স্ক্রিন এবং বৈশিষ্ট্য (রিভারপড সহ MVVM) |
| `lib/shared/` | ডাটাবেস, নিরাপত্তা, সঞ্চয়স্থান, সেটিংস, গ্রাফিক্স উপাদান |
| `packages/` | স্থানীয় প্লাগইনগুলি (`document_access`, `secure_clipboard`, `app_security`, `argon2_native`) এবং `kpasslib` এবং `flutter_secure_storage` এর পরিবর্তিত কপি |
| `test/`, `integration_test/` | ইউনিট, উইজেট এবং ইন্টিগ্রেশন পরীক্ষা |

### উৎস ও ক্রেডিট

প্রকল্পটির জন্ম [Keepass2Android](https://github.com/PhilippC/keepass2android)-এ Philipp Crocoll এবং অবদানকারীদের কাজ থেকে, যেখান থেকে কোড এবং আচরণের অংশ নেওয়া হয়েছে। KeePassMobile একটি পুনঃডিজাইন করা ইন্টারফেস এবং এর নিজস্ব বৈশিষ্ট্য সহ তার বিকাশ অব্যাহত রাখে।

KeePassMobile KeePass বা Keepass2Android এর সাথে অনুমোদিত নয়৷

### লাইসেন্স

[GPLv3](LICENSE). [NOTICE](NOTICE) এ তৃতীয় পক্ষের উপাদান এবং তাদের বৈশিষ্ট্য এবং লাইসেন্স৷

---

<a id="lang-zh"></a>

## 简体中文

KeePassMobile 是一款适用于 KeePass 数据库的密码管理器，采用 Flutter 开发，具有更新的界面和集成工具来生成、组织和控制您的凭据。

您的数据保留在加密的 KDBX 数据库中，该数据库与 KeePass、KeePassXC 和 Keepass2Android 兼容。您可以使用本地文件或连接到 WebDAV 或 SFTP 服务器，并具有离线可用性和同步功能。

首次分发计划面向 Android。项目也包含 iOS 应用；iOS 版本的分发及其凭据自动填充功能计划在后续阶段推出。

### 亮点

- **无需打开条目即可生成密码。**可从下部导航栏访问“生成”选项卡，您可以创建密码和密码短语、复制它们或将其另存为所选组中的新凭据。
- **检查您的凭据。**“检查”选项卡可识别弱密码和重复使用的密码，并允许您打开条目进行更新。其他保护区域将在单独的部分中进行分析。控制是本地的：它评估密码而不将其发送到外部服务，并且不会查阅受损凭证的档案。
- **快速找到您需要的内容。**书签、搜索和最近的密码可让您访问常用的凭据。
- **按照您的方式组织条目。**组、标签、颜色、自定义字段、可重复使用的模板和多项目操作有助于管理您的数据库。
- **专为日常使用而设计的界面。**主页、生成、控制和设置之间的底部导航，具有浅色和深色主题以及 21 种语言的界面。
- **立即探索该应用。**随附的演示数据库允许您使用示例数据测试功能。

### 数据库和功能

- 使用系统选择器（Android 存储访问框架、iOS 文件）打开并保存 KDBX 3.1、4.0 和 4.1 数据库到原始文件
- AES-256、ChaCha20 和 Twofish 密码； KDF Argon2d/Argon2id 和 AES-KDF
- 带有密码、密钥文件（也可用于 XML v2 `.keyx`）或两者的主密钥
- 创建数据库、更改主密钥并导出加密的 KDBX 副本
- 管理组和条目、过期时间、图标、历史记录、附件和垃圾箱
- 基于 EFF Large Wordlist 的可配置密码和密码短语生成器
- TOTP 代码，可通过离线 QR 扫描或手动地址输入进行配置`otpauth://`
- Android 凭据自动填充
- 通过 HTTPS 在 WebDAV 服务器和 SFTP 服务器上打开并保存
- 本地缓存KDBX为远程数据库加密，离线使用和返回应用时同步
- 检测其他应用所做的更改并在保存时合并

### 隐私和保护

[隐私政策](https://al3x1n0.github.io/KeePassMobile/privacy/)。

无遥测。网络连接仅限于用户选择的存储。

- 使用保存在密钥库/钥匙串中的派生密钥进行生物识别解锁
- 配置超时后自动清除剪贴板
- 屏幕截图和录音的屏幕保护，可配置
- 空闲和屏幕关闭锁定，具有后台锁定选项
- 在不学习输入数据的情况下配置键盘
- 在发布版本中，阻止已取得 root 权限或已越狱的设备

要报告漏洞，请阅读[SECURITY.md](SECURITY.md)：请勿公开发布问题。

### 编译

服务[FVM](https://fvm.app)：Flutter版本已在`.fvmrc`中修复。

```sh
fvm install
fvm flutter pub get
fvm flutter analyze
fvm flutter test
fvm flutter build apk --release      # Android
fvm flutter build ios --release      # iOS (an Apple team is required for signing)
```

对于 iOS，在 Xcode 中设置您的开发团队 (`ios/Runner.xcworkspace`)。 Android 发布版本需要在 `android/local.properties` 中本地配置签名密钥（`release.storeFile`、`release.storePassword`、`release.keyAlias`、`release.keyPassword`）。将您的密钥和凭据保存在安全的地方；不要将它们包含在存储库中。

对于开发设备上的测试，可以使用 `--dart-define=KPM_DEVICE_TEST=true`：在发布版本中，它会禁用屏幕保护并忽略开发人员和调试器选项检查。带有此标志的构建不适合分发。

### 结构

| 路径 | 内容 |
|---|---|
| `lib/app/` | 启动、路由器、会话和设备安全 |
| `lib/features/` | 屏幕和功能（带有 Riverpod 的 MVVM） |
| `lib/shared/` | 数据库、安全性、存储、设置、图形组件 |
| `packages/` | 本地插件（`document_access`、`secure_clipboard`、`app_security`、`argon2_native`）以及 `kpasslib` 和 `flutter_secure_storage` 的修改副本 |
| `test/`，`integration_test/` | 单元、小部件和集成测试 |

### 起源和来源

该项目源于 [Philipp Crocoll](https://github.com/PhilippC/keepass2android) 和贡献者在 Philipp Crocoll 上的工作，部分代码和行为均源自该项目。 KeePassMobile 通过重新设计的界面和自己的功能继续发展。

KeePassMobile 不隶属于 KeePass 或 Keepass2Android。

### 许可证

[GPLv3](LICENSE)。 [通知](NOTICE)中的第三方组件及其归属和许可。

---

<a id="lang-zh-Hant"></a>

## 繁體中文

KeePassMobile 是一款適用於 KeePass 資料庫的密碼管理器，採用 Flutter 開發，具有更新的介面和整合工具來產生、組織和控制您的憑證。

您的資料保留在加密的 KDBX 資料庫中，該資料庫與 KeePass、KeePassXC 和 Keepass2Android 相容。您可以使用本機檔案或連接到 WebDAV 或 SFTP 伺服器，並具有離線可用性和同步功能。

首次發布計畫以 Android 為對象。專案也包含 iOS 應用程式；iOS 版本的發布及其憑證自動填入功能計畫在後續階段推出。

### 亮點

- **無需開啟條目即可產生密碼。 **可從下方導覽列存取「產生」選項卡，您可以建立密碼和密碼短語、複製它們或將其另存為所選群組中的新憑證。
- **檢查您的憑證。 **「檢查」標籤可識別弱密碼和重複使用的密碼，並允許您開啟條目進行更新。其他保護區域將在單獨的部分中進行分析。控制是本地的：它評估密碼而不將其發送到外部服務，並且不會查閱受損憑證的檔案。
- **快速找到您需要的內容。 **書籤、搜尋和最近的密碼可讓您存取常用的憑證。
- **以您的方式整理條目。 **群組、標籤、顏色、自訂欄位、可重複使用的範本和多項目操作有助於管理您的資料庫。
- **專為日常使用而設計的介面。 **主頁、生成、控制和設定之間的底部導航，具有淺色和深色主題以及 21 種語言的介面。
- **立即探索此應用。 **隨附的演示資料庫可讓您使用範例資料測試功能。

### 資料庫與功能

- 使用系統選擇器（Android 儲存存取框架、iOS 檔案）開啟並儲存 KDBX 3.1、4.0 和 4.1 資料庫到原始檔案
- 加密演算法：AES-256、ChaCha20 與 Twofish；金鑰推導函式：Argon2d/Argon2id 與 AES-KDF
- 附有密碼、金鑰檔案（也可用於 XML v2 `.keyx`）或兩者的主金鑰
- 建立資料庫、變更主金鑰並匯出加密的 KDBX 副本
- 管理群組和條目、過期時間、圖示、歷史記錄、附件和垃圾箱
- 基於 EFF Large Wordlist 的可設定密碼和密碼短語產生器
- TOTP 代碼，可透過離線 QR 掃描或手動位址輸入進行設定`otpauth://`
- Android 憑證自動填入
- 透過 HTTPS 在 WebDAV 伺服器和 SFTP 伺服器上開啟並儲存
- 本機快取KDBX為遠端資料庫加密，離線使用與傳回應用程式時同步
- 檢測其他應用程式所做的變更並在儲存時合併

### 隱私與保護

[隱私權政策](https://al3x1n0.github.io/KeePassMobile/privacy/)。

無遙測。網路連線僅限於使用者選擇的儲存。

- 使用保存在金鑰庫/鑰匙圈中的衍生金鑰進行生物辨識解鎖
- 配置逾時後自動清除剪貼簿
- 螢幕截圖與錄音的螢幕保護，可設定
- 空閒和螢幕關閉鎖定，具有後台鎖定選項
- 在不學習輸入資料的情況下配置鍵盤
- 在發布版本中，阻止已取得 root 權限或已越獄的裝置

要回報漏洞，請閱讀[SECURITY.md](SECURITY.md)：請勿公開發布問題。

### 編譯

服務[FVM](https://fvm.app)：Flutter版本已在`.fvmrc`中修復。

```sh
fvm install
fvm flutter pub get
fvm flutter analyze
fvm flutter test
fvm flutter build apk --release      # Android
fvm flutter build ios --release      # iOS (an Apple team is required for signing)
```

對於 iOS，在 Xcode 中設定您的開發團隊 (`ios/Runner.xcworkspace`)。 Android 發布版本需要在 `android/local.properties` 中本地配置簽署金鑰（`release.storeFile`、`release.storePassword`、`release.keyAlias`、`release.keyPassword`）。將您的金鑰和憑證保存在安全的地方；不要將它們包含在儲存庫中。

對於開發裝置上的測試，可以使用 `--dart-define=KPM_DEVICE_TEST=true`：在發布版本中，它會停用螢幕保護並忽略開發人員和偵錯器選項檢查。帶有此標誌的構建不適合分發。

### 結構

| 路徑 | 內容 |
|---|---|
| `lib/app/` | 啟動、路由器、會話和裝置安全 |
| `lib/features/` | 螢幕與功能（附 Riverpod 的 MVVM） |
| `lib/shared/` | 資料庫、安全性、儲存、設定、圖形元件 |
| `packages/` | 本機外掛程式（`document_access`、`secure_clipboard`、`app_security`、`argon2_native`）以及修改過的 `kpasslib` 和 `flutter_secure_storage` 副本 |
| `test/`，`integration_test/` | 單元、小工具與整合測試 |

### 起源與來源

此專案源自於 [Philipp Crocoll](https://github.com/PhilippC/keepass2android) 和貢獻者在 Philipp Crocoll 上的工作，部分程式碼和行為都源自於專案。 KeePassMobile 透過重新設計的介面和自己的功能繼續發展。

KeePassMobile 不隸屬於 KeePass 或 Keepass2Android。

### 許可證

[GPLv3](LICENSE)。 [通知](NOTICE)中的第三方組件及其歸屬和許可。

---

<a id="lang-ja"></a>

## 日本語

KeePassMobile は、Flutter で開発された KeePass データベース用のパスワード マネージャーで、認証情報を生成、整理、制御するための更新されたインターフェイスと統合ツールを備えています。

データは、KeePass、KeePassXC、Keepass2Android と互換性のある、暗号化された KDBX データベースに残ります。オフラインでの可用性と同期により、ローカル ファイルを操作したり、WebDAV または SFTP サーバーに接続したりできます。

最初の配布はAndroid向けに予定されています。このプロジェクトにはiOSアプリも含まれています。iOS版の配布とiOSでの認証情報の自動入力は、後の段階で予定されています。

### ハイライト

- **エントリを開かずにパスワードを生成します。** 下部のナビゲーション バーからアクセスできる「生成」タブでは、パスワードとパスフレーズを作成し、コピーしたり、選択したグループに新しい認証情報として保存したりできます。
- **認証情報を確認します。** [確認] タブでは、脆弱なパスワードや再利用されたパスワードが特定され、更新するエントリを開いて表示できるようになります。追加の保護フィールドについては、別のセクションで分析します。この制御はローカルです。パスワードを外部サービスに送信せずに評価し、侵害された認証情報のアーカイブを参照しません。
- **必要なものがすぐに見つかります。**ブックマーク、検索、最近のパスワードを使用して、頻繁に使用する認証情報にアクセスできます。
- **エントリを自由に整理します。** グループ、タグ、色、カスタム フィールド、再利用可能なテンプレート、および複数アイテムの操作は、データベースの管理に役立ちます。
- **日常使用向けに設計されたインターフェース。** ホーム、生成、コントロール、設定の間の下部ナビゲーション。明るいテーマと暗いテーマがあり、インターフェースは 21 か国語で利用可能です。
- **今すぐアプリを試してみましょう。** 付属のデモ データベースを使用すると、サンプル データを使用して機能をテストできます。

### データベースと機能

- システム セレクターを使用して、KDBX 3.1、4.0、および 4.1 データベースを開いて元のファイルに保存する (Android Storage Access Framework、iOS ファイル)
- AES-256、ChaCha20、および Twofish 暗号。 KDF Argon2d/Argon2id および AES-KDF
- パスワード付きマスターキー、キーファイル (XML v2 `.keyx` またはその両方)
- データベースを作成し、マスター キーを変更し、暗号化された KDBX コピーをエクスポートします
- グループとエントリ、有効期限、アイコン、履歴、添付ファイル、ゴミ箱を管理する
- EFF Large Wordlist に基づく構成可能なパスワードとパスフレーズのジェネレーター
- TOTP コード、オフライン QR スキャンまたは手動アドレス入力 `otpauth://` で構成可能
- Androidでの認証情報の自動入力
- HTTPS 経由で WebDAV サーバーおよび SFTP サーバーを開いて保存する
- リモート データベース用に暗号化されたローカル キャッシュ KDBX、オフラインでの使用、およびアプリに戻ったときの同期
- 他のアプリによる変更を検出し、保存時にマージします

### プライバシーと保護

[プライバシー ポリシー](https://al3x1n0.github.io/KeePassMobile/privacy/)。

テレメトリがありません。ネットワーク接続は、ユーザーが選択したストレージに制限されます。

- キーストア/キーチェーンに保持されている派生キーを使用した生体認証によるロック解除
- 設定されたタイムアウト後のクリップボードの自動クリア
- スクリーンショットや録画からの画面保護、構成可能
- アイドル状態および画面オフのロック、バックグラウンド ロック オプションあり
- 入力されたデータを学習せずにキーボードが設定されました
- リリース ビルドでは、root 化されたデバイスまたはジェイルブレイクされたデバイスをブロックします

脆弱性を報告するには、[SECURITY.md](SECURITY.md) をお読みください。公開問題を開かないでください。

### コンパイル

[FVM](https://fvm.app) を提供します: Flutter バージョンは `.fvmrc` で修正されています。

```sh
fvm install
fvm flutter pub get
fvm flutter analyze
fvm flutter test
fvm flutter build apk --release      # Android
fvm flutter build ios --release      # iOS (an Apple team is required for signing)
```

iOS の場合は、Xcode (`ios/Runner.xcworkspace`) で開発チームをセットアップします。 Android リリース ビルドでは、`android/local.properties` でローカルに構成された署名キーが必要です (`release.storeFile`、`release.storePassword`、`release.keyAlias`、`release.keyPassword`)。キーと資格情報は安全な場所に保管してください。これらをリポジトリに含めないでください。

開発デバイスでのテストには、`--dart-define=KPM_DEVICE_TEST=true` を使用できます。リリースでは、画面保護が無効になり、開発者およびデバッガーのオプション チェックが無視されます。このフラグが付いているビルドは配布を目的としていません。

### 構造

| パス | 内容 |
|---|---|
| `lib/app/` | ブート、ルーター、セッション、デバイスのセキュリティ |
| `lib/features/` | 画面と機能 (Riverpod を使用した MVVM) |
| `lib/shared/` | データベース、セキュリティ、ストレージ、設定、グラフィック コンポーネント |
| `packages/` | ローカル プラグイン (`document_access`、`secure_clipboard`、`app_security`、`argon2_native`)、および `kpasslib` と `flutter_secure_storage` の修正コピー |
| `test/`、`integration_test/` | 単体テスト、ウィジェット、統合テスト |

### 出典とクレジット

このプロジェクトは、[Philipp Crocoll](https://github.com/PhilippC/keepass2android) と寄稿者による Philipp Crocoll に関する作業から生まれ、コードと動作の一部はそこから派生しています。 KeePassMobile は、再設計されたインターフェースと独自の機能を備えた開発を続けています。

KeePassMobile は KeePass または Keepass2Android と提携していません。

### ライセンス

[GPLv3](LICENSE)。サードパーティのコンポーネントとその帰属とライセンスについては、[通知](NOTICE)を参照してください。

---

<a id="lang-ko"></a>

## 한국어

KeePassMobile은 Flutter에서 개발된 KeePass 데이터베이스용 비밀번호 관리자로, 자격 증명을 생성, 구성, 제어할 수 있는 새로운 인터페이스와 통합 도구를 갖추고 있습니다.

귀하의 데이터는 KeePass, KeePassXC 및 Keepass2Android와 호환되는 암호화된 KDBX 데이터베이스에 남아 있습니다. 오프라인 사용 및 동기화를 통해 로컬 파일로 작업하거나 WebDAV 또는 SFTP 서버에 연결할 수 있습니다.

첫 배포는 Android를 대상으로 계획되어 있습니다. 프로젝트에는 iOS 앱도 포함되어 있으며, iOS 배포와 iOS에서의 자격 증명 자동 완성은 이후 단계에 계획되어 있습니다.

### 하이라이트

- **항목을 열지 않고 비밀번호를 생성합니다.** 하단 탐색 모음에서 액세스할 수 있는 생성 탭을 사용하면 비밀번호와 암호 문구를 생성하거나 복사하거나 선택한 그룹에 새 자격 증명으로 저장할 수 있습니다.
- **자격 증명을 확인하세요.** 확인 탭에서는 취약하고 재사용되는 비밀번호를 식별하고 업데이트할 항목을 열 수 있습니다. 추가 보호 필드는 별도의 섹션에서 분석됩니다. 제어는 로컬입니다. 비밀번호를 외부 서비스로 보내지 않고 평가하며 손상된 자격 증명 아카이브를 참조하지 않습니다.
- **필요한 것을 빠르게 찾으세요.** 북마크, 검색, 최근 비밀번호를 통해 자주 사용하는 자격 증명에 액세스할 수 있습니다.
- **원하는 방식으로 항목을 정리하세요.** 그룹, 태그, 색상, 사용자 정의 필드, 재사용 가능한 템플릿, 다중 항목 작업을 통해 데이터베이스를 관리할 수 있습니다.
- **일상적인 사용을 위해 설계된 인터페이스.** 홈, 생성, 제어 및 설정 간 하단 탐색 기능이 있으며 밝은 테마와 어두운 테마가 있으며 인터페이스는 21개 언어로 제공됩니다.
- **지금 앱을 살펴보세요.** 포함된 데모 데이터베이스를 통해 샘플 데이터로 기능을 테스트할 수 있습니다.

### 데이터베이스 및 기능

- 시스템 선택기(Android 저장소 액세스 프레임워크, iOS 파일)를 사용하여 KDBX 3.1, 4.0, 4.1 데이터베이스를 원본 파일로 열고 저장
- AES-256, ChaCha20 및 Twofish 암호; KDF Argon2d/Argon2id 및 AES-KDF
- 비밀번호가 포함된 마스터 키, 키 파일(또는 XML v2 `.keyx`) 또는 둘 다
- 데이터베이스 생성, 마스터 키 변경, 암호화된 KDBX 사본 내보내기
- 그룹 및 항목, 만료, 아이콘, 기록, 첨부 파일 및 휴지통 관리
- EFF Large Wordlist를 기반으로 구성 가능한 비밀번호 및 암호 문구 생성기
- TOTP 코드, 오프라인 QR 스캔 또는 수동 주소 입력을 통해 구성 가능 `otpauth://`
- Android 자격 증명 자동 완성
- HTTPS 및 SFTP 서버를 통해 WebDAV 서버에서 열기 및 저장
- 원격 데이터베이스, 오프라인 사용 및 앱 복귀 시 동기화를 위해 암호화된 로컬 캐시 KDBX
- 다른 앱의 변경사항을 감지하고 저장 시 병합

### 개인정보 보호 및 보호

[개인정보 보호정책](https://al3x1n0.github.io/KeePassMobile/privacy/).

원격 측정이 없습니다. 네트워크 연결은 사용자가 선택한 저장용량으로 제한됩니다.

- 키 저장소/키체인에 보관된 파생 키를 사용한 생체 인식 잠금 해제
- 구성된 시간 초과 후 클립보드 자동 삭제
- 스크린샷 및 녹화로부터 화면 보호, 구성 가능
- 유휴 및 화면 꺼짐 잠금, 백그라운드 잠금 옵션 포함
- 입력된 데이터를 학습하지 않고 구성된 키보드
- 릴리스 빌드에서 루팅되거나 탈옥된 기기를 차단하세요.

취약점을 보고하려면 [SECURITY.md](SECURITY.md)를 읽어보세요. 공개 문제를 공개하지 마세요.

### 편집

[FVM](https://fvm.app) 제공: Flutter 버전은 `.fvmrc`에서 수정되었습니다.

```sh
fvm install
fvm flutter pub get
fvm flutter analyze
fvm flutter test
fvm flutter build apk --release      # Android
fvm flutter build ios --release      # iOS (an Apple team is required for signing)
```

iOS의 경우 Xcode(`ios/Runner.xcworkspace`)에서 개발팀을 설정하세요. Android 릴리스 빌드에는 `android/local.properties`(`release.storeFile`, `release.storePassword`, `release.keyAlias`, `release.keyPassword`)에 로컬로 구성된 서명 키가 필요합니다. 키와 자격 증명을 안전한 곳에 보관하세요. 저장소에 포함하지 마세요.

개발 기기에서 테스트하려면 `--dart-define=KPM_DEVICE_TEST=true`를 사용할 수 있습니다. 릴리스에서는 화면 보호를 비활성화하고 개발자 및 디버거 옵션 확인을 무시합니다. 이 플래그가 있는 빌드는 배포용이 아닙니다.

### 구조

| 경로 | 콘텐츠 |
|---|---|
| `lib/app/` | 부팅, 라우터, 세션 및 기기 보안 |
| `lib/features/` | 화면 및 기능(Riverpod가 포함된 MVVM) |
| `lib/shared/` | 데이터베이스, 보안, 저장소, 설정, 그래픽 구성 요소 |
| `packages/` | 로컬 플러그인(`document_access`, `secure_clipboard`, `app_security`, `argon2_native`) 및 `kpasslib` 및 `flutter_secure_storage`의 수정된 사본 |
| `test/`, `integration_test/` | 단위, 위젯 및 통합 테스트 |

### 원산지 및 출처

이 프로젝트는 [Philipp Crocoll](https://github.com/PhilippC/keepass2android)과 기여자들의 Philipp Crocoll 작업을 통해 탄생했으며, 여기에서 코드와 동작의 일부가 파생되었습니다. KeePassMobile은 새롭게 디자인된 인터페이스와 자체 기능으로 계속해서 개발하고 있습니다.

KeePassMobile은 KeePass 또는 Keepass2Android와 제휴되어 있지 않습니다.

### 라이센스

[GPLv3](LICENSE). [공지](NOTICE)에 있는 타사 구성요소와 해당 저작자 표시 및 라이선스.
