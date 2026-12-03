package com.it_nomads.fluttersecurestorage;

import android.app.Activity;
import android.security.keystore.UserNotAuthenticatedException;

import org.junit.Test;
import org.junit.runner.RunWith;
import org.robolectric.Robolectric;
import org.robolectric.RobolectricTestRunner;
import org.robolectric.annotation.Config;

import static org.junit.Assert.*;

@RunWith(RobolectricTestRunner.class)
@Config(sdk = 33)
public class BiometricDeviceLockedTest {
    private static Throwable keyStoreException(String message) throws Exception {
        java.lang.reflect.Constructor<?> constructor = android.security.KeyStoreException.class
                .getDeclaredConstructor();
        constructor.setAccessible(true);
        android.security.KeyStoreException exception =
                (android.security.KeyStoreException) constructor.newInstance();
        exception.initCause(new Exception(message));
        return exception;
    }

    @Test public void recognizesDeviceLockedCauseInThrowableChain() {
        FlutterSecureStorage storage = new FlutterSecureStorage(
                Robolectric.buildActivity(Activity.class).setup().get());
        try {
            assertTrue(storage.isBiometricDeviceLocked(new RuntimeException(
                    "wrapper", keyStoreException("Device locked"))));
            assertTrue(storage.isBiometricDeviceLocked(new RuntimeException(
                    "wrapper", keyStoreException("DEVICE_LOCKED error -72"))));
        } catch (Exception e) {
            throw new AssertionError(e);
        }
        assertTrue(storage.isBiometricDeviceLocked(new RuntimeException(
                "wrapper", new UserNotAuthenticatedException("authentication required"))));
        assertFalse(storage.isBiometricDeviceLocked(new RuntimeException("permanent mismatch")));
    }
}
