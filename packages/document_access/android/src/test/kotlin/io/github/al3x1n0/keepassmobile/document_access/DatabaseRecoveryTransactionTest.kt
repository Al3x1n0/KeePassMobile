package io.github.al3x1n0.keepassmobile.document_access

import java.io.IOException
import java.util.Collections
import java.util.concurrent.CountDownLatch
import java.util.concurrent.TimeUnit
import org.junit.Assert.*
import org.junit.Test

class DatabaseRecoveryTransactionTest {
    private class Store : DatabaseRecoveryStore {
        var bytes: ByteArray? = null
        var failStage = false
        override fun read() = bytes?.clone()
        override fun write(bytes: ByteArray) {
            if (failStage) throw IOException()
            this.bytes = bytes.clone()
        }
        override fun delete() { bytes = null }
    }
    private fun data(vararg values: Byte) = byteArrayOf(3, 0xd9.toByte(), 0xa2.toByte(), 0x9a.toByte(), 0x67, 0xfb.toByte(), 0x4b, 0xb5.toByte(), 1, 0, 4, 0) + values
    private fun hash(bytes: ByteArray) = DatabaseRecoveryTransaction.digest(bytes)

    @Test fun snapshotPrecedesTruncationAndSurvivesPartialWrite() {
        val store = Store()
        var document = data(1, 2)
        val next = data(3, 4)
        val transaction = DatabaseRecoveryTransaction(store, { document }) {
            assertArrayEquals(next, store.read())
            document = byteArrayOf()
            throw IOException()
        }
        assertThrows(IOException::class.java) { transaction.write(next, hash(document), null) }
        assertArrayEquals(next, store.read())
        // A fresh transaction after process recreation sees the same encrypted recovery.
        val restarted = DatabaseRecoveryTransaction(store, { document }) { document = it.clone() }
        restarted.write(next, hash(document), hash(next))
        assertArrayEquals(next, document)
        restarted.confirm(hash(next))
        assertNull(store.read())
    }

    @Test fun failedSnapshotNeverOpensDestructiveStream() {
        val store = Store().apply { failStage = true }
        var writes = 0
        val transaction = DatabaseRecoveryTransaction(store, { data(1) }) { writes++ }
        assertThrows(IOException::class.java) { transaction.write(data(2), null, null) }
        assertEquals(0, writes)
    }

    @Test fun readBackMismatchRetainsRecovery() {
        val store = Store()
        var document = data(1)
        val transaction = DatabaseRecoveryTransaction(store, { document }) { document = data(2) }
        assertThrows(IOException::class.java) { transaction.write(data(3), null, null) }
        assertArrayEquals(data(3), store.read())
        assertThrows(IOException::class.java) { transaction.confirm(hash(data(3))) }
        assertNotNull(store.read())
    }

    @Test fun concurrentEngineCannotOverwriteUnresolvedRecovery() {
        val store = Store().apply { bytes = data(9) }
        var writes = 0
        val transaction = DatabaseRecoveryTransaction(store, { data(1) }) { writes++ }
        assertThrows(DatabaseRecoveryConflict::class.java) { transaction.write(data(2), hash(data(1)), hash(data(1))) }
        assertArrayEquals(data(9), store.read())
        assertEquals(0, writes)
    }

    @Test fun staleReadAndStaleConfirmationNeverOverwriteOrDelete() {
        val store = Store()
        var document = data(1)
        val transaction = DatabaseRecoveryTransaction(store, { document }) { document = it.clone() }
        assertThrows(DatabaseRecoveryConflict::class.java) { transaction.write(data(2), hash(data(0)), null) }
        assertNull(store.read())
        transaction.write(data(2), hash(document), null)
        assertThrows(DatabaseRecoveryConflict::class.java) { transaction.confirm(hash(data(1))) }
        assertArrayEquals(data(2), store.read())
    }

    @Test fun keyFileOrPlaintextCannotEnterRecoveryStore() {
        val store = Store()
        var writes = 0
        val transaction = DatabaseRecoveryTransaction(store, { data(1) }) { writes++ }
        assertThrows(IOException::class.java) { transaction.write(ByteArray(32), null, null) }
        assertNull(store.read())
        assertEquals(0, writes)
    }

    @Test fun allEnginesSerializeReadWriteAndMetadataOnSameProcessQueue() {
        val started = CountDownLatch(1)
        val release = CountDownLatch(1)
        val events = Collections.synchronizedList(mutableListOf<String>())
        val firstEngine = ProcessDocumentIo.executor
        val secondEngine = ProcessDocumentIo.executor
        val writing = firstEngine.submit {
            events.add("snapshot")
            started.countDown()
            check(release.await(3, TimeUnit.SECONDS))
            events.add("write")
        }
        assertTrue(started.await(3, TimeUnit.SECONDS))
        val reading = secondEngine.submit { events.add("read") }
        val metadata = secondEngine.submit { events.add("metadata") }
        assertEquals(listOf("snapshot"), events.toList())
        release.countDown()
        writing.get(3, TimeUnit.SECONDS)
        reading.get(3, TimeUnit.SECONDS)
        metadata.get(3, TimeUnit.SECONDS)
        assertEquals(listOf("snapshot", "write", "read", "metadata"), events.toList())
    }
}
