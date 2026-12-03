import 'dart:convert';
import 'dart:io';

import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:keepass_mobile/app/app.dart';
import 'package:keepass_mobile/app/database_navigation_bar.dart';
import 'package:keepass_mobile/app/database_navigation_shell.dart';
import 'package:keepass_mobile/features/file_select/recent_files.dart';
import 'package:keepass_mobile/l10n/app_localizations.dart';
import 'package:keepass_mobile/shared/security/biometric_key_store.dart';
import 'package:keepass_mobile/shared/security/device_security.dart';
import 'package:keepass_mobile/shared/storage/file_storage.dart';
import 'package:keepass_mobile/shared/storage/preferences.dart';
import 'package:kpasslib/kpasslib.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../helpers/fake_secure_storage.dart';
import '../helpers/fake_app_security.dart';
import '../helpers/home_menu.dart';
import '../helpers/test_database.dart';

void main() {
  final l10n = lookupAppLocalizations(const Locale('en'));
  const texts = BiometricPromptTexts(title: 't', subtitle: 's', cancel: 'c');
  late File databaseFile;
  late FileRef databaseRef;
  late KdbxTransformedKey key;

  setUpAll(() async {
    final db = newTestDatabase();
    addTestEntry(db, db.root, {'Title': 'Conto'});
    (databaseFile, _) = await saveToTempFile(db);
    databaseRef = fileRefOf(databaseFile);
    final opened = await reopenFile(databaseFile);
    key = opened.header.transformedKey!;
  });

  /// App con il database tra i recenti e lo sblocco biometrico attivo.
  Future<FakeSecureStorage> pumpApp(
    WidgetTester tester, {
    bool canceled = false,
  }) async {
    final secure = FakeSecureStorage.install();
    SharedPreferences.setMockInitialValues({
      RecentFilesRepository.storageKey: [
        jsonEncode(RecentFile(database: databaseRef).toJson()),
      ],
    });
    final prefs = (await tester.runAsync(SharedPreferences.getInstance))!;
    await tester.runAsync(
      () => BiometricKeyStore(prefs).store(databaseRef, key, texts: texts),
    );
    if (canceled) secure.failure = FakeSecureStorage.canceled();
    await tester.pumpWidget(
      ProviderScope(
        overrides: [sharedPreferencesProvider.overrideWithValue(prefs)],
        child: const KeePassMobileApp(),
      ),
    );
    await tester.pump();
    return secure;
  }

  testWidgets('la richiesta biometrica parte da sola e apre il database', (
    tester,
  ) async {
    await pumpApp(tester);

    await pumpUntilFound(tester, find.text('Conto'));
  });

  testWidgets('avvio in background attende resumed per la biometria', (
    tester,
  ) async {
    tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.paused);
    final secure = await pumpApp(tester);
    final requests = secure.options.length;
    expect(find.text('Conto'), findsNothing);
    await tester.pump(const Duration(seconds: 1));
    expect(secure.options.length, requests);
    tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.resumed);
    await pumpUntilFound(tester, find.text('Conto'));
    expect(secure.options.length, greaterThan(requests));
  });

  testWidgets(
    'device locked non avvia auto-biometria finché resumed e sbloccato',
    (tester) async {
      final security = FakeAppSecurity()..deviceLocked = true;
      final secure = FakeSecureStorage.install();
      SharedPreferences.setMockInitialValues({
        RecentFilesRepository.storageKey: [
          jsonEncode(RecentFile(database: databaseRef).toJson()),
        ],
      });
      final prefs = (await tester.runAsync(SharedPreferences.getInstance))!;
      await tester.runAsync(
        () => BiometricKeyStore(prefs).store(databaseRef, key, texts: texts),
      );
      await tester.pumpWidget(
        ProviderScope(
          overrides: [
            sharedPreferencesProvider.overrideWithValue(prefs),
            appSecurityProvider.overrideWithValue(security),
          ],
          child: const KeePassMobileApp(),
        ),
      );
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 100));
      final requests = secure.options.length;
      expect(find.text(l10n.unlockButton), findsOneWidget);
      expect(secure.options.length, requests);

      security.deviceLocked = false;
      tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.resumed);
      await pumpUntilFound(tester, find.text('Conto'));
      expect(secure.options.length, greaterThan(requests));
    },
  );

  testWidgets('annullata: si resta sullo sblocco, con il pulsante biometrico', (
    tester,
  ) async {
    final secure = await pumpApp(tester, canceled: true);

    await tester.pump();
    // Attende la fine del tentativo (lettura del file fuori dal tempo simulato).
    final spinner = find.byType(CircularProgressIndicator);
    for (var i = 0; i < 250; i++) {
      await tester.runAsync(
        () => Future<void>.delayed(const Duration(milliseconds: 20)),
      );
      await tester.pump();
      if (i > 5 && spinner.evaluate().isEmpty) break;
    }
    expect(spinner, findsNothing);

    expect(find.text(l10n.unlockBiometric), findsOneWidget);
    expect(find.text(l10n.errorBiometricFailed), findsNothing);

    // when: riprova dal pulsante, questa volta riesce
    secure.failure = null;
    await tester.tap(find.text(l10n.unlockBiometric));
    await pumpUntilFound(tester, find.text('Conto'));
  });

  testWidgets(
    '"Blocca database": sblocco dello stesso database con la richiesta biometrica',
    (tester) async {
      final secure = await pumpApp(tester);
      await pumpUntilFound(tester, find.text('Conto'));
      await tester.pumpAndSettle();
      int biometricRequests() => secure.options
          .where(
            (options) =>
                options['requireBiometricsPerOperation'] == 'true' ||
                options['accessControlFlags']?.contains('biometryCurrentSet') ==
                    true,
          )
          .length;
      final requests = biometricRequests();
      final databaseNavigator = find.descendant(
        of: find.byType(DatabaseNavigationShell),
        matching: find.byType(Navigator),
      );
      final previousNavigator = tester.state<NavigatorState>(databaseNavigator);

      await selectHomeAction(tester, l10n, l10n.groupLock);
      await tester.pump();

      // Blocco completo, poi di nuovo l'impronta per lo stesso file.
      await pumpUntilFound(tester, find.text('Conto'));
      await tester.pumpAndSettle();
      expect(biometricRequests(), requests + 1);
      expect(previousNavigator.mounted, isFalse);
      expect(
        tester.state<NavigatorState>(databaseNavigator),
        isNot(same(previousNavigator)),
      );

      final bar = find.byType(DatabaseNavigationBar);
      final barElement = tester.element(bar);
      await tester.tap(
        find.descendant(of: bar, matching: find.text(l10n.settingsTitle)),
      );
      await tester.pumpAndSettle();
      expect(tester.element(bar), same(barElement));
      expect(
        tester.widget<DatabaseNavigationBar>(bar).settingsSelected,
        isTrue,
      );
    },
  );
}
