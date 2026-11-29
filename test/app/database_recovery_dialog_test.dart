import 'dart:typed_data';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:keepass_mobile/app/external_change_dialog.dart';
import 'package:keepass_mobile/app/router.dart';
import 'package:keepass_mobile/l10n/app_localizations.dart';
import 'package:keepass_mobile/shared/database/database_session.dart';
import 'package:keepass_mobile/shared/storage/file_storage.dart';

class _ExportStorage extends FileStorage {
  bool cancel = true;
  bool corrupt = false;
  Uint8List? exported;
  int released = 0;

  @override
  Future<FileRef?> create({
    required String suggestedName,
    required Uint8List bytes,
  }) async {
    if (cancel) return null;
    exported = Uint8List.fromList(bytes);
    return FileRef(uri: 'content://synthetic/export', name: suggestedName);
  }

  @override
  Future<StoredFile> read(FileRef ref) async =>
      StoredFile(ref: ref, bytes: corrupt ? Uint8List(0) : exported!);

  @override
  Future<void> release(FileRef ref) async => released++;
}

void main() {
  for (final locale in [const Locale('en'), const Locale('it')]) {
    testWidgets(
      'recupero ${locale.languageCode}: annullamento picker, export fallito e nuovo export',
      (tester) async {
        final storage = _ExportStorage();
        final router = GoRouter(
          routes: [
            GoRoute(
              path: '/',
              builder: (_, _) => const Scaffold(body: Text('Synthetic host')),
            ),
          ],
        );
        addTearDown(router.dispose);
        final container = ProviderContainer.test(
          overrides: [
            routerProvider.overrideWithValue(router),
            fileStorageProvider.overrideWithValue(storage),
            databaseRecoveryHandlerProvider.overrideWith(
              databaseRecoveryDialog,
            ),
          ],
        );
        addTearDown(container.dispose);
        await tester.pumpWidget(
          UncontrolledProviderScope(
            container: container,
            child: MaterialApp.router(
              routerConfig: router,
              locale: locale,
              localizationsDelegates: [
                ...GlobalMaterialLocalizations.delegates,
                ...AppLocalizations.localizationsDelegates,
              ],
              supportedLocales: AppLocalizations.supportedLocales,
            ),
          ),
        );
        await tester.pumpAndSettle();
        final l10n = lookupAppLocalizations(locale);
        final bytes = Uint8List.fromList([1, 2, 3]);
        final recovery = container.read(databaseRecoveryHandlerProvider)(
          const FileRef(
            uri: 'content://synthetic/database',
            name: 'synthetic.kdbx',
          ),
          bytes,
        );
        await tester.pumpAndSettle();
        expect(find.text(l10n.errorSaveRecovery), findsOneWidget);
        // Il picker annullato riporta al dialogo senza perdere i byte.
        await tester.tap(find.widgetWithText(FilledButton, l10n.exportTitle));
        await tester.pumpAndSettle();
        expect(find.text(l10n.errorSaveRecovery), findsOneWidget);
        storage.cancel = false;
        storage.corrupt = true;
        await tester.tap(find.widgetWithText(FilledButton, l10n.exportTitle));
        await tester.pumpAndSettle();
        expect(find.textContaining(l10n.errorSaveFailed), findsOneWidget);
        expect(storage.released, 1);
        storage.corrupt = false;
        await tester.tap(find.widgetWithText(FilledButton, l10n.exportTitle));
        await tester.pumpAndSettle();
        await recovery;
        expect(storage.exported, bytes);
        expect(storage.released, 2);
        expect(find.text(l10n.errorSaveRecovery), findsNothing);
      },
    );
  }
}
