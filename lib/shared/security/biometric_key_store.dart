import 'dart:async';
import 'dart:convert';

import 'package:crypto/crypto.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:kpasslib/kpasslib.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../storage/file_storage.dart';
import '../storage/preferences.dart';
import 'external_activity.dart';

/// Perché la chiave salvata non è stata letta o scritta.
enum BiometricKeyError {
  /// L'utente ha annullato la richiesta biometrica.
  canceled,

  /// Biometria non configurata o dispositivo senza blocco schermo.
  unavailable,

  /// Autenticazione non riuscita o errore del sistema.
  failed,

  /// La chiave salvata non c'è più (biometria del dispositivo cambiata): la
  /// biometria è stata disattivata per il file.
  invalidated,

  /// La chiave salvata non apre più il file (modificato altrove con un salt
  /// nuovo o con un'altra chiave): si aggiorna al prossimo sblocco con password.
  stale,
}

final class BiometricKeyException implements Exception {
  const BiometricKeyException(this.reason);

  final BiometricKeyError reason;

  @override
  String toString() => 'BiometricKeyException: ${reason.name}';
}

/// Testi della richiesta biometrica (Android; su iOS il testo è
/// `NSFaceIDUsageDescription`).
@immutable
class BiometricPromptTexts {
  const BiometricPromptTexts({
    required this.title,
    required this.subtitle,
    required this.cancel,
  });

  final String title;
  final String subtitle;
  final String cancel;
}

/// Chiavi derivate dei database per lo sblocco biometrico (SEC-03, decisioni
/// D16 e D17), con `flutter_secure_storage`:
/// - Android: chiave AES nel Keystore con autenticazione biometrica forte a
///   ogni lettura e scrittura, invalidata quando si aggiunge un'impronta;
/// - iOS: Keychain con `biometryCurrentSet`, solo con codice di sblocco
///   impostato e solo su questo dispositivo.
///
/// Si salva la chiave derivata (`KdbxTransformedKey`), mai la password. Le voci
/// sono indicate dall'hash del riferimento al file: nessun nome o percorso
/// nell'archivio o nei log (SEC-01). Le preferenze ricordano per quali file la
/// biometria è attiva e con quale impronta della KDF, senza la chiave.
class BiometricKeyStore {
  BiometricKeyStore(
    this._prefs, {
    FlutterSecureStorage? storage,
    this._externalActivity,
    this.operationTimeout = const Duration(seconds: 40),
  }) : _storage = storage ?? const FlutterSecureStorage();

  static const _prefsKey = 'biometric_unlock';
  static const _declinedKey = 'biometric_unlock_declined';
  static const _namespace = 'kpm_biometric_keys';

  final SharedPreferences _prefs;
  final FlutterSecureStorage _storage;
  final ExternalActivity? _externalActivity;

  /// Limite complessivo, anche se il canale nativo non risponde.
  final Duration operationTimeout;
  final _revisions = <String, int>{};

  /// `true` se la biometria è attiva per [file].
  bool isEnabled(FileRef file) => _markers().containsKey(keyIdOf(file));

  /// Impronta della KDF della chiave salvata per [file] (non segreta: deriva
  /// dai parametri in chiaro dell'intestazione del file).
  List<int>? fingerprintOf(FileRef file) => switch (_markers()[keyIdOf(file)]) {
    final String hex => _fromHex(hex),
    _ => null,
  };

  /// Salva [key] per [file]; chiede la biometria.
  Future<void> store(
    FileRef file,
    KdbxTransformedKey key, {
    required BiometricPromptTexts texts,
  }) async {
    final id = keyIdOf(file);
    final revision = _revisions.putIfAbsent(id, () => 0);
    final clearKey = key.key.bytes;
    final String encodedKey;
    try {
      encodedKey = base64.encode(clearKey);
    } finally {
      clearKey.fillRange(0, clearKey.length, 0);
    }
    final value = jsonEncode({
      'k': encodedKey,
      'f': base64.encode(key.fingerprint),
    });
    await _guard(
      () => _storage.write(
        key: id,
        value: value,
        aOptions: _android(texts),
        iOptions: _ios,
      ),
    );
    if ((_revisions[id] ?? 0) != revision) {
      throw const BiometricKeyException(BiometricKeyError.canceled);
    }
    await _setMarker(id, _toHex(key.fingerprint));
  }

