package com.it_nomads.fluttersecurestorage;

import android.app.Activity;
import android.security.keystore.UserNotAuthenticatedException;
import android.content.Context;
import android.content.SharedPreferences;

import org.junit.Test;
import org.junit.runner.RunWith;
import org.robolectric.Robolectric;
import org.robolectric.RobolectricTestRunner;
import org.robolectric.annotation.Config;

import static org.junit.Assert.*;

@RunWith(RobolectricTestRunner.class)
@Config(sdk = 33)
public class BiometricDeviceLockedTest {
    static final class LockedStorage extends FlutterSecureStorage {
        LockedStorage(Activity activity) { super(activity); }

        @Override void initializeStorageCipher(NamespacedConfigSource source,
                                               SecurePreferencesCallback<Void> callback,
                                               boolean allowReset) {
            callback.onError(new Exception(
                    "BIOMETRIC_DEVICE_LOCKED: Device locked",
                    new UserNotAuthenticatedException("authentication required")));
        }
    }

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

    @Test public void initializeDeviceLockedPreservesSharedPreferences() {
        Activity activity = Robolectric.buildActivity(Activity.class).setup().get();
        SharedPreferences data = activity.getSharedPreferences("locked-test", Context.MODE_PRIVATE);
        data.edit().putString("prefix_secret", "ciphertext").commit();
        FlutterSecureStorageConfig config = new FlutterSecureStorageConfig(
                java.util.Map.of(
                        FlutterSecureStorageConfig.PREF_OPTION_NAME, "locked-test",
                        FlutterSecureStorageConfig.PREF_OPTION_PREFIX, "prefix",
                        FlutterSecureStorageConfig.PREF_OPTION_DELETE_ON_FAILURE, "true"));
        final Exception[] failure = new Exception[1];
        new LockedStorage(activity).initialize(config, new SecurePreferencesCallback<>() {
            @Override public void onSuccess(Void value) { fail("Expected locked-device error"); }
            @Override public void onError(Exception error) { failure[0] = error; }
        });
        assertNotNull(failure[0]);
        assertTrue(failure[0].getMessage().startsWith("BIOMETRIC_DEVICE_LOCKED"));
        assertEquals("ciphertext", data.getString("prefix_secret", null));
    }

    @Test public void initializeStorageCipherWithResetDisabledTerminatesOnMismatch() {
        Activity activity = Robolectric.buildActivity(Activity.class).setup().get();
        FlutterSecureStorage storage = new FlutterSecureStorage(activity);
        FlutterSecureStorageConfig config = new FlutterSecureStorageConfig(
                java.util.Map.of(
                        FlutterSecureStorageConfig.PREF_OPTION_DELETE_ON_FAILURE, "true",
                        FlutterSecureStorageConfig.PREF_OPTION_MIGRATE_ON_ALGORITHM_CHANGE, "false"));
        // Il ramo allowReset=false non è autorizzato ad avviare un reset:
        // l'overload è raggiunto dal retry dopo l'unico wipe consentito.
        java.lang.reflect.Field field;
        try {
            field = FlutterSecureStorage.class.getDeclaredField("config");
            field.setAccessible(true);
            field.set(storage, config);
        } catch (Exception e) {
            throw new AssertionError(e);
        }
        NamespacedConfigSource source = new NamespacedConfigSource(activity, config.getEffectiveDataPrefsName());
        final Exception[] failure = new Exception[1];
        storage.initializeStorageCipher(source, new SecurePreferencesCallback<>() {
            @Override public void onSuccess(Void value) { fail("Expected second mismatch to terminate"); }
            @Override public void onError(Exception error) { failure[0] = error; }
        }, false);
        assertNotNull(failure[0]);
    }
}
