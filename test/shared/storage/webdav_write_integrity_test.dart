import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:keepass_mobile/shared/database/database_session.dart';
import 'package:keepass_mobile/shared/storage/file_storage.dart';
import 'package:keepass_mobile/shared/storage/remote_cache.dart';
import 'package:keepass_mobile/shared/storage/webdav_client.dart';

import '../../helpers/memory_cache_documents.dart';
import '../../helpers/test_database.dart';

import 'package:kpasslib/kpasslib.dart';

class _Storage extends FileStorage {
  Uint8List bytes = Uint8List.fromList([1]);
  String? version;
  int reads = 0;
  int writes = 0;
  String? precondition;
  bool failRead = false;
  void Function()? afterRead;

  @override
  Future<StoredFile> read(FileRef ref) async {
    reads++;
    if (failRead) throw const RemoteUnreachableException();
    final result = StoredFile(
      ref: ref,
      bytes: Uint8List.fromList(bytes),
      version: version,
    );
    afterRead?.call();
    return result;
  }

  @override
  Future<StoredFile> readWithoutRedirects(FileRef ref) => read(ref);

  @override
  Future<void> write(
    FileRef ref,
    Uint8List value, {
    String? expectedVersion,
  }) async {
    writes++;
    precondition = expectedVersion;
    bytes = value;
  }
}

void main() {
  const file = FileRef(
    uri: 'https://dav.example/synthetic.kdbx',
    name: 'synthetic.kdbx',
  );
  test('ETag forte accetta solo entity tag HTTP validi', () {
    expect(strongEntityTag('"tag"'), '"tag"');
    expect(strongEntityTag('""'), '""');
    for (final tag in [
      null,
      'W/"tag"',
      '*',
      'tag',
      '"a","b"',
      '"line\nbreak"',
    ]) {
      expect(strongEntityTag(tag), isNull);
    }
  });
  test('senza ETag verifica aggiornamento dopo KDF e blocca il PUT', () async {
    final storage = _Storage();
    final original = await storage.read(file);
    storage.bytes = Uint8List.fromList([2]);
    await expectLater(
      storage.writeDatabase(file, Uint8List.fromList([3]), original),
      throwsA(isA<RemoteConflictException>()),
    );
    expect(storage.bytes, [2]);
    expect(storage.writes, 0);
    expect(storage.reads, 2);
  });
  test('ETag forte della nuova lettura diventa If-Match', () async {
    final storage = _Storage();
    final original = await storage.read(file);
    storage.version = '"fresh"';
    await storage.writeDatabase(file, Uint8List.fromList([3]), original);
    expect(storage.precondition, '"fresh"');
  });
  test('ETag forte iniziale non richiede un GET aggiuntivo', () async {
    final storage = _Storage()..version = '"known"';
    final original = await storage.read(file);
    await storage.writeDatabase(file, Uint8List.fromList([3]), original);
    expect(storage.reads, 1);
    expect(storage.precondition, '"known"');
  });
  test('rilettura fallita impedisce upload non condizionato', () async {
    final storage = _Storage();
    final original = await storage.read(file);
    storage.failRead = true;
    await expectLater(
      storage.writeDatabase(file, Uint8List.fromList([3]), original),
      throwsA(isA<RemoteUnreachableException>()),
    );
    expect(storage.writes, 0);
  });
  test('blocco durante ultimo GET impedisce PUT', () async {
    final storage = _Storage();
    final original = await storage.read(file);
    var locked = false;
    storage.afterRead = () => locked = true;
    await expectLater(
      storage.writeDatabase(
        file,
        Uint8List.fromList([3]),
        original,
        checkBeforeWrite: () {
          if (locked) throw const DatabaseLockedException();
        },
      ),
      throwsA(isA<DatabaseLockedException>()),
    );
    expect(storage.writes, 0);
  });
  test('conflitto senza ETag conserva cache pending e file remoto', () async {
    final base = _Storage();
    final cache = RemoteCacheStore(documents: MemoryCacheDocuments());
    final storage = CachedDatabaseStorage(base, cache);
    final db = newTestDatabase()
      ..header.kdfSettings = const AesKdfSettings(rounds: 1000);
    base.bytes = Uint8List.fromList(await db.save());
    final original = await storage.readForSave(file, null);
    db.meta.name = 'Local pending';
    final next = Uint8List.fromList(await db.save());
    base.bytes = Uint8List.fromList([2]);
    final status = await storage.writeAfterRead(file, next, original);
    expect(status.pending, isTrue);
    expect(status.error, isA<RemoteConflictException>());
    expect((await cache.read(file))!.bytes, next);
    expect(base.bytes, [2]);
    expect(base.writes, 0);
  });
}
