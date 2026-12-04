import CryptoKit
import Foundation

internal struct DatabaseRecoveryConflict: Error {}

internal struct DatabaseRecoveryIoError: Error {}

internal struct DatabaseRecoveryInvalidKdbx: Error {}

/// Contains encrypted, validated KDBX bytes only; never keys or credentials.
internal protocol DatabaseRecoveryStore {
  func read() throws -> Data?
  func write(_ data: Data) throws
  func delete() throws
}

/// Coordinates pre-write hash check, private recovery snapshot, provider write,
/// read-back verification, and post-open confirmation.
internal final class DatabaseRecoveryTransaction {
  private static let kdbxSignature: [UInt8] = [
    0x03, 0xd9, 0xa2, 0x9a, 0x67, 0xfb, 0x4b, 0xb5,
  ]

  private let store: DatabaseRecoveryStore
  private let readDocument: () throws -> Data
  private let writeDocument: (Data) throws -> Void

  init(
    store: DatabaseRecoveryStore,
    readDocument: @escaping () throws -> Data,
    writeDocument: @escaping (Data) throws -> Void
  ) {
    self.store = store
    self.readDocument = readDocument
    self.writeDocument = writeDocument
  }

  func write(_ data: Data, expectedHash: String?, recoveryHash: String?) throws {
    guard data.count >= 12, data.prefix(8).elementsEqual(Self.kdbxSignature) else {
      throw DatabaseRecoveryInvalidKdbx()
    }
    let originalHash = Self.digest(try readDocument())
    if let expectedHash = expectedHash, originalHash != expectedHash {
      throw DatabaseRecoveryConflict()
    }
    if let pending = try store.read() {
      let pendingHash = Self.digest(pending)
      if pendingHash != recoveryHash && pendingHash != originalHash {
        throw DatabaseRecoveryConflict()
      }
    }
    // Commit and read back the private snapshot before any destructive provider access.
    try store.write(data)
    guard try store.read() == data else {
      throw DatabaseRecoveryIoError()
    }
    try writeDocument(data)
    guard try readDocument() == data else {
      throw DatabaseRecoveryIoError()
    }
  }

  func confirm(hash: String) throws {
    guard let pending = try store.read() else { return }
    if Self.digest(pending) != hash {
      throw DatabaseRecoveryConflict()
    }
    if Self.digest(try readDocument()) != hash {
      throw DatabaseRecoveryIoError()
    }
    try store.delete()
  }

  static func digest(_ data: Data) -> String {
    SHA256.hash(data: data).map { String(format: "%02x", $0) }.joined()
  }
}
