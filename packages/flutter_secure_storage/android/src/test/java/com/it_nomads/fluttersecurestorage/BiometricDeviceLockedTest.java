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
import com.it_nomads.fluttersecurestorage.ciphers.StorageCipherFactory;

import javax.crypto.BadPaddingException;

import static org.junit.Assert.*;

@RunWith(RobolectricTestRunner.class)
@Config(sdk = 33)
public class BiometricDeviceLockedTest {
    static final class ResetCountingStorage extends FlutterSecureStorage {
        int resetCalls;
        int retryCalls;

        ResetCountingStorage(Activity activity) { super(activity); }

        @Override void deleteAllDataAndKeys(NamespacedConfigSource source,
                                            SecurePreferencesCallback<Void> callback,
                                            boolean allowReset) {
            resetCalls++;
            super.deleteAllDataAndKeys(source, callback, allowReset);
        }

        @Override void initializeStorageCipher(NamespacedConfigSource source,
                                               SecurePreferencesCallback<Void> callback,
                                               boolean allowReset) {
            retryCalls++;
            assertFalse("retry must disable another reset", allowReset);
            callback.onError(new BadPaddingException("persistent mismatch"));
        }
    }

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

    @Test public void handleKeyMismatchPerformsOnlyOneResetAndStopsAfterRetryFailure() throws Exception {
        Activity activity = Robolectric.buildActivity(Activity.class).setup().get();
        ResetCountingStorage storage = new ResetCountingStorage(activity);
        FlutterSecureStorageConfig config = new FlutterSecureStorageConfig(
                java.util.Map.of(
                        FlutterSecureStorageConfig.PREF_OPTION_DELETE_ON_FAILURE, "true",
                        FlutterSecureStorageConfig.PREF_OPTION_MIGRATE_ON_ALGORITHM_CHANGE, "false"));
        NamespacedConfigSource source = new NamespacedConfigSource(activity, config.getEffectiveDataPrefsName());
        setField(storage, "config", config);
        setField(storage, "storageCipherFactory", new StorageCipherFactory(
                source,
                config.getPrefOptionKeyCipherAlgorithm(),
                config.getPrefOptionStorageCipherAlgorithm(),
                config));

        final int[] errors = {0};
        final Exception[] failure = {null};
        storage.handleKeyMismatch(source, new SecurePreferencesCallback<>() {
            @Override public void onSuccess(Void value) { fail("Expected persistent mismatch to fail"); }
            @Override public void onError(Exception error) { errors[0]++; failure[0] = error; }
        }, new BadPaddingException("initial mismatch"), "synthetic mismatch", true);

        assertEquals(1, storage.resetCalls);
        assertEquals(1, storage.retryCalls);
        assertEquals(1, errors[0]);
        assertNotNull(failure[0]);
        assertTrue(failure[0].getMessage().contains("after one reset"));

        storage.handleKeyMismatch(source, new SecurePreferencesCallback<>() {
            @Override public void onSuccess(Void value) { fail("Reset-disabled mismatch must fail"); }
            @Override public void onError(Exception error) { errors[0]++; }
        }, new BadPaddingException("second mismatch"), "synthetic mismatch", false);
        assertEquals("allowReset=false must not trigger another wipe", 1, storage.resetCalls);
        assertEquals(2, errors[0]);
    }

    private static void setField(Object target, String name, Object value) throws Exception {
        java.lang.reflect.Field field = FlutterSecureStorage.class.getDeclaredField(name);
        field.setAccessible(true);
        field.set(target, value);
    }
}
