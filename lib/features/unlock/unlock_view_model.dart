import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:kpasslib/kpasslib.dart';

import '../../shared/database/database_errors.dart';
import '../../shared/database/database_session.dart';
import '../../shared/database/kdbx_items.dart';
import '../../shared/database/external_change.dart';
import '../../shared/security/biometric_key_store.dart';
import '../../shared/security/device_security.dart';
import '../../shared/settings/app_settings.dart';
import '../../shared/storage/file_storage.dart';
import '../../shared/storage/recent_passwords_store.dart';
import '../../shared/storage/remote_cache.dart';
import '../../shared/storage/remote_storage.dart';
import '../file_select/recent_files.dart';
import '../file_select/demo_database.dart';

/// Database da sbloccare e file chiave proposto (dai file recenti).
@immutable
class UnlockArgs {
  const UnlockArgs({
    required this.database,
    this.keyFile,
    this.offline = false,
    this.replacing,
    this.additional = false,
    this.lockGeneration,
  });

  final PickedFile database;
  final PickedFile? keyFile;
  final bool offline;

  /// Riferimento perso da sostituire soltanto dopo uno sblocco riuscito.
  final FileRef? replacing;
  final bool additional;
  final int? lockGeneration;
}

/// Sblocco del database (PasswordActivity di Keepass2Android).
///
/// Lo stato è `AsyncLoading` durante la KDF e `AsyncError` con l'errore
/// tipizzato se lo sblocco fallisce; in caso di successo apre la sessione e il
/// router passa all'elenco dei gruppi. Nessun retry automatico.
final unlockViewModelProvider =
    AsyncNotifierProvider.autoDispose<UnlockViewModel, void>(
      UnlockViewModel.new,
    );

/// Generazione osservabile del tipo di caricamento corrente.
final biometricUnlockLoadingProvider =
    NotifierProvider.autoDispose<BiometricUnlockLoadingNotifier, bool>(
      BiometricUnlockLoadingNotifier.new,
    );

class BiometricUnlockLoadingNotifier extends Notifier<bool> {
  @override
  bool build() => false;

  void setLoading(bool value) => state = value;
}

class UnlockViewModel extends AsyncNotifier<void> {
  int _attemptId = 0;
  bool _biometricLoading = false;

  bool get isBiometricLoading => _biometricLoading;

  @override
  FutureOr<void> build() {}

  /// Sblocco con password e file chiave.
  ///
  /// Se la biometria è attiva per il file, la sessione usa poi la sola chiave
  /// derivata (ADR-008); se il file è cambiato altrove (salt nuovo), la chiave
  /// salvata si aggiorna con la richiesta [biometricTexts]. Senza testi, o se
  /// l'aggiornamento non riesce, la biometria si disattiva per il file.
  Future<void> unlock({
    required UnlockArgs args,
    required String password,
    BiometricPromptTexts? biometricTexts,
  }) async {
    if (state.isLoading && !_biometricLoading) return;
    final attemptId = ++_attemptId;
    _biometricLoading = false;
    ref.read(biometricUnlockLoadingProvider.notifier).setLoading(false);
    state = const AsyncLoading();
    final result = await AsyncValue.guard(
      () => _withDemoAccess(args, () => _open(args, password, biometricTexts)),
    );
    if (ref.mounted && attemptId == _attemptId) state = result;
  }

  /// Sblocco biometrico (FullUnlock di Keepass2Android, con la chiave
  /// derivata al posto della password). Se l'utente annulla non c'è errore: resta
  /// lo sblocco con password.
  Future<void> unlockWithBiometrics({
    required UnlockArgs args,
    required BiometricPromptTexts texts,
  }) async {
    if (state.isLoading) return;
    final attemptId = ++_attemptId;
    _biometricLoading = true;
    ref.read(biometricUnlockLoadingProvider.notifier).setLoading(true);
    state = const AsyncLoading();
    final result = await AsyncValue.guard(
      () => _withDemoAccess(args, () => _openWithBiometrics(args, texts)),
    );
    if (!ref.mounted || attemptId != _attemptId) return;
    _biometricLoading = false;
    ref.read(biometricUnlockLoadingProvider.notifier).setLoading(false);
    state = switch (result) {
      AsyncError(
        error: BiometricKeyException(reason: BiometricKeyError.canceled),
      ) =>
        const AsyncData(null),
      _ => result,
    };
  }

  void cancelBiometricUnlock() {
    if (!_biometricLoading) return;
    ++_attemptId;
    _biometricLoading = false;
    ref.read(biometricUnlockLoadingProvider.notifier).setLoading(false);
    if (ref.mounted) state = const AsyncData(null);
  }

