package com.it_nomads.fluttersecurestorage;

import android.app.Activity;
import android.os.Looper;
import io.flutter.plugin.common.BinaryMessenger;
import io.flutter.plugin.common.MethodCall;
import io.flutter.plugin.common.MethodChannel;
import org.junit.Test;
import org.junit.runner.RunWith;
import org.robolectric.Robolectric;
import org.robolectric.RobolectricTestRunner;
import org.robolectric.annotation.Config;
import org.robolectric.annotation.LooperMode;
import java.nio.ByteBuffer;
import java.time.Duration;
import java.util.Map;
import java.util.concurrent.CountDownLatch;
import java.util.concurrent.TimeUnit;
import java.util.concurrent.atomic.AtomicInteger;
import static org.junit.Assert.*;
import static org.robolectric.Shadows.shadowOf;

@RunWith(RobolectricTestRunner.class)
@Config(sdk = 33)
@LooperMode(LooperMode.Mode.PAUSED)
public class StorageOperationTimeoutTest {
    static final class SilentStorage extends FlutterSecureStorage {
        final CountDownLatch started = new CountDownLatch(1);
        volatile SecurePreferencesCallback<Void> continuation;
        int reads;
        SilentStorage(Activity activity) { super(activity); }
        @Override public void initialize(FlutterSecureStorageConfig config, SecurePreferencesCallback<Void> callback) {
            continuation = callback;
            started.countDown();
        }
        @Override public boolean containsKey(String key) { reads++; return false; }
    }

    @Test
    @Config(sdk = {24, 33})
    public void silentInitializationAndQueuedCallExpireWithoutLateRead() throws Exception {
        Activity activity = Robolectric.buildActivity(Activity.class).setup().get();
        SilentStorage storage = new SilentStorage(activity);
        FlutterSecureStoragePlugin plugin = new FlutterSecureStoragePlugin() {
            @Override FlutterSecureStorage getOrCreateStorage(FlutterSecureStorageConfig config) { return storage; }
        };
        BinaryMessenger messenger = new BinaryMessenger() {
            @Override public void send(String channel, ByteBuffer message) {}
            @Override public void send(String channel, ByteBuffer message, BinaryReply reply) {}
            @Override public void setMessageHandler(String channel, BinaryMessageHandler handler) {}
        };
        AtomicInteger errors = new AtomicInteger();
        AtomicInteger successes = new AtomicInteger();
        MethodChannel.Result result = new MethodChannel.Result() {
            @Override public void success(Object value) { successes.incrementAndGet(); }
            @Override public void error(String code, String message, Object details) { errors.incrementAndGet(); }
            @Override public void notImplemented() { fail("Unexpected method"); }
        };
        plugin.initInstance(messenger, activity);
        try {
            MethodCall call = new MethodCall("read", Map.of("key", "synthetic", "options", Map.of()));
            plugin.onMethodCall(call, result);
            assertTrue(storage.started.await(5, TimeUnit.SECONDS));
            plugin.onMethodCall(call, result);
            shadowOf(Looper.getMainLooper()).idleFor(Duration.ofSeconds(35));
            shadowOf(Looper.getMainLooper()).idle();
            assertEquals(2, errors.get());
            storage.continuation.onSuccess(null);
            shadowOf(Looper.getMainLooper()).idle();
            assertEquals(0, successes.get());
            assertEquals(0, storage.reads);
        } finally {
            plugin.onDetachedFromEngine(null);
            shadowOf(Looper.getMainLooper()).idle();
        }
    }
}
