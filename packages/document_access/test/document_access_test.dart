import 'package:document_access/document_access.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  final messenger =
      TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger;
  const access = DocumentAccess();
  final calls = <MethodCall>[];

  void reply(Object? Function(MethodCall call) handler) {
    messenger.setMockMethodCallHandler(DocumentAccess.channel, (call) async {
      calls.add(call);
      return handler(call);
    });
  }

  setUp(calls.clear);
  tearDown(
    () => messenger.setMockMethodCallHandler(DocumentAccess.channel, null),
  );

  test(
    'KDBX: snapshot, recupero e conferma inoltrano solo byte e hash',
    () async {
      final bytes = Uint8List.fromList([1, 2, 3]);
      reply((call) => call.method == 'readDatabaseRecovery' ? bytes : null);
      await access.writeDatabase(
        'content://synthetic/1',
        bytes,
        expectedHash: 'old-hash',
        recoveryHash: 'recovery-hash',
      );
      expect(calls.last.arguments, {
        'uri': 'content://synthetic/1',
        'bytes': bytes,
        'expectedHash': 'old-hash',
        'recoveryHash': 'recovery-hash',
      });
      expect(await access.readDatabaseRecovery('content://synthetic/1'), bytes);
      await access.confirmDatabase('content://synthetic/1', 'new-hash');
      expect(calls.map((call) => call.method), [
        'writeDatabase',
        'readDatabaseRecovery',
        'confirmDatabase',
      ]);
      expect(calls.last.arguments, {
        'uri': 'content://synthetic/1',
        'hash': 'new-hash',
      });
    },
  );

  test('KDBX senza recupero: restituisce null', () async {
    reply((_) => null);
    expect(await access.readDatabaseRecovery('content://synthetic/1'), isNull);
  });

  test('upgrade demo: inoltra asset e hash, poi completa la pulizia', () async {
    reply((call) => call.method == 'updateDemoDatabase' ? true : null);
    final bytes = Uint8List.fromList([1, 2]);
    expect(await access.updateDemoDatabase(bytes, ['abc']), isTrue);
    await access.finishDemoDatabaseUpdate();
    expect(calls.first.method, 'updateDemoDatabase');
    expect(calls.first.arguments, {
      'bytes': bytes,
      'hashes': ['abc'],
    });
    expect(calls.last.method, 'finishDemoDatabaseUpdate');
  });

  test('pick: restituisce uri, nome e contenuto', () async {
    reply(
      (_) => {
        'uri': 'content://provider/doc/1',
        'name': 'prova.kdbx',
        'bytes': Uint8List.fromList([1, 2, 3]),
        'persistent': true,
      },
    );

    final picked = await access.pick();

    expect(picked?.uri, 'content://provider/doc/1');
    expect(picked?.name, 'prova.kdbx');
    expect(picked?.bytes, [1, 2, 3]);
    expect(picked?.persistent, isTrue);
    expect(calls.single.method, 'pick');
  });

  test(
    'pick immagini: filtro e limite nativo separati dai documenti',
    () async {
      reply((_) => null);
      await access.pick(imagesOnly: true);
      expect(calls.single.arguments, {'imagesOnly': true});
      calls.clear();
      await access.pick();
      expect(calls.single.arguments, isNull);
    },
  );

  test('pick immagini: conserva la categoria too_large del plugin', () async {
    reply((_) => throw PlatformException(code: 'too_large'));
    await expectLater(
      access.pick(imagesOnly: true),
      throwsA(
        isA<DocumentAccessException>().having(
          (e) => e.code,
          'code',
          'too_large',
        ),
      ),
    );
  });

  test('pick annullato: null', () async {
    reply((_) => null);
    expect(await access.pick(), isNull);
  });

  test('read: contenuto e riferimento aggiornato', () async {
    reply(
      (_) => {
        'bytes': Uint8List.fromList([9]),
        'refreshedUri': 'bookmark:nuovo',
      },
    );

    final data = await access.read('bookmark:vecchio');

    expect(data.bytes, [9]);
    expect(data.refreshedUri, 'bookmark:nuovo');
    expect(calls.single.arguments, {'uri': 'bookmark:vecchio'});
  });

  test('read senza riferimento aggiornato', () async {
    reply((_) => {'bytes': Uint8List(0)});
    expect((await access.read('content://x')).refreshedUri, isNull);
  });

  test('write: inoltra uri e contenuto', () async {
    reply((_) => null);

    await access.write('content://x', Uint8List.fromList([4, 5]));

    expect(calls.single.method, 'write');
    expect(calls.single.arguments, {
      'uri': 'content://x',
      'bytes': [4, 5],
    });
  });

  test(
    'create: inoltra nome proposto e contenuto, restituisce il documento',
    () async {
      reply(
        (_) => {
          'uri': 'content://provider/doc/2',
          'name': 'keepass (1).kdbx',
          'persistent': true,
        },
      );

      final created = await access.create(
        suggestedName: 'keepass.kdbx',
        bytes: Uint8List.fromList([7, 8]),
      );

      expect(calls.single.method, 'create');
      expect(calls.single.arguments, {
        'name': 'keepass.kdbx',
        'bytes': [7, 8],
      });
      expect(created?.uri, 'content://provider/doc/2');
      expect(created?.name, 'keepass (1).kdbx');
      expect(created?.persistent, isTrue);
    },
  );

  test('create annullato: null', () async {
    reply((_) => null);
    expect(
      await access.create(suggestedName: 'a.kdbx', bytes: Uint8List(0)),
      isNull,
    );
  });

  test('release: inoltra uri', () async {
    reply((_) => null);
    await access.release('content://x');
    expect(calls.single.method, 'release');
  });

  test(
    'demo: installazione privata e rimozione rinviata usano il canale',
    () async {
      reply((call) => call.method == 'ensureDemoDatabase' ? true : null);
      final bytes = Uint8List.fromList([1, 2, 3]);

      expect(await access.ensureDemoDatabase(bytes), isTrue);
      await access.deleteDemoDatabase(keepFile: true);
      await access.deleteDemoDatabase();

      expect(calls.map((call) => call.method), [
        'ensureDemoDatabase',
        'deleteDemoDatabase',
        'deleteDemoDatabase',
      ]);
      expect(calls[0].arguments, {'bytes': bytes});
      expect(calls[1].arguments, {'keepFile': true});
      expect(calls[2].arguments, {'keepFile': false});
    },
  );

  test('demo rimossa: il canale impedisce una nuova installazione', () async {
    reply((_) => false);
    expect(await access.ensureDemoDatabase(Uint8List(1)), isFalse);
  });

  test(
    'demo: una risposta assente non equivale a rimozione definitiva',
    () async {
      reply((_) => null);
      await expectLater(
        access.ensureDemoDatabase(Uint8List(1)),
        throwsA(isA<DocumentAccessException>()),
      );
    },
  );

  test(
    'demo: accesso di sessione e stato rimozione condivisi dal canale',
    () async {
      reply(
        (call) => switch (call.method) {
          'retainDemoDatabase' => true,
          'isDemoDatabaseRemoved' => false,
          _ => null,
        },
      );

      expect(await access.retainDemoDatabase(), isTrue);
      expect(await access.isDemoDatabaseRemoved(), isFalse);
      await access.releaseDemoDatabase();

      expect(calls.map((call) => call.method), [
        'retainDemoDatabase',
        'isDemoDatabaseRemoved',
        'releaseDemoDatabase',
      ]);
      expect(calls.map((call) => call.arguments), everyElement(isNull));
    },
  );

  test('demo rimossa: accesso rifiutato e stato nativo leggibile', () async {
    reply((call) => call.method == 'isDemoDatabaseRemoved');
    expect(await access.retainDemoDatabase(), isFalse);
    expect(await access.isDemoDatabaseRemoved(), isTrue);
  });

  test(
    'demo: risposte assenti non autorizzano accessi o nascondono rimozioni',
    () async {
      reply((_) => null);
      await expectLater(
        access.retainDemoDatabase(),
        throwsA(isA<DocumentAccessException>()),
      );
      await expectLater(
        access.isDemoDatabaseRemoved(),
        throwsA(isA<DocumentAccessException>()),
      );
    },
  );

  test('errore "unavailable": DocumentUnavailableException', () {
    reply((_) => throw PlatformException(code: 'unavailable'));
    expect(
      access.read('content://x'),
      throwsA(isA<DocumentUnavailableException>()),
    );
  });

  test('altri errori: DocumentAccessException con il codice', () {
    reply((_) => throw PlatformException(code: 'busy'));
    expect(
      access.pick(),
      throwsA(
        isA<DocumentAccessException>().having((e) => e.code, 'code', 'busy'),
      ),
    );
  });

  test('risposta inattesa: DocumentAccessException io', () {
    reply((_) => {'altro': 1});
    expect(access.read('content://x'), throwsA(isA<DocumentAccessException>()));
  });

  test('plugin assente: DocumentAccessException no_plugin', () {
    expect(
      access.read('content://x'),
      throwsA(
        isA<DocumentAccessException>().having(
          (e) => e.code,
          'code',
          'no_plugin',
        ),
      ),
    );
  });
  test('cache: lettura opaca identificata solo dall’hash', () async {
    reply((_) => Uint8List.fromList([1, 2, 3]));
    expect(await access.readRemoteCache('synthetic-hash'), [1, 2, 3]);
    expect(calls.single.method, 'readRemoteCache');
    expect(calls.single.arguments, {'id': 'synthetic-hash'});
  });

  test(
    'cache: elenco degli identificativi senza riferimenti ai file',
    () async {
      final ids = ['a' * 64, 'b' * 64];
      reply((_) => ids);
      expect(await access.listRemoteCacheIds(), ids);
      expect(calls.single.method, 'listRemoteCacheIds');
      expect(calls.single.arguments, isNull);
    },
  );

  test('cache: cancellazione con il solo identificativo e token CAS', () async {
    reply((_) => false);
    final token = Uint8List(32);
    final id = 'a' * 64;
    expect(await access.deleteRemoteCache(id, token), isFalse);
    expect(calls.single.method, 'deleteRemoteCache');
    expect(calls.single.arguments, {'id': id, 'expected': token});
  });

  test(
    'cache: scrittura atomica porta il token CAS al codice nativo',
    () async {
      reply((_) => false);
      final token = Uint8List(32);
      final record = Uint8List(40);
      expect(
        await access.writeRemoteCache(
          'synthetic-hash',
          record,
          expectedToken: token,
        ),
        isFalse,
      );
      expect(calls.single.method, 'writeRemoteCache');
      expect(calls.single.arguments, {
        'id': 'synthetic-hash',
        'bytes': record,
        'expected': token,
      });
    },
  );
}
