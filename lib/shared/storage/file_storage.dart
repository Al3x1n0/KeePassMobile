import 'dart:io';
import 'dart:isolate';
import 'dart:typed_data' show BytesBuilder;

import 'package:document_access/document_access.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:kpasslib/kpasslib.dart';

import '../database/external_change.dart';
import '../security/external_activity.dart';
import 'remote_storage.dart';
import 'sftp_client.dart';
import 'webdav_client.dart';

/// Riferimento a un file scelto dall'utente (database o file chiave).
@immutable
class FileRef {
  const FileRef({required this.uri, required this.name});

  /// `file://`, `content://` (Android), `bookmark:` (iOS), `app-private:demo`
  /// o `https://` / `sftp://` (file su server, mai credenziali nel riferimento).
  final String uri;

  /// Nome da mostrare.
  final String name;

  Map<String, Object> toJson() => {'uri': uri, 'name': name};

  /// `null` se [json] non ha la forma attesa.
  static FileRef? fromJson(Object? json) {
    if (json case {'uri': final String uri, 'name': final String name}) {
      return FileRef(uri: uri, name: name);
    }
    return null;
  }

  @override
  bool operator ==(Object other) => other is FileRef && other.uri == uri;

  @override
  int get hashCode => uri.hashCode;
}

/// File appena scelto, con il contenuto già letto, oppure riferimento da
/// leggere (file recenti) se [bytes] è `null`.
@immutable
class PickedFile {
  const PickedFile({required this.ref, this.bytes, this.persistent = true});

  final FileRef ref;
  final Uint8List? bytes;

  /// `false` se il sistema non concede un accesso che sopravvive al riavvio
  /// dell'app: il file andrà scelto di nuovo.
  final bool persistent;
}

/// Contenuto letto e riferimento da usare d'ora in poi: può differire da
/// quello richiesto se il sistema lo ha aggiornato (bookmark iOS obsoleto).
@immutable
class StoredFile {
  const StoredFile({required this.ref, required this.bytes, this.version});

  final FileRef ref;
  final Uint8List bytes;

  /// ETag forte della stessa lettura remota; assente per gli altri storage.
  final String? version;
}

/// Il file non è più raggiungibile (spostato, permesso revocato, riferimento
/// non valido).
final class FileUnavailableException implements Exception {
  const FileUnavailableException();
}

/// Scrittura non riuscita su un file raggiungibile.
final class FileWriteException implements Exception {
  const FileWriteException();
}

/// Lettura e scrittura dei file scelti dall'utente, nel file originale.
///
/// `file://` con `dart:io` (scrittura atomica: file temporaneo e rinomina, come
/// `FileTransactionEx` di Keepass2Android); `https://` e `sftp://` con [RemoteStorage]
/// (WebDAV e SFTP); gli altri riferimenti con il plugin nativo `document_access`.
///
/// Per i file remoti gli errori del server restano tipizzati
/// ([RemoteAuthException], [RemoteUnreachableException], …); un file che non
/// c'è più è [FileUnavailableException].
class FileStorage {
  const FileStorage([
    this._documents = const DocumentAccess(),
    this._remote,
    this._externalActivity,
  ]);

  final DocumentAccess _documents;
  final RemoteStorage? _remote;
  final ExternalActivity? _externalActivity;

  Future<StoredFile> read(FileRef ref) async {
    if (RemoteStorage.handles(ref)) {
      final remote = _remote;
      if (remote == null) throw const FileUnavailableException();
      try {
        final data = await remote.readFile(ref);
        final tag = data.etag;
        return StoredFile(
          ref: ref,
          bytes: data.bytes,
          version: strongEntityTag(tag),
        );
      } on RemoteNotFoundException {
        throw const FileUnavailableException();
      } on RemoteHttpException catch (error) {
        if (error.status == 413) {
          throw const KdbxResourceLimitError(KdbxResourceLimit.fileSize);
        }
        rethrow;
      }
    }
    if (_localFile(ref) case final file?) {
      try {
        KdbxResourceLimits.checkFileSize(await file.length());
        final bytes = BytesBuilder(copy: false);
        await for (final chunk in file.openRead()) {
          KdbxResourceLimits.checkFileSize(bytes.length + chunk.length);
          bytes.add(chunk);
        }
        return StoredFile(ref: ref, bytes: bytes.takeBytes());
      } on FileSystemException {
        throw const FileUnavailableException();
      }
    }
    try {
      final data = await _documents.read(ref.uri);
      final refreshed = switch (data.refreshedUri) {
        final uri? => FileRef(uri: uri, name: ref.name),
        null => ref,
      };
      return StoredFile(ref: refreshed, bytes: data.bytes);
    } on DocumentUnavailableException {
      throw const FileUnavailableException();
    } on DocumentAccessException catch (error) {
      if (error.code == 'too_large') {
        throw const KdbxResourceLimitError(KdbxResourceLimit.fileSize);
      }
      throw const FileUnavailableException();
    }
  }

