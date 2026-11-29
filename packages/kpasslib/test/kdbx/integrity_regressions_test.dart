import 'dart:typed_data';

import 'package:kpasslib/kpasslib.dart';
import 'package:kpasslib/src/utils/byte_utils.dart';
import 'package:test/test.dart';

KdbxTime time(int day) => KdbxTime(DateTime.utc(2026, 1, day));
KdbxDatabase create() => KdbxDatabase.create(
      credentials:
          KdbxCredentials(password: ProtectedData.fromString('synthetic')),
      name: 'Synthetic integrity tests',
    )..header.kdfSettings = const AesKdfSettings(rounds: 1000);

Future<KdbxDatabase> clone(KdbxDatabase db) async => KdbxDatabase.fromBytes(
      data: Uint8List.fromList(await db.save()),
      credentials:
          KdbxCredentials(password: ProtectedData.fromString('synthetic')),
    );

void main() {
  test('merge rimappa allegati correnti e cronologia senza scambi o perdite',
      () async {
    final local = create();
    final existing = local.createEntry(parent: local.root);
    existing.times.modification = time(1);
    existing.binaries['local'] =
        local.binaries.add(PlainBinary(data: [1], compressed: false));
    final remote = await clone(local);
    // Gli stessi ID numerici ora identificano contenuti diversi sui due lati.
    final localOnly = local.createEntry(parent: local.root);
    localOnly.binaries['local-only'] =
        local.binaries.add(PlainBinary(data: [2], compressed: false));
    final changed = remote.root.entries.single;
    changed.pushHistory();
    changed.times.modification = time(3);
    changed.binaries['remote'] =
        remote.binaries.add(PlainBinary(data: [3], compressed: false));
    changed.pushHistory();
    changed.times.modification = time(4);
    changed.binaries['remote'] = remote.binaries
        .add(ProtectedBinary(protectedData: ProtectedData.fromBytes([4])));
    final added = remote.createEntry(parent: remote.root);
    added.binaries['new'] =
        remote.binaries.add(PlainBinary(data: [5], compressed: false));
    added.times.modification = time(2);
    added.pushHistory();
    added.times.modification = time(5);

    local.merge(remote);
    local.cleanup(binaries: true);
    final merged =
        local.root.entries.firstWhere((e) => e.uuid == existing.uuid);
    expect(local.binaries.getByRef(merged.binaries['remote']!)?.data, [4]);
    expect(
        local.binaries
            .getByRef(merged.history
                .firstWhere((e) => e.times.modification == time(3))
                .binaries['remote']!)
            ?.data,
        [3]);
    expect(
        local.binaries.getByRef(localOnly.binaries['local-only']!)?.data, [2]);
    final imported = local.root.entries.firstWhere((e) => e.uuid == added.uuid);
    expect(local.binaries.getByRef(imported.binaries['new']!)?.data, [5]);
    expect(
        local.binaries.getByRef(imported.history.single.binaries['new']!)?.data,
        [5]);
    final reopened = await clone(local);
    expect(reopened.root.allEntries.length, 3);
    local.merge(remote);
    expect(local.root.allEntries.map((e) => e.uuid).toSet().length, 3);
    // Il database remoto non viene rimappato in-place.
    expect(remote.binaries.getByRef(changed.binaries['remote']!)?.data, [4]);
  });

  for (final remoteNewer in [false, true]) {
    test(
        'spostamento concorrente in gruppo remoto nuovo: remoto recente $remoteNewer',
        () async {
      final local = create();
      final entry = local.createEntry(parent: local.root);
      final remote = await clone(local);
      final localGroup = local.createGroup(parent: local.root, name: 'Local');
      final remoteGroup =
          remote.createGroup(parent: remote.root, name: 'Remote');
      local.move(item: entry, target: localGroup);
      entry.times.locationChange = time(remoteNewer ? 2 : 4);
      final remoteEntry = remote.root.entries.single;
      remote.move(item: remoteEntry, target: remoteGroup);
      remoteEntry.times.locationChange = time(3);
      remoteEntry.times.modification = time(5);
      local.merge(remote);
      expect(local.root.allEntries.length, 1);
      expect(local.root.allEntries.single.times.locationChange,
          time(remoteNewer ? 3 : 4));
      expect(local.root.allEntries.single.parent?.uuid,
          remoteNewer ? remoteGroup.uuid : localGroup.uuid);
      local.merge(remote);
      expect(local.root.allEntries.length, 1);
      final reopened = await clone(local);
      reopened.merge(remote);
      expect(reopened.root.allEntries.length, 1);
    });
  }

  for (final flag in [0, 1]) {
    test('inner header binary flag $flag conserva protezione', () {
      final header = KdbxHeader.create(credentials: KdbxCredentials());
      // Binary field followed by an end marker; validation runs after the binary.
      header.crsAlgorithm = CrsAlgorithm.chaCha20;
      header.protectedStreamKey = Uint8List(64);
      header.readInnerHeader(BytesReader(
          Uint8List.fromList([3, 2, 0, 0, 0, flag, 42, 0, 0, 0, 0, 0])));
      final binary = header.binaries.all.single;
      expect(binary, flag == 1 ? isA<ProtectedBinary>() : isA<PlainBinary>());
      expect(binary.data, [42]);
    });
  }
  test('inner header binary vuoto genera errore tipizzato senza StateError',
      () {
    final header = KdbxHeader.create(credentials: KdbxCredentials());
    expect(
        () => header
            .readInnerHeader(BytesReader(Uint8List.fromList([3, 0, 0, 0, 0]))),
        throwsA(isA<FileCorruptedError>()));
  });
}
