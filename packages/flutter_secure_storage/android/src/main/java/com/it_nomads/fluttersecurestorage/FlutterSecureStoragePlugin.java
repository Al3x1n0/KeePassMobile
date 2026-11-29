package com.it_nomads.fluttersecurestorage;

import android.content.Context;
import android.app.Activity;
import android.app.Application;
import android.os.Bundle;
import android.os.Build;
import android.os.Handler;
import android.os.HandlerThread;
import android.os.Looper;
import android.util.Log;

import androidx.annotation.NonNull;

import java.io.PrintWriter;
import java.io.StringWriter;
import java.util.HashMap;
import java.util.Map;
import java.util.ArrayDeque;
import java.util.concurrent.atomic.AtomicBoolean;

import io.flutter.embedding.engine.plugins.FlutterPlugin;
import io.flutter.embedding.engine.plugins.activity.ActivityAware;
import io.flutter.embedding.engine.plugins.activity.ActivityPluginBinding;
import io.flutter.plugin.common.BinaryMessenger;
import io.flutter.plugin.common.MethodCall;
import io.flutter.plugin.common.MethodChannel;
import io.flutter.plugin.common.MethodChannel.MethodCallHandler;
import io.flutter.plugin.common.MethodChannel.Result;

public class FlutterSecureStoragePlugin implements MethodCallHandler, FlutterPlugin, ActivityAware {

    private static final String TAG = "FlutterSecureStoragePlugin";
    private MethodChannel channel;
    private Context applicationContext;
    private final Map<String, FlutterSecureStorage> storagesBySharedPreferencesName = new HashMap<>();
    private HandlerThread workerThread;
    private Handler workerThreadHandler;
    private BiometricPromptController biometricPrompts;
    private Activity activity;
    private final ArrayDeque<MethodRunner> operations = new ArrayDeque<>();
    private MethodRunner active;
    private final Handler main = new Handler(Looper.getMainLooper());
    private final Application.ActivityLifecycleCallbacks lifecycle = new Application.ActivityLifecycleCallbacks() {
        @Override public void onActivityStopped(Activity stopped) {
            if (stopped == activity && biometricPrompts != null) biometricPrompts.suspend();
        }
        @Override public void onActivityCreated(Activity a, Bundle b) {}
        @Override public void onActivityStarted(Activity a) {}
        @Override public void onActivityResumed(Activity a) {
            if (a == activity && biometricPrompts != null) biometricPrompts.resume();
        }
        @Override public void onActivityPaused(Activity a) {}
        @Override public void onActivitySaveInstanceState(Activity a, Bundle b) {}
        @Override public void onActivityDestroyed(Activity a) {}
    };

    @Override public void onAttachedToActivity(ActivityPluginBinding binding) {
        activity = binding.getActivity();
        activity.getApplication().registerActivityLifecycleCallbacks(lifecycle);
        if (biometricPrompts != null) biometricPrompts.attach(activity);
    }

    @Override public void onDetachedFromActivity() {
        if (activity != null) activity.getApplication().unregisterActivityLifecycleCallbacks(lifecycle);
        activity = null;
        if (biometricPrompts != null) biometricPrompts.detach();
    }

    @Override public void onDetachedFromActivityForConfigChanges() { onDetachedFromActivity(); }
    @Override public void onReattachedToActivityForConfigChanges(ActivityPluginBinding binding) {
        onAttachedToActivity(binding);
    }

    // Main-thread queue: initialize and all asynchronous continuations form one operation.
    private void startNext() {
        if (active != null || operations.isEmpty() || workerThreadHandler == null) return;
        active = operations.removeFirst();
        MethodRunner runner = active;
        workerThreadHandler.post(runner);
    }

    private void completed(MethodRunner runner) {
        if (runner.deadline != null) main.removeCallbacks(runner.deadline);
        operations.remove(runner);
        if (active == runner) active = null;
        startNext();
    }

