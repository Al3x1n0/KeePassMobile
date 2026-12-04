import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:keepass_mobile/app/theme.dart';
import 'package:keepass_mobile/features/group/group_view.dart';
import 'package:keepass_mobile/l10n/app_localizations.dart';
import 'package:keepass_mobile/shared/database/database_session.dart';
import 'package:keepass_mobile/shared/database/kdbx_items.dart';
import 'package:keepass_mobile/shared/storage/file_storage.dart';
import 'package:material_ui/material_ui.dart';

import '../../helpers/test_database.dart';

class _NavRecord {
  String? location;
  Object? extra;
}

Future<_NavRecord> _pumpHome(
  WidgetTester tester, {
  required List<String> templateTitles,
  String? groupId,
  Locale locale = const Locale('it'),
}) async {
  tester.view.physicalSize = const Size(360, 640);
  tester.view.devicePixelRatio = 1;
  tester.view.padding = const FakeViewPadding(bottom: 24);
  tester.view.viewPadding = const FakeViewPadding(bottom: 24);
  addTearDown(tester.view.resetPhysicalSize);
  addTearDown(tester.view.resetDevicePixelRatio);
  addTearDown(tester.view.resetPadding);
  addTearDown(tester.view.resetViewPadding);

  final db = newTestDatabase();
  if (templateTitles.isNotEmpty) {
    final templatesGroup = db.createGroup(parent: db.root, name: 'Templates');
    db.meta.entryTemplatesGroup = templatesGroup.uuid;
    for (final title in templateTitles) {
      addTestEntry(db, templatesGroup, {EntryFields.title: title});
    }
  }
  final sub = db.createGroup(parent: db.root, name: 'Sottogruppo');
  final targetGroupId = groupId == 'sub' ? itemIdOf(sub) : null;

  final container = await newTestContainer();
  addTearDown(container.dispose);
  container
      .read(databaseSessionProvider.notifier)
      .open(
        DatabaseSession(
          file: const FileRef(uri: 'file:///prova.kdbx', name: 'prova.kdbx'),
          database: db,
        ),
      );

  final record = _NavRecord();
  final router = GoRouter(
    initialLocation: '/',
    routes: [
      GoRoute(
        path: '/',
        builder: (_, _) => GroupView(groupId: targetGroupId),
      ),
      GoRoute(
        path: '/db/group/:id/new',
        builder: (_, state) {
          record.location = state.uri.toString();
          record.extra = state.extra;
          return const Scaffold(body: Text('NewEntryPage'));
        },
      ),
    ],
  );
  addTearDown(router.dispose);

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
        theme: buildLightTheme(),
        darkTheme: buildDarkTheme(),
      ),
    ),
  );
  await tester.pumpAndSettle();
  return record;
}

