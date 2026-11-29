import 'dart:async';

import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:keepass_mobile/features/database_settings/biometric_unlock_view_model.dart';
import 'package:keepass_mobile/features/database_settings/change_master_key_view_model.dart';
import 'package:keepass_mobile/features/file_select/recent_files.dart';
import 'package:keepass_mobile/features/settings/settings_view_model.dart';
import 'package:keepass_mobile/shared/database/database_session.dart';
import 'package:keepass_mobile/shared/security/biometric_key_store.dart';
import 'package:keepass_mobile/shared/settings/app_settings.dart';

import '../../helpers/fake_secure_storage.dart';

import 'package:keepass_mobile/shared/storage/preferences.dart';

import '../../helpers/test_database.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  const texts = BiometricPromptTexts(title: 't', subtitle: 's', cancel: 'c');
  late FakeSecureStorage secure;

  setUp(() => secure = FakeSecureStorage.install());

  Future<ProviderContainer> open({
    Duration biometricTimeout = const Duration(seconds: 40),
  }) async {
    final (file, reopened) = await saveToTempFile(newTestDatabase());
    final container = await newTestContainer(
      file: file,
      database: reopened,
      overrides: [
        biometricKeyStoreProvider.overrideWith(
          (ref) => BiometricKeyStore(
            ref.watch(sharedPreferencesProvider),
            operationTimeout: biometricTimeout,
          ),
        ),
      ],
    );
    addTearDown(container.dispose);
    container.listen(biometricUnlockViewModelProvider, (_, _) {});
    return container;
  }

  Future<void> enable(ProviderContainer container) =>
      container.read(biometricUnlockViewModelProvider.notifier).enable(texts);

  bool enabledFor(ProviderContainer container) => container
      .read(biometricKeyStoreProvider)
      .isEnabled(container.read(databaseSessionProvider)!.file);

  test(
    'attivazione: salva la chiave derivata, la sessione usa solo quella',
    () async {
      final container = await open();
      expect(
        await container.read(biometricUnlockViewModelProvider.future),
        isFalse,
      );

      await enable(container);

      expect(container.read(biometricUnlockViewModelProvider).value, isTrue);
      final session = container.read(databaseSessionProvider)!;
      expect(session.hasRawKey, isFalse);
      final stored = await container
          .read(biometricKeyStoreProvider)
          .read(session.file, texts: texts);
      expect(
        stored?.key.bytes,
        session.database.header.transformedKey?.key.bytes,
      );
    },
  );

  test('annullata: resta disattivata, senza errore', () async {
    final container = await open();
    secure.failure = FakeSecureStorage.canceled();

    await enable(container);

    final state = container.read(biometricUnlockViewModelProvider);
    expect(state.hasError, isFalse);
    expect(state.value, isFalse);
    expect(enabledFor(container), isFalse);
    expect(container.read(databaseSessionProvider)?.hasRawKey, isTrue);
  });

  test('biometria non disponibile: errore dedicato', () async {
    final container = await open();
    secure.failure = PlatformException(
      code: 'Exception encountered',
      message: 'BIOMETRIC_UNAVAILABLE: Device has no PIN',
    );

    await enable(container);

    expect(
      container.read(biometricUnlockViewModelProvider).error,
      isA<BiometricKeyException>().having(
        (e) => e.reason,
        'reason',
        BiometricKeyError.unavailable,
      ),
    );
  });

  test('disattivazione: chiave rimossa', () async {
    final container = await open();
    await enable(container);

    await container.read(biometricUnlockViewModelProvider.notifier).disable();

    expect(container.read(biometricUnlockViewModelProvider).value, isFalse);
    expect(secure.data, isEmpty);
  });

  test('cambio della chiave principale: biometria disattivata', () async {
    final container = await open();
    container.listen(changeMasterKeyViewModelProvider, (_, _) {});
    await enable(container);

    final viewModel = container.read(changeMasterKeyViewModelProvider.notifier);
    expect(
      await viewModel.change(currentPassword: testMasterKey, password: 'nuova'),
      isTrue,
    );

    expect(viewModel.biometricDisabled, isTrue);
    expect(enabledFor(container), isFalse);
    expect(container.read(databaseSessionProvider)?.hasRawKey, isTrue);
  });

  test('file tolto dai recenti: biometria disattivata', () async {
    final container = await open();
    await enable(container);
    final file = container.read(databaseSessionProvider)!.file;

    await container
        .read(recentFilesProvider.notifier)
        .forget(RecentFile(database: file));

    expect(enabledFor(container), isFalse);
  });

  test('"Ricorda file recenti" disattivato: biometria disattivata', () async {
    final container = await open();
    await enable(container);
    container.listen(settingsViewModelProvider, (_, _) {});

    await container
        .read(settingsViewModelProvider.notifier)
        .update(const AppSettings(rememberRecentFiles: false));

    expect(enabledFor(container), isFalse);
  });
  test('blocco durante attivazione: nessun marcatore ripristinato', () async {
    final container = await open();
    final file = container.read(databaseSessionProvider)!.file;
    final gate = Completer<void>();
    secure.waitForWrite = gate.future;
    final enabling = enable(container);
    await Future<void>.delayed(Duration.zero);
    container.read(databaseSessionProvider.notifier).lock();
    gate.complete();
    await enabling;
    expect(container.read(biometricKeyStoreProvider).isEnabled(file), isFalse);
    expect(container.read(databaseSessionProvider), isNull);
  });

  test('canale silente: attivazione esce dal caricamento', () async {
    final current = await open(
      biometricTimeout: const Duration(milliseconds: 10),
    );
    await current.read(biometricUnlockViewModelProvider.future);
    secure.waitForWrite = Completer<void>().future;
    final enabling = enable(current);
    expect(current.read(biometricUnlockViewModelProvider).isLoading, isTrue);
    await enabling;
    final state = current.read(biometricUnlockViewModelProvider);
    expect(state.isLoading, isFalse);
    expect(state.error, isA<BiometricKeyException>());
    expect(enabledFor(current), isFalse);
    expect(current.read(databaseSessionProvider)!.hasRawKey, isTrue);
  });
}