  /// Chiave salvata per [file], dopo la richiesta biometrica; `null` se non
  /// c'è più (chiave invalidata da una nuova impronta, dati rimossi): in quel
  /// caso la biometria viene disattivata per il file.
  Future<KdbxTransformedKey?> read(
    FileRef file, {
    required BiometricPromptTexts texts,
  }) async {
    if (!isEnabled(file)) return null;
    final id = keyIdOf(file);
    final revision = _revisions.putIfAbsent(id, () => 0);
    final raw = await _guard(
      () => _storage.read(key: id, aOptions: _android(texts), iOptions: _ios),
    );
    if ((_revisions[id] ?? 0) != revision) {
      throw const BiometricKeyException(BiometricKeyError.canceled);
    }
    final key = raw == null ? null : _decode(raw);
    if (key == null) await remove(file);
    return key;
  }

  /// `true` se per [file] l'utente ha chiesto di non proporre più lo
  /// sblocco biometrico (D23).
  bool isOfferDeclined(FileRef file) =>
      (_prefs.getStringList(_declinedKey) ?? const []).contains(keyIdOf(file));

  /// Non proporre più lo sblocco biometrico per [file]; resta attivabile
  /// dalle impostazioni del database.
  Future<void> declineOffer(FileRef file) => _prefs.setStringList(
    _declinedKey,
    {...?_prefs.getStringList(_declinedKey), keyIdOf(file)}.toList(),
  );

  /// Disattiva la biometria per [file] e azzera il rifiuto della proposta.
  /// Non chiede la biometria.
  Future<void> remove(FileRef file) async {
    final id = keyIdOf(file);
    _revisions[id] = (_revisions[id] ?? 0) + 1;
    final markers = _markers()..remove(id);
    await _prefs.setString(_prefsKey, jsonEncode(markers));
    try {
      await _guard(
        () =>
            _storage.delete(key: id, aOptions: _android(null), iOptions: _ios),
      );
    } on BiometricKeyException {
      // Il marcatore è già rimosso: nessun nuovo tentativo automatico.
    }
    final declined = _prefs.getStringList(_declinedKey);
    if (declined != null && declined.contains(id)) {
      await _prefs.setStringList(_declinedKey, declined..remove(id));
    }
  }

  /// Disattiva la biometria per tutti i file ("Ricorda file recenti" spento).
  Future<void> removeAll() async {
    final ids = {..._markers().keys, ..._revisions.keys}.toList();
    for (final id in ids) {
      _revisions[id] = (_revisions[id] ?? 0) + 1;
    }
    await _prefs.remove(_prefsKey);
    await _prefs.remove(_declinedKey);
    try {
      await _guard(() async {
        for (final id in ids) {
          try {
            await _storage.delete(
              key: id,
              aOptions: _android(null),
              iOptions: _ios,
            );
          } on PlatformException {
            // Le altre voci devono essere cancellate anche se una è illeggibile.
          }
        }
      });
    } on BiometricKeyException {
      // Marcatori già rimossi anche se il sistema non risponde.
    }
  }

  /// Identificatore della voce: SHA-256 del riferimento al file.
  @visibleForTesting
  static String keyIdOf(FileRef file) =>
      sha256.convert(utf8.encode(file.uri)).toString();

  static AndroidOptions _android(BiometricPromptTexts? texts) =>
      AndroidOptions.biometric(
        // Archivio dedicato e nuovo: niente migrazione dall'algoritmo
        // predefinito, che chiederebbe una seconda richiesta biometrica alla
        // prima scrittura. Se un aggiornamento del pacchetto cambiasse
        // algoritmo, le chiavi verrebbero cancellate (resetOnError) e la
        // biometria andrebbe riattivata.
        migrateOnAlgorithmChange: false,
        enforceBiometrics: true,
        requireBiometricsPerOperation: true,
        biometricType: AndroidBiometricType.strongBiometricOnly,
        storageNamespace: _namespace,
        biometricPromptTitle: texts?.title,
        biometricPromptSubtitle: texts?.subtitle,
        biometricPromptNegativeButton: texts?.cancel,
      );

  static const _ios = IOSOptions(
    accountName: _namespace,
    accessibility: KeychainAccessibility.passcode,
    accessControlFlags: [AccessControlFlag.biometryCurrentSet],
  );

  Map<String, Object?> _markers() {
    final raw = _prefs.getString(_prefsKey);
    if (raw == null) return {};
    try {
      final decoded = jsonDecode(raw);
      return decoded is Map<String, Object?> ? {...decoded} : {};
    } on FormatException {
      return {};
    }
  }

  Future<void> _setMarker(String id, String fingerprint) =>
      _prefs.setString(_prefsKey, jsonEncode(_markers()..[id] = fingerprint));

