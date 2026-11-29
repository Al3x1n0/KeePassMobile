package com.it_nomads.fluttersecurestorage;

import android.os.Looper;
import io.flutter.plugin.common.MethodChannel;
import org.junit.Test;
import org.junit.runner.RunWith;
import org.robolectric.RobolectricTestRunner;
import org.robolectric.annotation.Config;
import java.util.concurrent.atomic.AtomicInteger;
import static org.junit.Assert.assertEquals;
import static org.robolectric.Shadows.shadowOf;

@RunWith(RobolectricTestRunner.class)
@Config(sdk = 33)
public class MethodResultWrapperTest {
    @Test public void lateReplyCannotAdvanceQueueTwice() {
        AtomicInteger replies = new AtomicInteger();
        AtomicInteger completed = new AtomicInteger();
        MethodChannel.Result raw = new MethodChannel.Result() {
            @Override public void success(Object value) { replies.incrementAndGet(); }
            @Override public void error(String code, String message, Object details) { replies.incrementAndGet(); }
            @Override public void notImplemented() { replies.incrementAndGet(); }
        };
        FlutterSecureStoragePlugin.MethodResultWrapper result =
                new FlutterSecureStoragePlugin.MethodResultWrapper(raw, completed::incrementAndGet);
        result.error("timeout", "BIOMETRIC_TIMEOUT", null);
        result.success(null);
        result.notImplemented();
        shadowOf(Looper.getMainLooper()).idle();
        assertEquals(1, replies.get());
        assertEquals(1, completed.get());
    }
}
