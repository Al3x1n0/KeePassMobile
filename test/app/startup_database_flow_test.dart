import 'dart:convert';

import 'package:flutter/services.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:keepass_mobile/app/app.dart';
import 'package:keepass_mobile/app/router.dart';
import 'package:keepass_mobile/app/routes.dart';
import 'package:keepass_mobile/app/device_integrity.dart';
import 'package:keepass_mobile/app/screen_protection.dart';
import 'package:keepass_mobile/features/file_select/demo_database.dart';
import 'package:keepass_mobile/features/unlock/relock.dart';
import 'package:keepass_mobile/features/unlock/unlock_view_model.dart';
import 'package:keepass_mobile/features/file_select/file_select_view.dart';
import 'package:keepass_mobile/features/unlock/unlock_view.dart';
import 'package:keepass_mobile/features/file_select/recent_files.dart';
import 'package:keepass_mobile/shared/storage/file_storage.dart';
import 'package:keepass_mobile/shared/storage/preferences.dart';
import 'package:shared_preferences/shared_preferences.dart';

class _BlockedIntegrity extends IntegrityStatusNotifier {
  @override
  IntegrityStatus build() => IntegrityStatus.compromised;
}

class _WarningProtection extends ScreenProtectionStatusNotifier {
  @override
  ScreenProtectionStatus build() => ScreenProtectionStatus.warning;
}

class _PendingRelock extends RelockNotifier {
  _PendingRelock(this.args);
  final UnlockArgs args;
  @override
  UnlockArgs? build() => args;
}

void main() {
  const latest = RecentFile(
    database: FileRef(uri: 'content://test/latest', name: 'latest.kdbx'),
    keyFile: FileRef(uri: 'content://test/key', name: 'synthetic.keyx'),
  );
  const older = RecentFile(
    database: FileRef(uri: 'content://test/older', name: 'older.kdbx'),
  );

  Future<void> pumpApp(
    WidgetTester tester, {
    List<RecentFile> recents = const [latest, older],
    Map<String, Object> settings = const {},
    bool blocked = false,
    bool warning = false,
    UnlockArgs? relock,
  }) async {
    SharedPreferences.setMockInitialValues({
      RecentFilesRepository.storageKey: [
        for (final file in recents) jsonEncode(file.toJson()),
      ],
      ...settings,
    });
    final prefs = await SharedPreferences.getInstance();
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          sharedPreferencesProvider.overrideWithValue(prefs),
          if (blocked)
            integrityStatusProvider.overrideWith(_BlockedIntegrity.new),
          if (warning)
            screenProtectionStatusProvider.overrideWith(_WarningProtection.new),
          if (relock != null)
            relockProvider.overrideWith(() => _PendingRelock(relock)),
        ],
        child: const KeePassMobileApp(),
      ),
    );
    await tester.pumpAndSettle();
  }

  for (final systemBack in [false, true]) {
    testWidgets(
      'avvio sul più recente con chiave, ritorno stabile: sistema=$systemBack',
      (tester) async {
        await pumpApp(tester);
        final unlock = tester.widget<UnlockView>(find.byType(UnlockView));
        expect(unlock.args.database.ref, latest.database);
        expect(unlock.args.keyFile?.ref, latest.keyFile);
        expect(
          find.byType(FileSelectView, skipOffstage: false),
          findsOneWidget,
        );
        if (systemBack) {
          await tester.binding.handlePopRoute();
        } else {
          await tester.pageBack();
        }
        await tester.pumpAndSettle();
        expect(find.byType(UnlockView), findsNothing);
        expect(find.text('older.kdbx'), findsOneWidget);
        await tester.pumpWidget(const SizedBox.shrink());
      },
    );
  }

  testWidgets('ricreare la root non ripete l’apertura iniziale', (
    tester,
  ) async {
    await pumpApp(tester);
    await tester.pageBack();
    await tester.pumpAndSettle();
    final container = ProviderScope.containerOf(
      tester.element(find.byType(FileSelectView)),
    );
    final router = container.read(routerProvider);
    router.go(AppRoutes.appSettings);
    await tester.pumpAndSettle();
    router.go(AppRoutes.fileSelect);
    await tester.pumpAndSettle();
    expect(find.byType(UnlockView), findsNothing);
    expect(find.text('latest.kdbx'), findsOneWidget);
  });

  testWidgets('gesto predittivo torna alla lista senza riapertura', (
    tester,
  ) async {
    debugDefaultTargetPlatformOverride = TargetPlatform.android;
    addTearDown(() => debugDefaultTargetPlatformOverride = null);
    await pumpApp(tester);
    await tester.binding.defaultBinaryMessenger.handlePlatformMessage(
      'flutter/backgesture',
      const StandardMethodCodec().encodeMethodCall(
        const MethodCall('startBackGesture', {
          'touchOffset': {'x': 0.0, 'y': 100.0},
          'progress': 0.0,
          'swipeEdge': 0,
        }),
      ),
      (_) {},
    );
    await tester.binding.defaultBinaryMessenger.handlePlatformMessage(
      'flutter/backgesture',
      const StandardMethodCodec().encodeMethodCall(
        const MethodCall('commitBackGesture'),
      ),
      (_) {},
    );
    await tester.pumpAndSettle();
    expect(find.byType(UnlockView), findsNothing);
    expect(find.text('older.kdbx'), findsOneWidget);
  });

  testWidgets('nessun recente resta sulla scelta', (tester) async {
    await pumpApp(tester, recents: []);
    expect(find.byType(UnlockView), findsNothing);
    expect(find.byType(FileSelectView), findsOneWidget);
  });

  testWidgets('recenti disabilitati non aprono riferimenti residui', (
    tester,
  ) async {
    await pumpApp(tester, settings: {'settings.remember_recent_files': false});
    expect(find.byType(UnlockView), findsNothing);
  });

  testWidgets('chiave non ricordata esclusa dallo sblocco iniziale', (
    tester,
  ) async {
    await pumpApp(tester, settings: {'settings.remember_key_file': false});
    expect(
      tester.widget<UnlockView>(find.byType(UnlockView)).args.keyFile,
      isNull,
    );
  });
  testWidgets('blocco pendente ha precedenza sul primo recente', (
    tester,
  ) async {
    await pumpApp(
      tester,
      relock: UnlockArgs(database: PickedFile(ref: older.database)),
    );
    expect(
      tester.widget<UnlockView>(find.byType(UnlockView)).args.database.ref,
      older.database,
    );
    await tester.pageBack();
    await tester.pumpAndSettle();
    expect(find.byType(UnlockView), findsNothing);
  });

  testWidgets('demo prima nei recenti apre lo sblocco', (tester) async {
    await pumpApp(
      tester,
      recents: [const RecentFile(database: DemoDatabaseRepository.file)],
    );
    expect(
      tester.widget<UnlockView>(find.byType(UnlockView)).args.database.ref,
      DemoDatabaseRepository.file,
    );
  });

  for (final blocked in [true, false]) {
    testWidgets('gate pre-router impedisce apertura: integrità=$blocked', (
      tester,
    ) async {
      await pumpApp(tester, blocked: blocked, warning: !blocked);
      expect(find.byType(UnlockView), findsNothing);
      expect(find.byType(FileSelectView, skipOffstage: false), findsNothing);
    });
  }
}