  static KdbxTransformedKey? _decode(String raw) {
    try {
      final json = jsonDecode(raw);
      if (json case {'k': final String k, 'f': final String f}) {
        final fingerprint = base64.decode(f);
        final clearKey = base64.decode(k);
        try {
          return KdbxTransformedKey(
            key: ProtectedData.fromBytes(clearKey),
            fingerprint: fingerprint,
          );
        } finally {
          clearKey.fillRange(0, clearKey.length, 0);
        }
      }
    } on FormatException {
      // Valore illeggibile: come se non ci fosse.
    }
    return null;
  }

  Future<T> _guard<T>(Future<T> Function() operation) async {
    try {
      Future<T> bounded() => operation().timeout(operationTimeout);
      return await (_externalActivity?.run(bounded) ?? bounded());
    } on TimeoutException {
      throw const BiometricKeyException(BiometricKeyError.failed);
    } on PlatformException catch (e) {
      throw BiometricKeyException(errorOf(e));
    } on MissingPluginException {
      throw const BiometricKeyException(BiometricKeyError.unavailable);
    }
  }

  /// Motivo dell'errore del plugin. Android lo riporta solo nel messaggio
  /// (codici di `BiometricPrompt`), iOS nel codice di stato del Keychain o
  /// di `LocalAuthentication`.
  @visibleForTesting
  static BiometricKeyError errorOf(PlatformException e) {
    final message = e.message ?? '';
    if (message.contains('BIOMETRIC_DEVICE_LOCKED') ||
        message.contains('Device locked') ||
        message.contains('DEVICE_LOCKED')) {
      return BiometricKeyError.failed;
    }
    if (message.contains('BIOMETRIC_UNAVAILABLE')) {
      return BiometricKeyError.unavailable;
    }
    final android = RegExp(r'Biometric authentication error \[(\d+)\]')
        .firstMatch(message);
    if (android != null) {
      return switch (int.parse(android.group(1)!)) {
        // ERROR_CANCELED, ERROR_USER_CANCELED, ERROR_NEGATIVE_BUTTON.
        5 || 10 || 13 => BiometricKeyError.canceled,
        // ERROR_HW_UNAVAILABLE, ERROR_NO_BIOMETRICS, ERROR_HW_NOT_PRESENT,
        // ERROR_NO_DEVICE_CREDENTIAL.
        1 || 11 || 12 || 14 => BiometricKeyError.unavailable,
        _ => BiometricKeyError.failed,
      };
    }
    final iosCode = switch (e.details) {
      final int code => code,
      final String text => int.tryParse(text),
      _ => int.tryParse(e.code),
    };
    return switch (iosCode) {
      // errSecUserCanceled (-128), LAError.userCancel (-2),
      // LAError.userFallback (-3), LAError.systemCancel (-4),
      // LAError.appCancel (-9).
      -128 || -2 || -3 || -4 || -9 => BiometricKeyError.canceled,
      // errSecNotAvailable (-25291), errSecInteractionNotAllowed (-25308),
      // LAError.passcodeNotSet (-5), LAError.biometryNotAvailable (-6),
      // LAError.biometryNotEnrolled (-7), LAError.notInteractive (-11),
      // LAError.watchNotAvailable / biometryDisconnected (-1004).
      -25291 || -25308 || -5 || -6 || -7 || -11 || -1004 =>
        BiometricKeyError.unavailable,
      // errSecAuthFailed (-25293), errSecItemNotFound (-25300),
      // LAError.authenticationFailed (-1), LAError.biometryLockout (-8),
      // LAError.invalidContext (-10).
      _ => BiometricKeyError.failed,
    };
  }

  static String _toHex(List<int> bytes) =>
      bytes.map((b) => b.toRadixString(16).padLeft(2, '0')).join();

  static List<int> _fromHex(String hex) => [
    for (var i = 0; i + 1 < hex.length; i += 2)
      int.parse(hex.substring(i, i + 2), radix: 16),
  ];
}

final biometricKeyStoreProvider = Provider<BiometricKeyStore>(
  (ref) => BiometricKeyStore(
    ref.watch(sharedPreferencesProvider),
    externalActivity: ref.watch(externalActivityProvider),
  ),
);

/// Database per cui proporre lo sblocco biometrico, dopo uno sblocco con
/// password (D23); `null` se non c'è nulla da proporre.
final biometricOfferProvider =
    NotifierProvider<BiometricOfferNotifier, FileRef?>(
      BiometricOfferNotifier.new,
    );

class BiometricOfferNotifier extends Notifier<FileRef?> {
  @override
  FileRef? build() => null;

  void offer(FileRef file) => state = file;

  void clear() => state = null;
}
