import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:keepass_mobile/app/theme.dart';
import 'package:keepass_mobile/features/autofill/autofill_channel.dart';
import 'package:keepass_mobile/features/autofill/autofill_save_view.dart';
import 'package:keepass_mobile/features/database_settings/database_settings_view.dart';
import 'package:keepass_mobile/features/entry_edit/entry_edit_view.dart';
import 'package:keepass_mobile/features/entry_edit/entry_edit_view_model.dart';
import 'package:keepass_mobile/features/password_generator/generator_view.dart';
import 'package:keepass_mobile/l10n/app_localizations.dart';
import 'package:keepass_mobile/shared/database/database_session.dart';
import 'package:keepass_mobile/shared/database/kdbx_items.dart';
import 'package:keepass_mobile/shared/storage/file_storage.dart';
import 'package:material_ui/material_ui.dart';

import '../helpers/test_database.dart';

void main() {
  for (final page in ['create', 'edit', 'database', 'generator', 'autofill']) {
    for (final mode in ['zero', 'bottom', 'keyboard', 'left', 'right']) {
      testWidgets('$page: contenuto accessibile con inset $mode', (
        tester,
      ) async {
        // given
        tester.view.physicalSize = const Size(400, 600);
        tester.view.devicePixelRatio = 1;
        addTearDown(tester.view.reset);
        final insets = EdgeInsets.only(
          bottom: mode == 'bottom' || mode == 'keyboard' ? 48 : 0,
          left: mode == 'left' ? 48 : 0,
          right: mode == 'right' ? 48 : 0,
        );
        final keyboard = mode == 'keyboard' ? 240.0 : 0.0;
        final db = newTestDatabase();
        final entry = addTestEntry(db, db.root, {EntryFields.title: 'Prova'});
        final container = await newTestContainer(
          overrides: [
            autofillRequestProvider.overrideWithValue(
              const AutofillRequest(
                packageName: 'org.example.test',
                save: true,
              ),
            ),
          ],
        );
        container
            .read(databaseSessionProvider.notifier)
            .open(
              DatabaseSession(
                file: const FileRef(
                  uri: 'file:///prova.kdbx',
                  name: 'prova.kdbx',
                ),
                database: db,
              ),
            );
        final Widget child = switch (page) {
          'create' => EntryEditView(
            target: EntryEditTarget.create(itemIdOf(db.root)),
          ),
          'edit' => EntryEditView(
            target: EntryEditTarget.edit(itemIdOf(entry)),
          ),
          'database' => const DatabaseSettingsView(),
          'generator' => const GeneratorView(),
          _ => const AutofillSaveView(),
        };
        await tester.pumpWidget(
          UncontrolledProviderScope(
            container: container,
            child: MaterialApp(
              theme: buildLightTheme(),
              locale: const Locale('en'),
              localizationsDelegates: [
                ...GlobalMaterialLocalizations.delegates,
                ...AppLocalizations.localizationsDelegates,
              ],
              supportedLocales: AppLocalizations.supportedLocales,
              home: MediaQuery(
                data: MediaQueryData(
                  size: const Size(400, 600),
                  padding: keyboard > 0 ? insets.copyWith(bottom: 0) : insets,
                  viewPadding: insets,
                  viewInsets: EdgeInsets.only(bottom: keyboard),
                ),
                child: child,
              ),
            ),
          ),
        );
        await tester.pumpAndSettle();

        // when: raggiunge il fondo della lista reale.
        final listFinder = find.byType(ListView);
        final scrollable = find
            .descendant(of: listFinder, matching: find.byType(Scrollable))
            .first;
        final position = tester.state<ScrollableState>(scrollable).position;
        for (var i = 0; i < 10; i++) {
          position.jumpTo(position.maxScrollExtent);
          await tester.pumpAndSettle();
        }

        // then: il viewport resta edge-to-edge; solo il contenuto evita la barra.
        final list = tester.widget<ListView>(listFinder);
        final padding = list.padding!.resolve(TextDirection.ltr);
        expect(padding.bottom, 16 + (keyboard > 0 ? 0 : insets.bottom));
        expect(padding.left, 16 + insets.left);
        expect(padding.right, 16 + insets.right);
        final viewport = tester.getRect(listFinder);
        expect(viewport.bottom, 600 - keyboard);
        expect(viewport.left, 0);
        expect(viewport.right, 400);
        final children =
            (list.childrenDelegate as SliverChildListDelegate).children;
        final last = tester.getRect(find.byWidget(children.last));
        expect(
          last.bottom,
          lessThanOrEqualTo(viewport.bottom - padding.bottom + 0.01),
        );
        expect(last.left, greaterThanOrEqualTo(padding.left - 0.01));
        expect(last.right, lessThanOrEqualTo(400 - padding.right + 0.01));
        expect(tester.takeException(), isNull);
      });
    }
  }
}