  Future<StoredFile> readWithoutRedirects(FileRef ref) async {
    if (!RemoteStorage.handles(ref)) return read(ref);
    final remote = _remote;
    if (remote == null) throw const FileUnavailableException();
    try {
      final data = await remote.readFileWithoutRedirects(ref);
      final tag = data.etag;
      return StoredFile(
        ref: ref,
        bytes: data.bytes,
        version: strongEntityTag(tag),
      );
    } on RemoteNotFoundException {
      throw const FileUnavailableException();
    } on RemoteHttpException catch (error) {
      if (error.status == 413) {
        throw const KdbxResourceLimitError(KdbxResourceLimit.fileSize);
      }
      rethrow;
    }
  }

  /// Sostituisce l'intero contenuto del file con [bytes].
  Future<void> write(
    FileRef ref,
    Uint8List bytes, {
    String? expectedVersion,
  }) async {
    if (RemoteStorage.handles(ref)) {
      final remote = _remote;
      if (remote == null) throw const FileUnavailableException();
      try {
        await remote.write(ref, bytes, expectedVersion: expectedVersion);
      } on RemoteNotFoundException {
        throw const FileUnavailableException();
      }
      return;
    }
    if (_localFile(ref) case final file?) {
      Directory? staging;
      try {
        staging = await file.parent.createTemp('.kdbx-write-');
        final temp = File('${staging.path}/database');
        await temp.writeAsBytes(bytes, flush: true);
        await temp.rename(file.path);
      } on FileSystemException {
        if (!await file.parent.exists()) throw const FileUnavailableException();
        throw const FileWriteException();
      } finally {
        if (staging != null && await staging.exists()) {
          await staging.delete(recursive: true);
        }
      }
      return;
    }
    try {
      await _documents.write(ref.uri, bytes);
    } on DocumentUnavailableException {
      throw const FileUnavailableException();
    } on DocumentAccessException {
      throw const FileWriteException();
    }
  }

  /// Il chiamante deve aver verificato la riapertura di questi byte KDBX.
  Future<void> writeDatabase(
    FileRef ref,
    Uint8List bytes,
    StoredFile? previous, {
    String? recoveryHash,
    void Function()? checkBeforeWrite,
  }) async {
    if (RemoteStorage.handles(ref)) {
      var version = strongEntityTag(previous?.version);
      if (version == null &&
          previous != null &&
          Uri.parse(ref.uri).scheme == 'https') {
        final latest = await readWithoutRedirects(ref);
        if (!listEquals(latest.bytes, previous.bytes)) {
          throw const RemoteConflictException();
        }
        version = latest.version;
      }
      checkBeforeWrite?.call();
      await write(ref, bytes, expectedVersion: version);
      return;
    }
    checkBeforeWrite?.call();
    if (_usesDocumentRecovery(ref)) {
      try {
        await _documents.writeDatabase(
          ref.uri,
          bytes,
          expectedHash: previous == null ? null : fileHashOf(previous.bytes),
          recoveryHash: recoveryHash,
        );
      } on DocumentAccessException catch (error) {
        if (error.code == 'conflict') throw const RemoteConflictException();
        throw const FileWriteException();
      } on DocumentUnavailableException {
        throw const FileWriteException();
      }
      return;
    }
    await write(ref, bytes);
  }

  Future<Uint8List?> readDatabaseRecovery(FileRef ref) async {
    if (!_usesDocumentRecovery(ref)) {
      return null;
    }
    return _documents.readDatabaseRecovery(ref.uri);
  }

  Future<void> confirmDatabase(FileRef ref, Uint8List bytes) async {
    if (_usesDocumentRecovery(ref)) {
      await _documents.confirmDatabase(ref.uri, fileHashOf(bytes));
    }
  }

  /// Fa scegliere all'utente dove creare un file nuovo con il nome proposto
  /// [suggestedName] e vi scrive [bytes]. `null` se l'utente annulla.
  Future<FileRef?> create({
    required String suggestedName,
    required Uint8List bytes,
  }) async {
    try {
      Future<CreatedDocument?> create() =>
          _documents.create(suggestedName: suggestedName, bytes: bytes);
      final created = await (_externalActivity?.run(create) ?? create());
      if (created == null) return null;
      return FileRef(uri: created.uri, name: created.name);
    } on DocumentUnavailableException {
      throw const FileUnavailableException();
    } on DocumentAccessException {
      throw const FileWriteException();
    }
  }

