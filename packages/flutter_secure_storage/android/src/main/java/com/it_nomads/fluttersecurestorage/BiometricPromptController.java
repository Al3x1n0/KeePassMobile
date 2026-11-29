package com.it_nomads.fluttersecurestorage;

import android.app.Activity;
import android.hardware.biometrics.BiometricManager;
import android.hardware.biometrics.BiometricPrompt;
import android.os.Build;
import android.os.CancellationSignal;
import android.os.Handler;
import android.os.Looper;

import java.util.concurrent.Executor;
import javax.crypto.Cipher;

/** Owns prompt UI on the main thread; crypto continuations return to the storage worker. */
final class BiometricPromptController {
    static final long TIMEOUT_MILLIS = 30_000;
    private final Handler main = new Handler(Looper.getMainLooper());
    private final Executor worker;
    private final PromptLauncher launcher;
    private Activity activity;
    private Request pending;
    private boolean foreground;

    interface PromptLauncher {
        void launch(Activity activity, Cipher cipher, FlutterSecureStorageConfig config,
                    FlutterSecureStorageConfig texts, CancellationSignal cancellation,
                    Executor executor, BiometricPrompt.AuthenticationCallback callback,
                    Runnable negative);
    }

    BiometricPromptController(Executor worker) {
        this(worker, BiometricPromptController::showPrompt);
    }

    BiometricPromptController(Executor worker, PromptLauncher launcher) {
        this.worker = worker;
        this.launcher = launcher;
    }

    void attach(Activity activity) {
        this.activity = activity;
        foreground = true;
    }

    void detach() {
        activity = null;
        cancel();
    }

    void suspend() {
        foreground = false;
        cancel();
    }

    void resume() {
        foreground = true;
    }

    void cancel() {
        if (pending != null) pending.fail("Biometric authentication error [5]: canceled", true);
    }

    void authenticate(Cipher cipher, FlutterSecureStorageConfig config,
                      FlutterSecureStorageConfig texts,
                      SecurePreferencesCallback<BiometricPrompt.AuthenticationResult> callback,
                      java.util.function.BooleanSupplier active) {
        main.post(() -> {
            Request request = new Request(callback, active);
            if (!active.getAsBoolean()) return;
            if (!foreground || activity == null || activity.isFinishing() || activity.isDestroyed()) {
                request.fail("BIOMETRIC_UNAVAILABLE: No active activity", false);
                return;
            }
            if (pending != null) {
                request.fail("Biometric request already in progress", false);
                return;
            }
            pending = request;
            main.postDelayed(request.timeout, TIMEOUT_MILLIS);
            try {
                launcher.launch(activity, cipher, config, texts, request.cancellation,
                        command -> main.post(command), new BiometricPrompt.AuthenticationCallback() {
                            @Override
                            public void onAuthenticationSucceeded(BiometricPrompt.AuthenticationResult result) {
                                request.succeed(result);
                            }

                            @Override
                            public void onAuthenticationError(int code, CharSequence ignored) {
                                request.fail("Biometric authentication error [" + code + "]", false);
                            }
                        }, () -> request.fail("Biometric authentication error [13]: negative button", true));
            } catch (Throwable error) {
                rethrowVmError(error);
                request.fail("Biometric prompt could not be started", true);
            }
        });
    }

    private final class Request {
        final SecurePreferencesCallback<BiometricPrompt.AuthenticationResult> callback;
        final CancellationSignal cancellation = new CancellationSignal();
        final Runnable timeout = () -> fail("BIOMETRIC_TIMEOUT", true);
        boolean finished;
        final java.util.function.BooleanSupplier active;

        Request(SecurePreferencesCallback<BiometricPrompt.AuthenticationResult> callback,
                java.util.function.BooleanSupplier active) {
            this.callback = callback;
            this.active = active;
        }

        boolean finish(boolean cancel) {
            if (finished) return false;
            finished = true;
            main.removeCallbacks(timeout);
            if (pending == this) pending = null;
            if (cancel) {
                try {
                    cancellation.cancel();
                } catch (Throwable error) {
                    rethrowVmError(error);
                }
            }
            return true;
        }

        void succeed(BiometricPrompt.AuthenticationResult result) {
            if (!finish(false)) return;
            worker.execute(() -> {
                if (!active.getAsBoolean()) return;
                try {
                    callback.onSuccess(result);
                } catch (Throwable error) {
                    rethrowVmError(error);
                    callback.onError(new Exception("Biometric storage continuation failed"));
                }
            });
        }

        void fail(String message, boolean cancel) {
            if (finish(cancel)) worker.execute(() -> callback.onError(new Exception(message)));
        }
    }

    static void rethrowVmError(Throwable error) {
        if (error instanceof VirtualMachineError) throw (VirtualMachineError) error;
        if (error instanceof ThreadDeath) throw (ThreadDeath) error;
    }

    private static void showPrompt(Activity activity, Cipher cipher,
                                   FlutterSecureStorageConfig config, FlutterSecureStorageConfig texts,
                                   CancellationSignal cancellation, Executor executor,
                                   BiometricPrompt.AuthenticationCallback callback, Runnable negative) {
        BiometricPrompt.Builder builder = new BiometricPrompt.Builder(activity)
                .setTitle(texts.getBiometricPromptTitle())
                .setSubtitle(texts.getPrefOptionBiometricPromptSubtitle());
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.R) {
            builder.setAllowedAuthenticators(config.isStrongBiometricOnly()
                    ? BiometricManager.Authenticators.BIOMETRIC_STRONG
                    : BiometricManager.Authenticators.BIOMETRIC_STRONG
                        | BiometricManager.Authenticators.DEVICE_CREDENTIAL);
        }
        if (Build.VERSION.SDK_INT < Build.VERSION_CODES.R || config.isStrongBiometricOnly()) {
            builder.setNegativeButton(texts.getBiometricPromptNegativeButton(), executor,
                    (dialog, which) -> negative.run());
        }
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.Q) {
            builder.setConfirmationRequired(config.isBiometricConfirmationRequired());
        }
        builder.build().authenticate(new BiometricPrompt.CryptoObject(cipher), cancellation, executor, callback);
    }
}