  Future<void> _withDemoAccess(
    UnlockArgs args,
    Future<void> Function() open,
  ) async {
    final demo = ref.read(demoDatabaseRepositoryProvider);
    if (!demo.isDemo(args.database.ref)) return open();
    ref.read(demoDatabaseCleanupProvider);
    final access = await demo.acquireForUnlock();
    try {
      if (ref.mounted) await open();
    } finally {
      await demo.finishOpening(access);
    }
  }

  Future<bool> _demoRemoved(DemoDatabaseRepository demo, FileRef file) async {
    if (!demo.isDemo(file)) return false;
    return demo.refreshRemovalState(
      keep: {
        for (final session
            in ref.read(databaseSessionProvider.notifier).openSessions) ...[
          session.file,
          ?session.keyFile,
        ],
      },
    );
  }

  Future<void> _open(
    UnlockArgs args,
    String password,
    BiometricPromptTexts? biometricTexts,
  ) async {
    final generation = ref
        .read(databaseSessionProvider.notifier)
        .lockGeneration;
    final storage = ref.read(fileStorageProvider);
    final databaseStorage = ref.read(databaseFileStorageProvider);
    final database = await _loadDatabase(databaseStorage, args);

    StoredFile? keyFile;
    if (args.keyFile case final picked?) {
      try {
        keyFile = await _load(storage, picked);
      } on FileUnavailableException {
        throw const KeyFileUnavailableException();
      }
    }

    final kdbx = await openDatabase(
      data: database.bytes,
      password: password,
      keyFile: keyFile?.bytes,
    );
    var started = false;
    try {
      if (!ref.mounted) return;
      final hadBiometrics = ref
          .read(biometricKeyStoreProvider)
          .isEnabled(database.ref);
      await _syncBiometricKey(database.ref, kdbx, biometricTexts);
      if (!ref.mounted) return;
      final offer = !hadBiometrics && await _canOfferBiometrics(database.ref);
      if (!ref.mounted) return;
      if (offer) ref.read(biometricOfferProvider.notifier).offer(database.ref);
      started = await _start(
        args,
        database.ref,
        keyFile?.ref,
        kdbx,
        generation: generation,
        fileHash: fileHashOf(database.bytes),
        cacheStatus: databaseStorage is CachedDatabaseStorage
            ? await databaseStorage.opened(database)
            : const RemoteCacheStatus(),
      );
    } finally {
      if (!started) kdbx.clearSensitiveData();
    }
  }

  Future<void> _openWithBiometrics(
    UnlockArgs args,
    BiometricPromptTexts texts,
  ) async {
    final attemptId = _attemptId;
    final generation = ref
        .read(databaseSessionProvider.notifier)
        .lockGeneration;
    final databaseStorage = ref.read(databaseFileStorageProvider);
    final database = await _loadDatabase(databaseStorage, args);
    if (!ref.mounted || attemptId != _attemptId) return;
    final key = await ref
        .read(biometricKeyStoreProvider)
        .read(args.database.ref, texts: texts);
    if (!ref.mounted || attemptId != _attemptId) {
      key?.key.clear();
      return;
    }
    if (key == null) {
      throw const BiometricKeyException(BiometricKeyError.invalidated);
    }
    final KdbxDatabase kdbx;
    try {
      kdbx = await openDatabaseWithKey(data: database.bytes, key: key);
    } on TransformedKeyStaleError {
      throw const BiometricKeyException(BiometricKeyError.stale);
    } on InvalidCredentialsError {
      throw const BiometricKeyException(BiometricKeyError.stale);
    } finally {
      key.key.clear();
    }
    var started = false;
    try {
      if (!ref.mounted || attemptId != _attemptId) return;
      started = await _start(
        args,
        database.ref,
        args.keyFile?.ref,
        kdbx,
        generation: generation,
        fileHash: fileHashOf(database.bytes),
        cacheStatus: databaseStorage is CachedDatabaseStorage
            ? await databaseStorage.opened(database)
            : const RemoteCacheStatus(),
      );
    } finally {
      if (!started) kdbx.clearSensitiveData();
    }
  }

  /// Proposta dello sblocco biometrico (D23): file ricordato tra i recenti,
  /// biometria non attiva e mai rifiutata per il file, biometria forte
  /// registrata sul dispositivo.
  Future<bool> _canOfferBiometrics(FileRef file) async {
    final store = ref.read(biometricKeyStoreProvider);
    if (!ref.read(appSettingsProvider).rememberRecentFiles ||
        store.isEnabled(file) ||
        store.isOfferDeclined(file)) {
      return false;
    }
    return ref.read(appSecurityProvider).hasStrongBiometrics();
  }