  /// Riferimento stabile alla copia privata della demo, senza crearla.
  Future<FileRef> demoDatabaseRef() async => const FileRef(
    uri: DocumentAccess.demoDatabaseUri,
    name: 'Rifugio-Aurora.kdbx',
  );

  /// Installa la demo senza sovrascrivere un file già presente.
  ///
  /// Restituisce `null` se è stata rimossa definitivamente. La copia e lo
  /// stato di rimozione sono gestiti atomicamente dal canale nativo.
  Future<FileRef?> ensureDemoDatabase(Uint8List bytes) async {
    try {
      if (!await _documents.ensureDemoDatabase(bytes)) return null;
      return await demoDatabaseRef();
    } on DocumentUnavailableException {
      throw const FileUnavailableException();
    } on DocumentAccessException {
      throw const FileWriteException();
    }
  }

  /// Sostituzione condizionata sotto lock nativo, senza acquisire sessioni.
  Future<bool> updateDemoDatabase(Uint8List bytes, List<String> hashes) async {
    try {
      return await _documents.updateDemoDatabase(bytes, hashes);
    } on DocumentAccessException {
      throw const FileWriteException();
    }
  }

  /// Riapre gli accessi dopo la pulizia biometrica.
  Future<void> finishDemoDatabaseUpdate() async {
    try {
      await _documents.finishDemoDatabaseUpdate();
    } on DocumentAccessException {
      throw const FileWriteException();
    }
  }

  /// Rimuove definitivamente la demo, conservando il file con [keepFile].
  ///
  /// La cancellazione riguarda soltanto la copia privata gestita dall'app.
  /// Gli accessi trattenuti con [retainDemoDatabase] rinviano la cancellazione
  /// fino all'ultimo [releaseDemoDatabase], anche fra motori Flutter diversi.
  Future<void> deleteDemoDatabase({bool keepFile = false}) async {
    try {
      await _documents.deleteDemoDatabase(keepFile: keepFile);
    } on DocumentUnavailableException {
      throw const FileUnavailableException();
    } on DocumentAccessException {
      throw const FileWriteException();
    }
  }

  /// Trattiene la demo per una sessione se esiste e non è stata rimossa.
  ///
  /// Restituisce `false` se la copia è assente o rimossa. Un accesso già
  /// acquisito può continuare a leggere e scrivere fino a [releaseDemoDatabase].
  Future<bool> retainDemoDatabase() async {
    try {
      return await _documents.retainDemoDatabase();
    } on DocumentUnavailableException {
      throw const FileUnavailableException();
    } on DocumentAccessException {
      throw const FileWriteException();
    }
  }

  /// Rilascia un accesso alla demo acquisito dal motore corrente.
  Future<void> releaseDemoDatabase() async {
    try {
      await _documents.releaseDemoDatabase();
    } on DocumentUnavailableException {
      throw const FileUnavailableException();
    } on DocumentAccessException {
      throw const FileWriteException();
    }
  }

  /// Verifica la rimozione persistente condivisa da tutti i motori Flutter.
  Future<bool> isDemoDatabaseRemoved() async {
    try {
      return await _documents.isDemoDatabaseRemoved();
    } on DocumentUnavailableException {
      throw const FileUnavailableException();
    } on DocumentAccessException {
      throw const FileUnavailableException();
    }
  }

  /// Rinuncia al permesso persistente sul file, se esiste. Non fallisce mai:
  /// un permesso già perso non è un errore.
  Future<void> release(FileRef ref) async {
    if (RemoteStorage.handles(ref)) {
      await _remote?.release(ref);
      return;
    }
    if (_localFile(ref) != null) return;
    try {
      await _documents.release(ref.uri);
    } on DocumentUnavailableException {
      // Già rilasciato.
    } on DocumentAccessException {
      // Ignorato: al massimo resta un permesso inutilizzato.
    }
  }

  static File? _localFile(FileRef ref) {
    final uri = Uri.tryParse(ref.uri);
    return uri != null && uri.scheme == 'file' ? File.fromUri(uri) : null;
  }

  static bool _usesDocumentRecovery(FileRef ref) =>
      !RemoteStorage.handles(ref) &&
      _localFile(ref) == null &&
      ref.uri != DocumentAccess.demoDatabaseUri;
}