    public void initInstance(BinaryMessenger messenger, Context context) {
        try {
            applicationContext = context.getApplicationContext();

            workerThread = new HandlerThread("com.it_nomads.fluttersecurestorage.worker");
            workerThread.start();
            workerThreadHandler = new Handler(workerThread.getLooper());
            final Handler worker = workerThreadHandler;
            if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.P) {
                biometricPrompts = new BiometricPromptController(command -> worker.post(command));
            }

            channel = new MethodChannel(messenger, "plugins.it_nomads.com/flutter_secure_storage");
            channel.setMethodCallHandler(this);
        } catch (Exception e) {
            Log.e(TAG, "Registration failed", e);
        }
    }

    @Override
    public void onAttachedToEngine(FlutterPluginBinding binding) {
        initInstance(binding.getBinaryMessenger(), binding.getApplicationContext());
    }

    @Override
    public void onDetachedFromEngine(@NonNull FlutterPluginBinding binding) {
        onDetachedFromActivity();
        if (active != null) active.result.error("unavailable", "Storage detached", null);
        while (!operations.isEmpty()) operations.removeFirst().result.error("unavailable", "Storage detached", null);
        workerThreadHandler = null;
        if (channel != null) {
            workerThread.quitSafely();
            workerThread = null;

            channel.setMethodCallHandler(null);
            channel = null;
        }
        synchronized (storagesBySharedPreferencesName) {
            storagesBySharedPreferencesName.clear();
        }
        applicationContext = null;
    }

    @Override
    public void onMethodCall(@NonNull MethodCall call, @NonNull Result rawResult) {
        MethodRunner runner = new MethodRunner(call, rawResult);
        if (workerThreadHandler == null) {
            runner.result.error("unavailable", "Storage detached", null);
            return;
        }
        runner.deadline = () -> {
            if (active == runner && biometricPrompts != null) biometricPrompts.cancel();
            runner.result.error("timeout", "BIOMETRIC_TIMEOUT", null);
        };
        main.postDelayed(runner.deadline, 35_000);
        operations.addLast(runner);
        startNext();
    }

    @SuppressWarnings("unchecked")
    private static String getKeyFromCall(FlutterSecureStorage storage, MethodCall call) {
        Map<String, Object> arguments = (Map<String, Object>) call.arguments;
        String key = (String) arguments.get("key");
        return storage.addPrefixToKey(key);
    }

    @SuppressWarnings("unchecked")
    private static String getValueFromCall(MethodCall call) {
        Map<String, Object> arguments = (Map<String, Object>) call.arguments;
        return (String) arguments.get("value");
    }

    FlutterSecureStorage getOrCreateStorage(FlutterSecureStorageConfig config) {
        // Use "ns:" prefix for storageNamespace to avoid collisions with legacy
        // sharedPreferencesName keys in the map. The key prefix is included so two
        // configs sharing a namespace/name but using different key prefixes don't
        // reuse (and go stale on) the same FlutterSecureStorage instance.
        final String namespace = config.hasStorageNamespace()
                ? "ns:" + config.getStorageNamespace()
                : config.getSharedPreferencesName();
        final String name = namespace + "|" + config.getSharedPreferencesKeyPrefix();
        synchronized (storagesBySharedPreferencesName) {
            FlutterSecureStorage existing = storagesBySharedPreferencesName.get(name);
            if (existing != null) {
                return existing;
            }
            FlutterSecureStorage created = new FlutterSecureStorage(applicationContext);
            created.setBiometricPrompts(biometricPrompts);
            storagesBySharedPreferencesName.put(name, created);
            return created;
        }
    }

    /**
     * MethodChannel.Result wrapper that responds on the platform thread.
     */
    static class MethodResultWrapper implements Result {

        private final Result methodResult;
        private final Handler handler = new Handler(Looper.getMainLooper());
        private final AtomicBoolean finished = new AtomicBoolean();
        private final Runnable completion;

        MethodResultWrapper(Result methodResult) {
            this(methodResult, () -> {});
        }

        MethodResultWrapper(Result methodResult, Runnable completion) {
            this.methodResult = methodResult;
            this.completion = completion;
        }

        private void reply(Runnable response) {
            if (!finished.compareAndSet(false, true)) return;
            handler.post(() -> {
                try { response.run(); } finally { completion.run(); }
            });
        }

        @Override
        public void success(final Object result) {
            reply(() -> methodResult.success(result));
        }

        @Override
        public void error(@NonNull final String errorCode, final String errorMessage, final Object errorDetails) {
            reply(() -> methodResult.error(errorCode, errorMessage, errorDetails));
        }

        @Override
        public void notImplemented() {
            reply(methodResult::notImplemented);
        }
    }

    /**
     * Wraps the functionality of onMethodCall() in a Runnable for execution in the worker thread.
     */
    class MethodRunner implements Runnable {
        private final MethodCall call;
        private final MethodResultWrapper result;
        private Runnable deadline;

        MethodRunner(MethodCall call, Result result) {
            this.call = call;
            this.result = new MethodResultWrapper(result, () -> completed(this));
        }

        @SuppressWarnings("unchecked")
        @Override
        public void run() {
            if (result.finished.get()) return;
            // Guard MethodChannel payload before initialize(); funnel unexpected exceptions to result.error.
            try {
                if (call == null || call.arguments == null) {
                    handleException(new IllegalArgumentException("Method call arguments are null"));
                    return;
                }
                if (!(call.arguments instanceof Map)) {
                    handleException(new IllegalArgumentException("Method call arguments must be a Map"));
                    return;
                }
                Map<String, Object> args = (Map<String, Object>) call.arguments;
                Object rawOptions = args.get("options");
                Map<String, Object> options;
                if (rawOptions instanceof Map) {
                    options = (Map<String, Object>) rawOptions;
                } else {
                    options = new HashMap<>();
                }
                FlutterSecureStorageConfig config = new FlutterSecureStorageConfig(options);

                if ("checkUpgradeStatus".equals(call.method)) {
                    // Runs before initialize(), which is what would migrate or wipe.
                    result.success(UpgradeInspector.inspect(applicationContext, config));
                    return;
                }

                FlutterSecureStorage secureStorage = getOrCreateStorage(config);
                // KeePassMobile: testi della richiesta biometrica di questa chiamata.
                secureStorage.setPromptConfig(config);
                secureStorage.setOperationActive(() -> !result.finished.get());

                secureStorage.initialize(config, new SecurePreferencesCallback<>() {
                @Override
                public void onSuccess(Void unused) {
                    if (result.finished.get()) return;
                    try {
                        switch (call.method) {
                            case "write": {
                                String key = getKeyFromCall(secureStorage, call);
                                String value = getValueFromCall(call);

                                if (value != null) {
                                    secureStorage.write(key, value, new SecurePreferencesCallback<>() {
                                        @Override
                                        public void onSuccess(Void unused) {
                                            result.success(null);
                                        }

                                        @Override
                                        public void onError(Exception e) {
                                            handleException(e);
                                        }
                                    });
                                } else {
                                    result.error("null", null, null);
                                }
                                break;
                            }
                            case "read": {
                                String key = getKeyFromCall(secureStorage, call);

                                if (secureStorage.containsKey(key)) {
                                    secureStorage.read(key, new SecurePreferencesCallback<>() {
                                        @Override
                                        public void onSuccess(String value) {
                                            result.success(value);
                                        }

                                        @Override
                                        public void onError(Exception e) {
                                            handleException(e);
                                        }
                                    });
                                } else {
                                    result.success(null);
                                }
                                break;
                            }
                            case "readAll": {
                                secureStorage.readAll(new SecurePreferencesCallback<>() {
                                    @Override
                                    public void onSuccess(Map<String, String> value) {
                                        result.success(value);
                                    }

                                    @Override
                                    public void onError(Exception e) {
                                        handleException(e);
                                    }
                                });
                                break;
                            }
                            case "containsKey": {
                                String key = getKeyFromCall(secureStorage, call);

                                boolean containsKey = secureStorage.containsKey(key);
                                result.success(containsKey);
                                break;
                            }
                            case "delete": {
                                String key = getKeyFromCall(secureStorage, call);

                                secureStorage.delete(key);
                                result.success(null);
                                break;
                            }
                            case "deleteAll": {
                                secureStorage.deleteAll();
                                result.success(null);
                                break;
                            }
                            case "isBiometricAvailable": {
                                boolean available = secureStorage.isBiometricAvailable();
                                result.success(available);
                                break;
                            }
                            case "isDeviceSecure": {
                                boolean secure = secureStorage.isDeviceSecure();
                                result.success(secure);
                                break;
                            }
                            default:
                                result.notImplemented();
                                break;
                        }
                    } catch (Throwable e) {
                        if (e instanceof VirtualMachineError) {
                            throw (VirtualMachineError) e;
                        }
                        if (config.shouldDeleteOnFailure()) {
                            try {
                                secureStorage.deleteAll();
                                result.success("Data has been reset");
                            } catch (Throwable ex) {
                                handleException(ex);
                            }
                        } else {
                            handleException(e);
                        }
                    }
                }

                @Override
                public void onError(Exception e) {
                    handleException(e);
                }
            });
            } catch (Throwable e) {
                // Catch Throwable, not just Exception: some OEM builds throw
                // java.lang.Error subclasses (e.g. NoSuchFieldError) from Android
                // Keystore framework code, and an uncaught Error on this
                // HandlerThread would crash the entire app process. Genuine VM
                // errors (OOM, StackOverflow) are rethrown instead of being
                // funneled through handleException/deleteAll, which would
                // allocate memory the JVM may no longer have.
                if (e instanceof VirtualMachineError) {
                    throw (VirtualMachineError) e;
                }
                handleException(e);
            }
        }


        private void handleException(Throwable e) {
            StringWriter stringWriter = new StringWriter();
            e.printStackTrace(new PrintWriter(stringWriter));
            // Send exception message as the message field so Flutter can parse it
            String errorMessage = e.getMessage() != null ? e.getMessage() : "Unknown error";
            result.error("Exception encountered", errorMessage, stringWriter.toString());
        }
    }
}
