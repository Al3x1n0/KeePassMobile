import 'dart:async';
import 'dart:ui' as ui;

import 'package:document_access/document_access.dart';
import 'package:flutter/services.dart';
import 'package:keepass_mobile/shared/storage/file_storage.dart';
import 'package:keepass_mobile/shared/ui/icon_crop_editor.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:keepass_mobile/l10n/app_localizations.dart';
import 'package:keepass_mobile/shared/database/item_edits.dart';
import 'package:keepass_mobile/shared/ui/icon_picker_sheet.dart';
import 'package:kpasslib/kpasslib.dart';

import '../../helpers/test_database.dart';

void main() {
  testWidgets('sceglie una icona personalizzata dalla bottom sheet', (
    tester,
  ) async {
    // given
    final db = newTestDatabase();
    final id = KdbxUuid.random();
    db.meta.customIcons[id] = KdbxCustomIcon(data: []);
    IconChoice? chosen;
    await tester.pumpWidget(
      _pickerApp((choice) => chosen = choice, database: db),
    );

    // when
    await tester.tap(find.text('open'));
    await tester.pumpAndSettle();
    final sheet = tester.widget<BottomSheet>(find.byType(BottomSheet));
    expect(sheet.showDragHandle, isTrue);
    expect(find.text('Import image'), findsOneWidget);
    await tester.tap(find.byTooltip('Custom icon'));
    await tester.pumpAndSettle();

    // then
    expect(chosen?.customId, id);
    expect(find.byType(BottomSheet), findsNothing);
  });

  testWidgets('scorre le icone standard e chiude anche senza sceglierne una', (
    tester,
  ) async {
    // given
    tester.view.physicalSize = const Size(320, 480);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    IconChoice? chosen;
    await tester.pumpWidget(_pickerApp((choice) => chosen = choice));

    // when
    await tester.tap(find.text('open'));
    await tester.pumpAndSettle();
    final selected = tester.widget<IconButton>(
      find.byWidgetPredicate(
        (widget) =>
            widget is IconButton &&
            widget.tooltip == 'Icon ${KdbxIcon.key.index}',
      ),
    );
    expect(selected.isSelected, isTrue);
    final lastIcon = find.byTooltip('Icon ${KdbxIcon.values.last.index}');
    await tester.scrollUntilVisible(
      lastIcon,
      120,
      scrollable: find
          .descendant(
            of: find.byType(BottomSheet),
            matching: find.byType(Scrollable),
          )
          .first,
    );
    await tester.tap(lastIcon);
    await tester.pumpAndSettle();

    // then
    expect(chosen?.icon, KdbxIcon.values.last);

    await tester.tap(find.text('open'));
    await tester.pumpAndSettle();
    await tester.binding.handlePopRoute();
    await tester.pumpAndSettle();
    expect(chosen, isNull);
    expect(find.byType(BottomSheet), findsNothing);
  });
  final messenger =
      TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger;
  tearDown(
    () => messenger.setMockMethodCallHandler(DocumentAccess.channel, null),
  );

  for (final language in ['it', 'en']) {
    for (final category in [
      'size',
      'nativeSize',
      'format',
      'svg',
      'pdf',
      'empty',
      'read',
      'permission',
      'unavailable',
    ]) {
      testWidgets('$language: errore $category visibile dentro la sheet', (
        tester,
      ) async {
        final l10n = lookupAppLocalizations(Locale(language));
        messenger.setMockMethodCallHandler(DocumentAccess.channel, (
          call,
        ) async {
          if (call.method != 'pick') return null;
          expect(call.arguments, {'imagesOnly': true});
          if (category == 'nativeSize') {
            throw PlatformException(code: 'too_large');
          }
          if (category == 'read') throw PlatformException(code: 'io');
          if (category == 'permission') {
            throw PlatformException(code: 'permission');
          }
          if (category == 'unavailable') {
            throw PlatformException(code: 'unavailable');
          }
          return {
            'uri': 'content://synthetic/icon',
            'name': 'icon.png',
            'bytes': category == 'size'
                ? Uint8List(iconSourceMaxBytes + 1)
                : Uint8List.fromList(
                    category == 'svg'
                        ? '<svg/>'.codeUnits
                        : category == 'pdf'
                        ? '%PDF-1.7'.codeUnits
                        : category == 'empty'
                        ? []
                        : [1, 2, 3],
                  ),
            'persistent': false,
          };
        });
        await tester.pumpWidget(_pickerApp((_) {}, language: language));
        await tester.tap(find.text('open'));
        await tester.pumpAndSettle();
        await tester.tap(find.text(l10n.iconImport));
        final message = category == 'size' || category == 'nativeSize'
            ? l10n.iconImportTooLarge
            : ['format', 'svg', 'pdf', 'empty'].contains(category)
            ? l10n.iconImportUnsupported
            : l10n.iconImportReadError;
        await _waitFor(tester, () => find.text(message).evaluate().isNotEmpty);
        final error = find.descendant(
          of: find.byType(BottomSheet),
          matching: find.text(message),
        );
        expect(error, findsOneWidget);
        expect(error.hitTestable(), findsOneWidget);
        expect(find.byType(SnackBar), findsNothing);
        expect(tester.takeException(), isNull);
      });
    }
  }

  testWidgets(
    'annulla il ritaglio e torna alle icone senza modificare il database',
    (tester) async {
      final bytes = await tester.runAsync(_rectanglePng);
      messenger.setMockMethodCallHandler(
        DocumentAccess.channel,
        (call) async => call.method == 'pick'
            ? {
                'uri': 'content://synthetic/icon',
                'name': 'icon.png',
                'bytes': bytes,
                'persistent': false,
              }
            : null,
      );
      final db = newTestDatabase();
      IconChoice? chosen;
      await tester.pumpWidget(
        _pickerApp((value) => chosen = value, database: db),
      );
      await tester.tap(find.text('open'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Import image'));
      await _waitFor(
        tester,
        () => find.byType(IconCropEditor).evaluate().isNotEmpty,
      );
      expect(find.byType(IconCropEditor), findsOneWidget);
      await tester.tap(find.text('Cancel'));
      await tester.pumpAndSettle();
      expect(find.byType(IconCropEditor), findsNothing);
      expect(find.text('Import image').hitTestable(), findsOneWidget);
      expect(chosen, isNull);
      expect(db.meta.customIcons, isEmpty);
      expect(tester.takeException(), isNull);
    },
  );

  testWidgets(
    'conferma il ritaglio dopo pan e zoom e restituisce solo il PNG',
    (tester) async {
      final png = (await tester.runAsync(_rectanglePng))!;
      final bytes = Uint8List(2 * 1024 * 1024)..setAll(0, png);
      messenger.setMockMethodCallHandler(
        DocumentAccess.channel,
        (call) async => call.method == 'pick'
            ? {
                'uri': 'content://synthetic/icon',
                'name': 'icon.png',
                'bytes': bytes,
                'persistent': false,
              }
            : null,
      );
      IconChoice? chosen;
      await tester.pumpWidget(_pickerApp((value) => chosen = value));
      await tester.tap(find.text('open'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Import image'));
      await _waitFor(
        tester,
        () => find.byType(IconCropEditor).evaluate().isNotEmpty,
      );
      await tester.tap(find.byTooltip('Zoom in'));
      await tester.pump();
      final preview = find.byKey(const ValueKey('icon-crop-preview'));
      final midpoint = tester.getCenter(preview);
      final first = await tester.startGesture(
        midpoint - const Offset(20, 0),
        pointer: 1,
      );
      final second = await tester.startGesture(
        midpoint + const Offset(20, 0),
        pointer: 2,
      );
      await tester.pump();
      await first.moveTo(midpoint - const Offset(40, 0));
      await second.moveTo(midpoint + const Offset(40, 0));
      await tester.pump();
      await first.moveTo(midpoint - const Offset(60, 0));
      await second.moveTo(midpoint + const Offset(60, 0));
      await tester.pump();
      await first.up();
      await second.up();
      await tester.pump();
      final beforePan =
          (tester.widget<CustomPaint>(preview).painter as dynamic).crop as Rect;
      expect(beforePan.width, lessThan(80));
      final pan = await tester.startGesture(midpoint, pointer: 3);
      for (final dx in [30.0, 60.0, 120.0]) {
        await pan.moveTo(midpoint - Offset(dx, 0));
        await tester.pump();
      }
      await pan.up();
      await tester.pump();
      final afterPan =
          (tester.widget<CustomPaint>(preview).painter as dynamic).crop as Rect;
      expect(afterPan.center.dx, greaterThan(beforePan.center.dx));
      expect(afterPan.width, closeTo(afterPan.height, 0.000001));
      await tester.pump();
      await tester.tap(find.text('Use crop'));
      await _waitFor(tester, () => chosen != null);
      expect(chosen?.customId, isNotNull);
      expect(chosen?.data, isNotEmpty);
      final result = await tester.runAsync(
        () => decodeIconSource(Uint8List.fromList(chosen!.data!)),
      );
      expect(result!.width, 96);
      expect(result.height, 96);
      final pixels = (await tester.runAsync(() => result.toByteData()))!;
      expect(pixels.getUint8((48 * 96 + 46) * 4 + 2), greaterThan(200));
      result.dispose();
      expect(find.byType(BottomSheet), findsNothing);
      expect(tester.takeException(), isNull);
    },
  );

  testWidgets(
    'chiusura durante il pick scarta il risultato e rilascia il permesso',
    (tester) async {
      final pending = Completer<Object?>();
      var released = false;
      messenger.setMockMethodCallHandler(DocumentAccess.channel, (call) async {
        if (call.method == 'pick') return pending.future;
        if (call.method == 'release') released = true;
        return null;
      });
      IconChoice? chosen;
      await tester.pumpWidget(_pickerApp((value) => chosen = value));
      await tester.tap(find.text('open'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Import image'));
      await tester.pump();
      await tester.binding.handlePopRoute();
      await tester.pumpAndSettle();
      pending.complete({
        'uri': 'content://synthetic/icon',
        'name': 'icon.png',
        'bytes': Uint8List(0),
        'persistent': true,
      });
      await tester.pumpAndSettle();
      expect(released, isTrue);
      expect(chosen, isNull);
      expect(find.byType(IconCropEditor), findsNothing);
      expect(tester.takeException(), isNull);
    },
  );
  for (final language in ['it', 'en']) {
    testWidgets(
      '$language: editor a 320 dp con testo 2× e chiusura della sessione',
      (tester) async {
        tester.view.physicalSize = const Size(320, 640);
        tester.view.devicePixelRatio = 1;
        addTearDown(tester.view.resetPhysicalSize);
        addTearDown(tester.view.resetDevicePixelRatio);
        final bytes = await tester.runAsync(_rectanglePng);
        messenger.setMockMethodCallHandler(
          DocumentAccess.channel,
          (call) async => call.method == 'pick'
              ? {
                  'uri': 'content://synthetic/icon',
                  'name': 'icon.png',
                  'bytes': bytes,
                  'persistent': false,
                }
              : null,
        );
        await tester.pumpWidget(
          _pickerApp((_) {}, language: language, textScale: 2),
        );
        await tester.tap(find.text('open'));
        await tester.pumpAndSettle();
        final l10n = lookupAppLocalizations(Locale(language));
        await tester.tap(find.text(l10n.iconImport));
        await _waitFor(
          tester,
          () => find.byType(IconCropEditor).evaluate().isNotEmpty,
        );
        final size = tester.getSize(
          find.byKey(const ValueKey('icon-crop-preview')),
        );
        expect(size.width, size.height);
        expect(find.text(l10n.iconCropConfirm).hitTestable(), findsOneWidget);
        expect(tester.takeException(), isNull);
        // Rimozione dell'intero albero, come alla chiusura/blocco della sessione.
        await tester.pumpWidget(const SizedBox());
        await tester.pumpAndSettle();
        expect(tester.takeException(), isNull);
      },
    );
  }
}

Widget _pickerApp(
  void Function(IconChoice?) onChoice, {
  KdbxDatabase? database,
  String language = 'en',
  double textScale = 1,
}) => ProviderScope(
  overrides: [
    filePickerServiceProvider.overrideWithValue(const FilePickerService()),
    fileStorageProvider.overrideWithValue(const FileStorage()),
  ],
  child: MaterialApp(
    builder: (context, child) => MediaQuery(
      data: MediaQuery.of(context)
          .copyWith(textScaler: TextScaler.linear(textScale)),
      child: child!,
    ),
    locale: Locale(language),
    localizationsDelegates: [
      ...GlobalMaterialLocalizations.delegates,
      ...AppLocalizations.localizationsDelegates,
    ],
    supportedLocales: AppLocalizations.supportedLocales,
    home: Builder(
      builder: (context) => Scaffold(
        body: TextButton(
          onPressed: () async => onChoice(
            await showIconPickerSheet(
              context: context,
              selected: KdbxIcon.key,
              database: database,
            ),
          ),
          child: const Text('open'),
        ),
      ),
    ),
  ),
);

Future<Uint8List> _rectanglePng() async {
  final recorder = ui.PictureRecorder();
  final canvas = Canvas(recorder);
  canvas.drawRect(
    const Rect.fromLTWH(0, 0, 200, 100),
    Paint()..color = const Color(0xFFFF0000),
  );
  canvas.drawRect(
    const Rect.fromLTWH(100, 0, 100, 100),
    Paint()..color = const Color(0xFF0000FF),
  );
  final picture = recorder.endRecording();
  final image = await picture.toImage(200, 100);
  try {
    final bytes = await image.toByteData(format: ui.ImageByteFormat.png);
    return bytes!.buffer.asUint8List();
  } finally {
    image.dispose();
    picture.dispose();
  }
}

Future<void> _waitFor(WidgetTester tester, bool Function() ready) async {
  final elapsed = Stopwatch()..start();
  await tester.pump();
  while (!ready() && elapsed.elapsed < const Duration(seconds: 15)) {
    await tester.runAsync(
      () => Future<void>.delayed(const Duration(milliseconds: 10)),
    );
    await tester.pump();
  }
  expect(ready(), isTrue, reason: 'Operazione asincrona non completata');
  await tester.pumpAndSettle();
}