final fileStorageProvider = Provider<FileStorage>(
  (ref) => FileStorage(
    const DocumentAccess(),
    ref.watch(remoteStorageProvider),
    ref.watch(externalActivityProvider),
  ),
);

/// Lettura annullabile che usa solo credenziali e chiavi server già autorizzate.
class RestrictedFileRead {
  RestrictedFileRead(this.storage, this.file);
  final FileStorage storage;
  final FileRef file;
  bool _canceled = false;
  Isolate? _isolate;
  ReceivePort? _port;

  void cancel() {
    _canceled = true;
    _isolate?.kill(priority: Isolate.immediate);
    _port?.close();
  }

  Future<StoredFile> run() async {
    if (!RemoteStorage.handles(file)) {
      final result = await storage.readWithoutRedirects(file);
      if (_canceled) throw const FileUnavailableException();
      return result;
    }
    final remote = storage._remote;
    if (remote == null) throw const FileUnavailableException();
    var credentials =
        remote.session.credentialsOf(file) ?? await remote.store.read(file);
    if (_canceled) throw const FileUnavailableException();
    if (credentials == null) throw const RemoteCanceledException();
    final uri = Uri.parse(file.uri);
    final trusted = remote.trust.fingerprints(serverOf(uri));
    final sshHost = remote.trust.sshHost(serverOf(uri));
    if (uri.scheme == 'sftp' && sshHost == null) {
      throw const RemoteCanceledException();
    }
    final port = ReceivePort();
    _port = port;
    final spawning = Isolate.spawn(_restrictedReadWorker, (
      port.sendPort,
      file.uri,
      credentials,
      trusted,
      sshHost,
    ));
    credentials = null;
    final isolate = await spawning;
    _isolate = isolate;
    try {
      if (_canceled) throw const FileUnavailableException();
      final result = await port.first;
      if (_canceled) throw const FileUnavailableException();
      if (result is KdbxResourceLimitError) throw result;
      if (result is! RemoteFile) throw const FileUnavailableException();
      final tag = result.etag;
      return StoredFile(
        ref: file,
        bytes: result.bytes,
        version: strongEntityTag(tag),
      );
    } finally {
      isolate.kill(priority: Isolate.immediate);
      _isolate = null;
      port.close();
      _port = null;
    }
  }
}

Future<void> _restrictedReadWorker(
  (SendPort, String, RemoteCredentials, Set<String>, String?) args,
) async {
  final (port, address, credentials, trusted, sshHost) = args;
  try {
    final uri = Uri.parse(address);
    final result = uri.scheme == 'sftp'
        ? await const SftpStorageClient().get(
            uri,
            credentials: credentials,
            verifyHost: (type, fingerprint) async =>
                '$type $fingerprint' == sshHost,
          )
        : await const WebDavClient().getWithoutRedirects(
            uri,
            credentials: credentials,
            trusted: trusted,
          );
    port.send(result);
  } on KdbxResourceLimitError catch (error) {
    port.send(error);
  } on RemoteHttpException catch (error) {
    port.send(
      error.status == 413
          ? const KdbxResourceLimitError(KdbxResourceLimit.fileSize)
          : null,
    );
  } catch (_) {
    port.send(null);
  }
}

/// Selettore di documenti del sistema, con accesso persistente al file scelto.
class FilePickerService {
  const FilePickerService([
    this._documents = const DocumentAccess(),
    this._externalActivity,
  ]);

  final DocumentAccess _documents;
  final ExternalActivity? _externalActivity;

  /// [imagesOnly] abilita il filtro immagini e il limite sorgente di 15 MB.
  /// `null` se l'utente annulla.
  Future<PickedFile?> pick({bool imagesOnly = false}) async {
    final PickedDocument? picked;
    try {
      picked =
          await (_externalActivity?.run(
                () => _documents.pick(imagesOnly: imagesOnly),
              ) ??
              _documents.pick(imagesOnly: imagesOnly));
    } on DocumentAccessException catch (error) {
      if (error.code == 'too_large') {
        throw const KdbxResourceLimitError(KdbxResourceLimit.fileSize);
      }
      rethrow;
    }
    if (picked == null) return null;
    return PickedFile(
      ref: FileRef(uri: picked.uri, name: picked.name),
      bytes: picked.bytes,
      persistent: picked.persistent,
    );
  }
}

final filePickerServiceProvider = Provider<FilePickerService>(
  (ref) => FilePickerService(
    const DocumentAccess(),
    ref.watch(externalActivityProvider),
  ),
);