  /// Variante di D16 (ADR-008): con la biometria attiva la sessione usa solo
  /// la chiave derivata e, se il salt del file è cambiato, quella salvata si
  /// aggiorna.
  Future<void> _syncBiometricKey(
    FileRef file,
    KdbxDatabase kdbx,
    BiometricPromptTexts? texts,
  ) async {
    final store = ref.read(biometricKeyStoreProvider);
    final key = kdbx.header.transformedKey;
    if (key == null || !store.isEnabled(file)) return;
    withTransformedKeyOnly(kdbx);
    if (listEquals(store.fingerprintOf(file), key.fingerprint)) return;
    try {
      if (texts == null) {
        throw const BiometricKeyException(BiometricKeyError.unavailable);
      }
      await store.store(file, key, texts: texts);
    } on BiometricKeyException {
      await store.remove(file);
    }
  }

  Future<bool> _start(
    UnlockArgs args,
    FileRef database,
    FileRef? keyFile,
    KdbxDatabase kdbx, {
    required int generation,
    required String fileHash,
    required RemoteCacheStatus cacheStatus,
  }) async {
    if (!ref.mounted ||
        ref.read(databaseSessionProvider.notifier).lockGeneration !=
            generation) {
      return false;
    }
    final demo = ref.read(demoDatabaseRepositoryProvider);
    if (await _demoRemoved(demo, database) || !ref.mounted) return false;
    final settings = ref.read(appSettingsProvider);
    if (settings.rememberRecentFiles) {
      await ref
          .read(recentFilesRepositoryProvider)
          .remember(
            RecentFile(
              database: database,
              keyFile: settings.rememberKeyFile ? keyFile : null,
            ),
            replacing: args.replacing ?? args.database.ref,
            keep: {
              for (final session
                  in ref
                      .read(databaseSessionProvider.notifier)
                      .openSessions) ...[session.file, ?session.keyFile],
            },
          );
      if (!ref.mounted) return false;
      final previous = args.replacing ?? args.database.ref;
      final biometrics = ref.read(biometricKeyStoreProvider);
      if (previous != database &&
          (biometrics.isEnabled(previous) ||
              biometrics.isOfferDeclined(previous))) {
        await biometrics.remove(previous);
        if (!ref.mounted) return false;
      }
      // File remoto ricordato: con "ricorda" le credenziali vanno nell'archivio.
      await ref.read(remoteStorageProvider).commit(database);
      if (!ref.mounted) return false;
    }

    final sessions = ref.read(databaseSessionProvider.notifier);
    if (sessions.lockGeneration != generation) return false;
    sessions.trackOpeningDatabase(kdbx);
    KdbxDatabase? openingDatabase = kdbx;
    var canceled = false;
    ref.onDispose(() {
      canceled = true;
      openingDatabase?.clearSensitiveData();
    });
    final List<String> recentPasswordIds;
    try {
      recentPasswordIds = await ref
          .read(recentPasswordsStoreProvider)
          .read(
            RecentPasswordsStore.databaseKey(
              database,
              idOfUuid(kdbx.root.uuid),
            ),
          );
      if (!canceled && ref.mounted && await _demoRemoved(demo, database)) {
        return false;
      }
      if (canceled ||
          !ref.mounted ||
          sessions.lockGeneration != generation ||
          (demo.isDemo(database) && demo.isRemoved)) {
        return false;
      }
    } finally {
      openingDatabase = null;
      sessions.untrackOpeningDatabase(kdbx);
    }
    final session = DatabaseSession(
      file: database,
      keyFile: keyFile,
      database: kdbx,
      fileHash: fileHash,
      cacheStatus: cacheStatus,
      recentPasswordIds: recentPasswordIds,
    );
    if (args.additional) {
      sessions.openAdditional(session, args.lockGeneration ?? -1);
    } else {
      sessions.open(session);
    }
    if (cacheStatus.pending && !cacheStatus.offline && ref.mounted) {
      try {
        await ref.read(databaseSessionProvider.notifier).synchronize();
      } on Object {
        // Il database resta aperto dalla copia locale; lo stato visibile
        // conserva l'errore e le modifiche non caricate (ADR-017).
      }
    }
    return true;
  }

  Future<StoredFile> _loadDatabase(FileStorage storage, UnlockArgs args) async {
    final sessions = ref.read(databaseSessionProvider.notifier);
    final generation = sessions.lockGeneration;
    final recovery = await storage.readDatabaseRecovery(args.database.ref);
    if (!ref.mounted || sessions.lockGeneration != generation) {
      throw const DatabaseLockedException();
    }
    if (recovery != null) {
      await ref.read(databaseRecoveryHandlerProvider)(
        args.database.ref,
        recovery,
      );
      return StoredFile(ref: args.database.ref, bytes: recovery);
    }
    return storage is CachedDatabaseStorage
        ? storage.readForUnlock(args.database, offlineOnly: args.offline)
        : _load(storage, args.database);
  }

  static Future<StoredFile> _load(FileStorage storage, PickedFile file) async =>
      switch (file.bytes) {
        final bytes? => StoredFile(ref: file.ref, bytes: bytes),
        null => await storage.read(file.ref),
      };
}