void main() {
  final l10n = lookupAppLocalizations(const Locale('it'));

  testWidgets('0 modelli: mostra solo Nuova voce nello Speed Dial', (
    tester,
  ) async {
    final nav = await _pumpHome(tester, templateTitles: const []);

    await tester.tap(find.byTooltip(l10n.groupAddEntry));
    await tester.pumpAndSettle();

    expect(find.byType(BottomSheet), findsNothing);
    expect(find.text(l10n.entryTemplateEmpty), findsOneWidget);
    expect(find.text(l10n.entryMoreTemplates), findsNothing);

    await tester.tap(find.text(l10n.entryTemplateEmpty));
    await tester.pumpAndSettle();
    expect(find.text('NewEntryPage'), findsOneWidget);
    expect(nav.extra, isNull);
  });

  testWidgets('<= 3 modelli: mostra Nuova voce in basso + tutti i modelli, larghezza uniforme', (
    tester,
  ) async {
    final nav = await _pumpHome(
      tester,
      templateTitles: const ['Zeta', 'Alfa', 'Beta'],
    );

    await tester.tap(find.byTooltip(l10n.groupAddEntry));
    await tester.pumpAndSettle();

    expect(find.byType(BottomSheet), findsNothing);
    expect(find.text(l10n.entryMoreTemplates), findsNothing);

    final newEntry = find.text(l10n.entryTemplateEmpty);
    final alfa = find.text('Alfa');
    final beta = find.text('Beta');
    final zeta = find.text('Zeta');
    expect(newEntry, findsOneWidget);
    expect(alfa, findsOneWidget);
    expect(beta, findsOneWidget);
    expect(zeta, findsOneWidget);

    // "Nuova voce" è l'elemento più in basso (più vicino al FAB principale).
    expect(
      tester.getCenter(newEntry).dy,
      greaterThan(tester.getCenter(zeta).dy),
    );
    expect(tester.getCenter(zeta).dy, greaterThan(tester.getCenter(beta).dy));
    expect(tester.getCenter(beta).dy, greaterThan(tester.getCenter(alfa).dy));

    // Tutti gli elementi espansi hanno esattamente la stessa larghezza.
    final fabs = tester
        .widgetList<FloatingActionButton>(
          find.byType(FloatingActionButton).hitTestable(),
        )
        .where((fab) => fab.isExtended)
        .toList();
    expect(fabs, hasLength(4));
    final widths = [
      for (final fab in fabs)
        tester.getRect(find.byWidget(fab)).width,
    ];
    expect(widths.toSet(), hasLength(1));

    await tester.tap(beta);
    await tester.pumpAndSettle();
    expect(find.text('NewEntryPage'), findsOneWidget);
    expect(nav.extra, isA<String>());
  });

  testWidgets('> 3 modelli: Altri modelli in cima, 3 modelli, Nuova voce in basso', (
    tester,
  ) async {
    await _pumpHome(
      tester,
      templateTitles: const ['Echo', 'Alfa', 'Delta', 'Charlie', 'Bravo'],
    );

    await tester.tap(find.byTooltip(l10n.groupAddEntry));
    await tester.pumpAndSettle();

    expect(find.byType(BottomSheet), findsNothing);
    final more = find.text(l10n.entryMoreTemplates);
    final alfa = find.text('Alfa');
    final bravo = find.text('Bravo');
    final charlie = find.text('Charlie');
    final newEntry = find.text(l10n.entryTemplateEmpty);

    expect(more, findsOneWidget);
    expect(alfa, findsOneWidget);
    expect(bravo, findsOneWidget);
    expect(charlie, findsOneWidget);
    expect(newEntry, findsOneWidget);
    expect(find.text('Delta'), findsNothing);
    expect(find.text('Echo'), findsNothing);

    // Ordine dall'alto al basso: Altri modelli -> 3 modelli -> Nuova voce.
    expect(tester.getCenter(more).dy, lessThan(tester.getCenter(alfa).dy));
    expect(tester.getCenter(alfa).dy, lessThan(tester.getCenter(bravo).dy));
    expect(tester.getCenter(bravo).dy, lessThan(tester.getCenter(charlie).dy));
    expect(
      tester.getCenter(charlie).dy,
      lessThan(tester.getCenter(newEntry).dy),
    );

    // Larghezza uniforme per tutte le 5 pillole.
    final fabs = tester
        .widgetList<FloatingActionButton>(
          find.byType(FloatingActionButton).hitTestable(),
        )
        .where((fab) => fab.isExtended)
        .toList();
    expect(fabs, hasLength(5));
    final widths = [
      for (final fab in fabs)
        tester.getRect(find.byWidget(fab)).width,
    ];
    expect(widths.toSet(), hasLength(1));

    // Tap su "Altri modelli..." chiude lo Speed Dial e apre la BottomSheet completa.
    await tester.tap(more);
    await tester.pumpAndSettle();
    expect(find.byType(BottomSheet), findsOneWidget);
    expect(find.text('Delta'), findsOneWidget);
    expect(find.text('Echo'), findsOneWidget);
    expect(find.text(l10n.groupCreate), findsOneWidget);
  });

  testWidgets('chiusura con tap fuori e con tasto back', (tester) async {
    await _pumpHome(tester, templateTitles: const ['Alfa']);

    // Tap fuori (scrim) chiude lo Speed Dial.
    await tester.tap(find.byTooltip(l10n.groupAddEntry));
    await tester.pumpAndSettle();
    expect(find.text('Alfa').hitTestable(), findsOneWidget);

    await tester.tapAt(const Offset(20, 120));
    await tester.pumpAndSettle();
    expect(find.text('Alfa').hitTestable(), findsNothing);

    // Tasto back chiude lo Speed Dial.
    await tester.tap(find.byTooltip(l10n.groupAddEntry));
    await tester.pumpAndSettle();
    expect(find.text('Alfa').hitTestable(), findsOneWidget);

    await tester.binding.handlePopRoute();
    await tester.pumpAndSettle();
    expect(find.text('Alfa').hitTestable(), findsNothing);
  });

  testWidgets('sottogruppo mantiene apertura diretta della BottomSheet', (
    tester,
  ) async {
    await _pumpHome(
      tester,
      templateTitles: const ['Alfa'],
      groupId: 'sub',
    );

    await tester.tap(find.byTooltip(l10n.groupAddEntry));
    await tester.pumpAndSettle();
    expect(find.byType(BottomSheet), findsOneWidget);
  });
}
