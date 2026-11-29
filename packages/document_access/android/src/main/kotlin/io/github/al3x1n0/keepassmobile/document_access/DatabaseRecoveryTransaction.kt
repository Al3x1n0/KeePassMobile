package io.github.al3x1n0.keepassmobile.document_access

import java.io.IOException
import java.security.MessageDigest
import java.util.concurrent.Executors

/** Every engine uses this queue for document reads, writes and metadata. */
internal object ProcessDocumentIo {
    val executor = Executors.newSingleThreadExecutor()
}

internal class DatabaseRecoveryConflict : Exception()

/** Contains encrypted, validated KDBX bytes only; never keys or credentials. */
internal interface DatabaseRecoveryStore {
    fun read(): ByteArray?
    fun write(bytes: ByteArray)
    fun delete()
}

/** All calls are serialized through ProcessDocumentIo. */
internal class DatabaseRecoveryTransaction(
    private val store: DatabaseRecoveryStore,
    private val readDocument: () -> ByteArray,
    private val writeDocument: (ByteArray) -> Unit,
) {
    fun write(bytes: ByteArray, expectedHash: String?, recoveryHash: String?) {
        val signature = byteArrayOf(3, 0xd9.toByte(), 0xa2.toByte(), 0x9a.toByte(), 0x67, 0xfb.toByte(), 0x4b, 0xb5.toByte())
        if (bytes.size < 12 || !bytes.copyOfRange(0, 8).contentEquals(signature)) throw IOException()
        val originalHash = digest(readDocument())
        if (expectedHash != null && originalHash != expectedHash) throw DatabaseRecoveryConflict()
        val pendingHash = store.read()?.let { digest(it) }
        if (pendingHash != null) {
            if (pendingHash != recoveryHash && pendingHash != originalHash) throw DatabaseRecoveryConflict()
        }
        // Commit and read back the private snapshot before any destructive provider access.
        store.write(bytes)
        if (store.read()?.contentEquals(bytes) != true) throw IOException()
        writeDocument(bytes)
        if (!readDocument().contentEquals(bytes)) throw IOException()
    }

    fun confirm(hash: String) {
        val pending = store.read() ?: return
        if (digest(pending) != hash) throw DatabaseRecoveryConflict()
        if (digest(readDocument()) != hash) throw IOException()
        store.delete()
    }

    companion object {
        fun digest(bytes: ByteArray): String = MessageDigest.getInstance("SHA-256")
            .digest(bytes).joinToString("") { "%02x".format(it) }
    }
}
