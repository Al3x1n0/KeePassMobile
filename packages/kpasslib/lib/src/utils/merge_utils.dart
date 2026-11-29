import 'package:kpasslib/kpasslib.dart';

///A map of objects to merge.
class MergeObjectMap {
  /// The items whose remote location wins the merge.
  final remoteWins = <KdbxUuid>{};

  /// The mapping from remote binary IDs to local binary IDs.
  final binaryIds = <int, int>{};

  /// The selected parent UUID for each item before traversal starts.
  final parents = <KdbxUuid, KdbxUuid?>{};

  /// The local items.
  final items = <KdbxUuid, KdbxItem>{};

  /// The locally deleted items.
  final deleted = <KdbxUuid>{};

  /// The remote items.
  var remoteItems = <KdbxUuid, KdbxItem>{};
}

/// The merge methods.
abstract final class MergeUtils {
  /// Merge remote collection with [remoteParent] to the local one with [parent].
  /// Implements 2P-set CRDT with tombstones stored in objectMap.deleted.
  /// Assumes tombstones are already merged.
  static mergeCollection({
    required KdbxGroup parent,
    required KdbxGroup remoteParent,
    required MergeObjectMap objectMap,
  }) {
    final newItems = <KdbxItem>[];
    final seen = <KdbxUuid>{};
    for (final source in [
      ...parent.children
          .where((item) => !objectMap.remoteWins.contains(item.uuid)),
      ...remoteParent.children
          .where((item) => objectMap.remoteWins.contains(item.uuid)),
    ]) {
      if (!seen.add(source.uuid) ||
          objectMap.deleted.contains(source.uuid) ||
          objectMap.parents[source.uuid] != parent.uuid) {
        continue;
      }
      var item = objectMap.items[source.uuid];
      if (item == null) {
        item = KdbxItem.copyFrom(source, source.uuid);
        if (item is KdbxEntry && source is KdbxEntry) {
          item.binaries = {
            for (final entry in source.binaries.entries)
              entry.key: BinaryReference(objectMap.binaryIds[entry.value.id] ??
                  (throw FileCorruptedError('Missing binary reference'))),
          };
        }
        objectMap.items[item.uuid] = item;
      }
      if (objectMap.remoteWins.contains(item.uuid)) {
        item.times.locationChange = KdbxTime(
            objectMap.remoteItems[item.uuid]!.times.locationChange.time);
      }
      newItems.add(item..parent = parent);
    }

    parent.entries = newItems.whereType<KdbxEntry>().toList();
    parent.groups = newItems.whereType<KdbxGroup>().toList();
  }
}
