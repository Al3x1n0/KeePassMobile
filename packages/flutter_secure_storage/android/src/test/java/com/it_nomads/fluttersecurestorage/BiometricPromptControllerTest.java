package com.it_nomads.fluttersecurestorage;

import android.app.Activity;
import android.hardware.biometrics.BiometricPrompt;
import android.os.CancellationSignal;
import android.os.Looper;
import org.junit.Before;
import org.junit.Test;
import org.junit.runner.RunWith;
import org.robolectric.Robolectric;
import org.robolectric.RobolectricTestRunner;
import org.robolectric.annotation.Config;
import org.robolectric.annotation.LooperMode;
import java.time.Duration;
import java.util.ArrayDeque;
import java.util.HashMap;
import java.util.concurrent.atomic.AtomicBoolean;
import static org.junit.Assert.*;
import static org.robolectric.Shadows.shadowOf;

@RunWith(RobolectricTestRunner.class)
@Config(sdk = 33)
@LooperMode(LooperMode.Mode.PAUSED)
public class BiometricPromptControllerTest {
    Activity activity;
    BiometricPromptController controller;
    ArrayDeque<Runnable> worker = new ArrayDeque<>();
    BiometricPrompt.AuthenticationCallback system;
    CancellationSignal cancellation;
    Runnable negative;
    int launches, successes, errors;
    String message;
    FlutterSecureStorageConfig config = new FlutterSecureStorageConfig(new HashMap<>());
    SecurePreferencesCallback<BiometricPrompt.AuthenticationResult> callback = new SecurePreferencesCallback<>() {
        @Override public void onSuccess(BiometricPrompt.AuthenticationResult result) { successes++; }
        @Override public void onError(Exception e) { errors++; message = e.getMessage(); }
    };

    @Before public void setup() {
        activity = Robolectric.buildActivity(Activity.class).setup().get();
        controller = new BiometricPromptController(worker::add, (owner, cipher, options, texts, signal, executor, cb, cancel) -> {
            assertSame(activity, owner);
            assertSame(Looper.getMainLooper(), Looper.myLooper());
            launches++;
            cancellation = signal;
            system = cb;
            negative = cancel;
        });
        controller.attach(activity);
    }
    void start() {
        controller.authenticate(null, config, config, callback, () -> true);
        shadowOf(Looper.getMainLooper()).idle();
    }
    void drain() { while (!worker.isEmpty()) worker.removeFirst().run(); }

    @Test public void successContinuesOnWorkerExactlyOnce() {
        start();
        system.onAuthenticationSucceeded(null);
        system.onAuthenticationError(5, "late");
        assertEquals(0, successes);
        drain();
        assertEquals(1, successes);
        shadowOf(Looper.getMainLooper()).idleFor(Duration.ofSeconds(31));
        drain();
        assertEquals(0, errors);
    }
    @Test public void silentSystemTimesOutAndIgnoresLateSuccess() {
        start();
        shadowOf(Looper.getMainLooper()).idleFor(Duration.ofMillis(BiometricPromptController.TIMEOUT_MILLIS));
        assertTrue(cancellation.isCanceled());
        system.onAuthenticationSucceeded(null);
        drain();
        assertEquals("BIOMETRIC_TIMEOUT", message);
        assertEquals(1, errors);
        assertEquals(0, successes);
        start();
        assertEquals(2, launches);
    }
    @Test public void negativeButtonFinishesWithoutSystemError() {
        start();
        negative.run();
        system.onAuthenticationError(13, "late");
        drain();
        assertTrue(cancellation.isCanceled());
        assertTrue(message.contains("[13]"));
        assertEquals(1, errors);
    }
    @Test public void failedFingerprintKeepsPromptOpen() {
        start();
        system.onAuthenticationFailed();
        drain();
        assertEquals(0, errors);
        system.onAuthenticationSucceeded(null);
        drain();
        assertEquals(1, successes);
    }
    @Test public void detachCancelsAndReattachCanRetry() {
        start();
        controller.detach();
        assertTrue(cancellation.isCanceled());
        system.onAuthenticationSucceeded(null);
        drain();
        assertEquals(1, errors);
        assertEquals(0, successes);
        controller.attach(activity);
        start();
        assertEquals(2, launches);
    }
    @Test public void headlessEngineFailsWithoutPrompt() {
        controller.detach();
        start();
        drain();
        assertEquals(0, launches);
        assertTrue(message.contains("BIOMETRIC_UNAVAILABLE"));
    }
    @Test public void concurrentPromptCannotReplaceActivePrompt() {
        start();
        CancellationSignal first = cancellation;
        start();
        drain();
        assertEquals(1, errors);
        assertEquals(1, launches);
        assertFalse(first.isCanceled());
        system.onAuthenticationSucceeded(null);
        drain();
        assertEquals(1, successes);
    }
    @Test public void oemErrorStartingPromptFailsCleanly() {
        controller = new BiometricPromptController(worker::add, (a, c, o, t, s, e, cb, n) -> {
            throw new NoSuchFieldError("synthetic failure");
        });
        controller.attach(activity);
        start(); drain();
        assertEquals(1, errors);
        assertEquals("Biometric prompt could not be started", message);
    }
    @Test public void oemErrorInCryptoContinuationFailsCleanly() {
        controller.authenticate(null, config, config, new SecurePreferencesCallback<>() {
            @Override public void onSuccess(BiometricPrompt.AuthenticationResult result) {
                throw new NoSuchFieldError("synthetic failure");
            }
            @Override public void onError(Exception e) { errors++; }
        }, () -> true);
        shadowOf(Looper.getMainLooper()).idle();
        system.onAuthenticationSucceeded(null);
        drain();
        assertEquals(1, errors);
    }
    @Test public void expiredOperationCannotLaunchOrContinue() {
        controller.authenticate(null, config, config, callback, () -> false);
        shadowOf(Looper.getMainLooper()).idle();
        assertEquals(0, launches);
        AtomicBoolean active = new AtomicBoolean(true);
        controller.authenticate(null, config, config, callback, active::get);
        shadowOf(Looper.getMainLooper()).idle();
        system.onAuthenticationSucceeded(null);
        active.set(false);
        drain();
        assertEquals(0, successes);
    }
    @Test public void backgroundCancelsAndCannotLaunchUntilResumed() {
        start();
        controller.suspend();
        assertTrue(cancellation.isCanceled());
        drain();
        start(); drain();
        assertEquals(1, launches);
        assertEquals(2, errors);
        controller.resume();
        start();
        assertEquals(2, launches);
    }

}
