import 'dart:async';
import 'dart:io';
import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:keepass_mobile/shared/database/database_session.dart';
import 'package:keepass_mobile/shared/database/external_change.dart';
import 'package:keepass_mobile/shared/storage/file_storage.dart';
import 'package:kpasslib/kpasslib.dart';

import '../../helpers/test_database.dart';

void _rename(KdbxDatabase db) => db.meta.name = 'Saved change';

class _DamagingStorage extends FileStorage {
  _DamagingStorage({this.failWrite = false, this.damageRead = false});
  final bool failWrite;
  final bool damageRead;
  bool wrote = false;
  int confirmations = 0;

  @override
  Future<void> write(
    FileRef ref,
    Uint8List bytes, {
    String? expectedVersion,
  }) async {
    wrote = true;
    await super.write(ref, failWrite ? Uint8List(0) : bytes);
    if (failWrite) throw const FileWriteException();
  }

  @override
  Future<StoredFile> read(FileRef ref) async {
    if (wrote && damageRead) return StoredFile(ref: ref, bytes: Uint8List(0));
    return super.read(ref);
  }

  @override
  Future<void> confirmDatabase(FileRef ref, Uint8List bytes) async =>
      confirmations++;
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  for (final writeFails in [false, true]) {
    test(
      'errore ${writeFails ? 'scrittura' : 'verifica'} offre KDBX valido e mantiene hash della sessione',
      () async {
        final db = newTestDatabase();
        db.header.kdfSettings = const AesKdfSettings(rounds: 1000);
        final (file, opened) = await saveToTempFile(db);
        addTearDown(() => file.parent.deleteSync(recursive: true));
        final originalHash = fileHashOf(file.readAsBytesSync());
        final storage = _DamagingStorage(
          failWrite: writeFails,
          damageRead: !writeFails,
        );
        Uint8List? retained;
        final export = File('${file.parent.path}/emergency.kdbx');
        final container = await newTestContainer(
          file: file,
          database: opened,
          checkExternalChanges: true,
          overrides: [
            fileStorageProvider.overrideWithValue(storage),
            databaseRecoveryHandlerProvider.overrideWithValue((
              ref,
              bytes,
            ) async {
              retained = bytes;
              final verified = await KdbxDatabase.fromBytes(
                data: bytes,
                credentials: testCredentials(),
              );
              expect(verified.meta.name, 'Saved change');
              verified.clearSensitiveData();
              await export.writeAsBytes(bytes, flush: true);
            }),
          ],
        );
        addTearDown(container.dispose);
        await expectLater(
          container.read(databaseSessionProvider.notifier).apply(_rename),
          throwsA(isA<DatabaseSaveRecoveryException>()),
        );
        final session = container.read(databaseSessionProvider)!;
        expect(session.database, same(opened));
        expect(session.fileHash, originalHash);
        expect(storage.confirmations, 0);
        expect(retained, everyElement(0));
        expect((await reopenFile(export)).meta.name, 'Saved change');
        expect(
          String.fromCharCodes(export.readAsBytesSync()),
          isNot(contains('Saved change')),
        );
        final key = opened.header.transformedKey!.key;
        container.read(databaseSessionProvider.notifier).lock();
        expect(key.bytes, everyElement(0));
        expect(
          file.parent
              .listSync()
              .whereType<File>()
              .map((f) => f.path.split('/').last)
              .toSet(),
          {'prova.kdbx', 'emergency.kdbx'},
        );
      },
    );
  }
  test('blocco esplicito durante recupero azzera le chiavi ma consente export cifrato', () async {
    final db = newTestDatabase()
      ..header.kdfSettings = const AesKdfSettings(rounds: 1000);
    final (file, opened) = await saveToTempFile(db);
    addTearDown(() => file.parent.deleteSync(recursive: true));
    final ready = Completer<void>();
    final release = Completer<void>();
    Uint8List? encrypted;
    final container = await newTestContainer(
      file: file,
      database: opened,
      overrides: [
        fileStorageProvider.overrideWithValue(
          _DamagingStorage(failWrite: true),
        ),
        databaseRecoveryHandlerProvider.overrideWithValue((ref, bytes) async {
          encrypted = bytes;
          ready.complete();
          await release.future;
          final copy = await KdbxDatabase.fromBytes(
            data: bytes,
            credentials: testCredentials(),
          );
          expect(copy.meta.name, 'Saved change');
          copy.clearSensitiveData();
        }),
      ],
    );
    addTearDown(container.dispose);
    final saving = expectLater(
      container.read(databaseSessionProvider.notifier).apply(_rename),
      throwsA(isA<DatabaseSaveRecoveryException>()),
    );
    await ready.future;
    final key = opened.header.transformedKey!.key;
    container.read(databaseSessionProvider.notifier).lock();
    expect(container.read(databaseSessionProvider), isNull);
    expect(key.bytes, everyElement(0));
    release.complete();
    await saving;
    expect(encrypted, everyElement(0));
  });

  test(
    'salvataggio confermato rilegge il file e aggiorna hash solo al termine',
    () async {
      final db = newTestDatabase()
        ..header.kdfSettings = const AesKdfSettings(rounds: 1000);
      final (file, opened) = await saveToTempFile(db);
      addTearDown(() => file.parent.deleteSync(recursive: true));
      final storage = _DamagingStorage();
      final container = await newTestContainer(
        file: file,
        database: opened,
        checkExternalChanges: true,
        overrides: [fileStorageProvider.overrideWithValue(storage)],
      );
      addTearDown(container.dispose);
      await container.read(databaseSessionProvider.notifier).apply(_rename);
      expect(storage.confirmations, 1);
      expect(
        container.read(databaseSessionProvider)!.fileHash,
        fileHashOf(file.readAsBytesSync()),
      );
      expect((await reopenFile(file)).meta.name, 'Saved change');
    },
  );
}
