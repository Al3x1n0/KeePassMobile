import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:keepass_mobile/app/database_navigation_bar.dart';
import 'package:keepass_mobile/app/router.dart';
import 'package:keepass_mobile/app/routes.dart';
import 'package:keepass_mobile/app/theme.dart';
import 'package:keepass_mobile/shared/ui/expandable_section.dart';
import 'package:keepass_mobile/features/entry_edit/entry_edit_view.dart';
import 'package:keepass_mobile/features/password_generator/generator_view.dart';
import 'package:keepass_mobile/features/password_generator/generator_view_model.dart';
import 'package:keepass_mobile/features/password_generator/password_generator.dart';
import 'package:keepass_mobile/features/password_generator/pending_generated_password.dart';
import 'package:keepass_mobile/l10n/app_localizations.dart';
import 'package:keepass_mobile/shared/database/database_session.dart';
import 'package:keepass_mobile/shared/database/item_edits.dart';
import 'package:keepass_mobile/shared/database/kdbx_items.dart';
import 'package:keepass_mobile/shared/storage/file_storage.dart';
import 'package:material_ui/material_ui.dart';

import '../helpers/test_database.dart';

Future<ProviderContainer> _pump(
  WidgetTester tester, {
  Locale locale = const Locale('it'),
  TextScaler textScaler = TextScaler.noScaling,
  bool dark = false,
}) async {
  tester.view.physicalSize = const Size(320, 640);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.resetPhysicalSize);
  addTearDown(tester.view.resetDevicePixelRatio);
  final database = newTestDatabase();
  database.createGroup(parent: database.root, name: 'Servizi');
  final trash = database.createGroup(parent: database.root, name: 'Cestino');
  database.meta.recycleBinUuid = trash.uuid;
  database.createGroup(parent: trash, name: 'Gruppo eliminato');
  final container = await newTestContainer();
  container
      .read(databaseSessionProvider.notifier)
      .open(
        DatabaseSession(
          file: const FileRef(uri: 'file:///prova.kdbx', name: 'prova.kdbx'),
          database: database,
        ),
      );
  await tester.pumpWidget(
    UncontrolledProviderScope(
      container: container,
      child: MaterialApp.router(
        locale: locale,
        localizationsDelegates: [
          ...GlobalMaterialLocalizations.delegates,
          ...AppLocalizations.localizationsDelegates,
        ],
        supportedLocales: AppLocalizations.supportedLocales,
        theme: dark ? buildDarkTheme() : buildLightTheme(),
        builder: (context, child) => MediaQuery(
          data: MediaQuery.of(context).copyWith(textScaler: textScaler),
          child: child!,
        ),
        routerConfig: container.read(routerProvider),
      ),
    ),
  );
  await tester.pumpAndSettle();
  return container;
}

Finder _tab(String label) => find.descendant(
  of: find.byType(DatabaseNavigationBar),
  matching: find.text(label),
);

Finder _iconButton(String tooltip) => find
    .ancestor(of: find.byTooltip(tooltip), matching: find.byType(IconButton))
    .first;

void main() {
  final l10n = lookupAppLocalizations(const Locale('it'));

  testWidgets('Genera: barra persistente, copia sicura e ritorno tra le tab', (
    tester,
  ) async {
    final clipboard = FakeClipboard(TestDefaultBinaryMessengerBinding.instance);
    final container = await _pump(tester);
    final bar = tester.element(find.byType(DatabaseNavigationBar));

    await tester.tap(_tab(l10n.navigationGenerate));
    await tester.pumpAndSettle();

    expect(tester.element(find.byType(DatabaseNavigationBar)), same(bar));
    expect(
      tester
          .widget<DatabaseNavigationBar>(find.byType(DatabaseNavigationBar))
          .generatorSelected,
      isTrue,
    );
    expect(find.byType(BackButton), findsNothing);
    expect(find.text(l10n.generatorUse), findsNothing);
    expect(find.byTooltip(l10n.generatorSaveAsEntry), findsOneWidget);
    final copy = find.byTooltip(l10n.entryCopy(l10n.entryPassword));
    final regenerate = find.byTooltip(l10n.generatorRegenerate);
    expect(
      tester.getCenter(copy).dx,
      lessThan(tester.getCenter(regenerate).dx),
    );
    final generated = container.read(tabGeneratorViewModelProvider).value;
    await tester.tap(copy);
    await tester.pump();
    expect(clipboard.text, generated);
    expect(clipboard.clearAfter, const Duration(seconds: 30));
    expect(find.text(l10n.entryCopied(30)), findsOneWidget);

    await tester.tap(_tab(l10n.settingsTitle));
    await tester.pumpAndSettle();
    await tester.tap(_tab(l10n.navigationGenerate));
    await tester.pumpAndSettle();
    expect(tester.element(find.byType(DatabaseNavigationBar)), same(bar));
    expect(container.read(tabGeneratorViewModelProvider).value, generated);
    await tester.tap(_tab(l10n.navigationHome));
    await tester.pumpAndSettle();
    expect(container.read(routerProvider).state.uri.path, AppRoutes.database);
    expect(tester.takeException(), isNull);
  });

  testWidgets(
    'floppy: sceglie anche root, esclude cestino e precompila la voce',
    (tester) async {
      final container = await _pump(tester);
      await tester.tap(_tab(l10n.navigationGenerate));
      await tester.pumpAndSettle();
      final generated = container.read(tabGeneratorViewModelProvider).value;
      final database = container.read(databaseSessionProvider)!.database;

      await tester.tap(find.byTooltip(l10n.generatorSaveAsEntry));
      await tester.pumpAndSettle();
      expect(find.text(l10n.generatorChooseGroup), findsOneWidget);
      expect(find.widgetWithText(ListTile, database.root.name), findsOneWidget);
      expect(find.text('${database.root.name} / Servizi'), findsOneWidget);
      expect(find.textContaining('Cestino'), findsNothing);
      expect(find.textContaining('Gruppo eliminato'), findsNothing);
      await tester.tap(find.widgetWithText(ListTile, database.root.name));
      await tester.pumpAndSettle();

      final editor = tester.widget<EntryEditView>(find.byType(EntryEditView));
      expect(editor.target.groupId, itemIdOf(database.root));
      expect(editor.target.templateId, isNull);
      expect(editor.target.fromGenerator, isTrue);
      final password = find.widgetWithText(TextFormField, l10n.entryPassword);
      expect(
        tester.widget<TextFormField>(password).controller!.text,
        generated,
      );
      expect(find.byType(DatabaseNavigationBar), findsNothing);

      await tester.binding.handlePopRoute();
      await tester.pumpAndSettle();
      expect(find.byType(GeneratorView), findsOneWidget);
      expect(container.read(tabGeneratorViewModelProvider).value, generated);
      expect(
        container.read(pendingGeneratedPasswordProvider)!.protectedValue.text,
        generated,
      );
      expect(tester.takeException(), isNull);
    },
  );

  testWidgets('selettore modale: Usa restituisce il valore senza barra', (
    tester,
  ) async {
    final container = await _pump(tester);
    final result = container
        .read(routerProvider)
        .push<String>(AppRoutes.generator);
    await tester.pumpAndSettle();
    expect(find.byType(DatabaseNavigationBar), findsNothing);
    expect(find.byTooltip(l10n.generatorSaveAsEntry), findsNothing);
    expect(find.byType(BackButton), findsOneWidget);
    final generated = container.read(generatorViewModelProvider).value;
    await tester.tap(find.text(l10n.generatorUse));
    await tester.pumpAndSettle();
    expect(await result, generated);
    expect(tester.takeException(), isNull);
  });

  for (final dedicated in [false, true]) {
    testWidgets('generator modes, controls and profiles: tab=$dedicated', (
      tester,
    ) async {
      final container = await _pump(tester);
      if (dedicated) {
        await tester.tap(_tab(l10n.navigationGenerate));
      } else {
        container.read(routerProvider).push<String>(AppRoutes.generator);
      }
      await tester.pumpAndSettle();
      final provider = dedicated
          ? tabGeneratorViewModelProvider
          : generatorViewModelProvider;
      GeneratorOptions options() => container.read(provider).options;
      Future<void> reveal(Finder finder) async {
        final scrollable = find
            .descendant(
              of: find.byType(ListView).first,
              matching: find.byType(Scrollable),
            )
            .first;
        tester.state<ScrollableState>(scrollable).position.jumpTo(0);
        await tester.pumpAndSettle();
        await tester.scrollUntilVisible(finder, 150, scrollable: scrollable);
        await tester.pumpAndSettle();
      }

      Future<void> mode(String label) async {
        final target = find.descendant(
          of: find.byWidgetPredicate((widget) => widget is SegmentedButton),
          matching: find.text(label),
        );
        await reveal(target);
        await tester.tap(target);
        await tester.pumpAndSettle();
      }

      final reactiveField = find.byKey(
        const ValueKey('generator-required-characters'),
      );
      await reveal(reactiveField);
      container
          .read(provider.notifier)
          .update(
            options().copyWith(
              charset: options().charset.copyWith(requiredCharacters: '!@#'),
            ),
          );
      await tester.pumpAndSettle();
      expect(tester.widget<TextField>(reactiveField).controller!.text, '!@#');
      container
          .read(provider.notifier)
          .update(
            options().copyWith(
              charset: options().charset.copyWith(requiredCharacters: ''),
            ),
          );
      await tester.pumpAndSettle();
      final profileTile = find.widgetWithText(ListTile, l10n.generatorProfile);
      await reveal(profileTile);
      expect(
        tester.getBottomLeft(profileTile).dy,
        lessThan(
          tester
              .getTopLeft(
                find.byWidgetPredicate((widget) => widget is SegmentedButton),
              )
              .dy,
        ),
      );
      final saveProfile = find.byTooltip(l10n.generatorSaveProfile);
      expect(find.text(l10n.generatorSaveProfile), findsNothing);
      expect(
        tester.getRect(saveProfile).right,
        lessThanOrEqualTo(tester.getRect(profileTile).left),
      );
      await tester.tap(saveProfile);
      await tester.pumpAndSettle();
      expect(find.text(l10n.dialogProfileBody), findsOneWidget);
      await tester.tap(find.text(l10n.cancel));
      await tester.pumpAndSettle();
      final decrease = find.byTooltip('${l10n.generatorLength} −');
      final increase = find.byTooltip('${l10n.generatorLength} +');
      await reveal(decrease);
      await tester.tap(decrease);
      await tester.pumpAndSettle();
      expect(options().charset.length, 11);
      await tester.tap(increase);
      await tester.pumpAndSettle();
      expect(options().charset.length, 12);
      final slider = find.byType(Slider);
      await reveal(slider);
      expect(tester.widget<Slider>(slider).min, 3);
      tester.widget<Slider>(slider).onChanged!(3);
      await tester.pumpAndSettle();
      expect(options().charset.length, 3);
      expect(
        tester
            .widget<IconButton>(
              find
                  .ancestor(of: decrease, matching: find.byType(IconButton))
                  .first,
            )
            .onPressed,
        isNull,
      );
      final length20 = find.byKey(const ValueKey('generator-password-length'));
      await reveal(length20);
      await tester.enterText(length20, '20');
      await tester.testTextInput.receiveAction(TextInputAction.done);
      await tester.pumpAndSettle();
      expect(options().charset.length, 20);
      expect(
        tester.widget<TextField>(length20).keyboardType,
        TextInputType.number,
      );
      await tester.enterText(length20, '0');
      await tester.testTextInput.receiveAction(TextInputAction.done);
      await tester.pumpAndSettle();
      expect(options().charset.length, 3);
      await tester.enterText(length20, '999');
      await tester.testTextInput.receiveAction(TextInputAction.done);
      await tester.pumpAndSettle();
      expect(options().charset.length, AppLimits.generatedLength);
      await tester.enterText(length20, '20');
      await tester.testTextInput.receiveAction(TextInputAction.done);
      await tester.pumpAndSettle();
      expect(find.widgetWithText(ChoiceChip, '12'), findsNothing);
      expect(find.byType(FilterChip), findsNWidgets(5));
      for (final (group, name) in [
        (CharGroup.specials, l10n.generatorSpecials),
        (CharGroup.specialsExtended, l10n.generatorSpecialsExtended),
      ]) {
        expect(
          find.byTooltip('$name (${group.chars.characters.toSet().join()})'),
          findsOneWidget,
        );
      }

      final sizes = [
        for (final element in find.byType(FilterChip).evaluate())
          tester.getSize(find.byWidget(element.widget)).width,
      ];
      expect(
        sizes.every((width) => (width - sizes.first).abs() < 0.01),
        isTrue,
      );
      final chips = tester
          .widgetList<FilterChip>(find.byType(FilterChip))
          .toList();
      for (final chip in chips.where((chip) => chip.selected).take(2)) {
        chip.onSelected!(false);
        await tester.pump();
      }
      expect(options().charset.groups, hasLength(1));
      expect(
        tester
            .widgetList<FilterChip>(find.byType(FilterChip))
            .singleWhere((chip) => chip.selected)
            .onSelected,
        isNull,
      );
      expect(find.byType(ExpansionTile), findsNothing);
      expect(find.text(l10n.generatorAtLeastOne), findsNothing);
      expect(find.byType(SwitchListTile), findsOneWidget);
      final required = find.byKey(
        const ValueKey('generator-required-characters'),
      );
      await reveal(length20);
      await tester.enterText(length20, '1');
      await tester.testTextInput.receiveAction(TextInputAction.done);
      await tester.pumpAndSettle();
      expect(options().charset.length, 1);
      await reveal(required);
      expect(tester.widget<TextField>(required).decoration!.hintText, isNull);
      expect(tester.widget<TextField>(required).decoration!.helperText, isNull);
      final description = find.byKey(
        const ValueKey('generator-required-description'),
      );
      expect(find.text(l10n.generatorRequiredCharactersHint), findsOneWidget);
      expect(
        tester.getTopLeft(find.byType(SwitchListTile)).dy -
            tester.getBottomLeft(description).dy,
        AppSpacing.m,
      );
      await tester.enterText(required, '!!😀😀');
      await tester.pumpAndSettle();
      expect(tester.widget<TextField>(required).controller!.text, '!😀');
      expect(options().charset.minimumLength, 3);
      expect(options().charset.length, 3);
      expect(container.read(provider).value.characters, hasLength(3));
      final extended = find.widgetWithText(FilterChip, '§©®');
      await reveal(extended);
      await tester.tap(extended);
      await tester.pumpAndSettle();
      expect(options().charset.minimumLength, 4);
      expect(options().charset.length, 4);
      expect(container.read(provider).value, contains('!'));
      expect(container.read(provider).value, contains('😀'));
      await tester.enterText(required, '');
      await tester.pumpAndSettle();
      await reveal(length20);
      await tester.enterText(length20, '20');
      await tester.testTextInput.receiveAction(TextInputAction.done);
      await tester.pumpAndSettle();
      await mode(l10n.generatorPassphrase);
      expect(options().charset.length, 0);
      expect(options().passphrase.wordCount, 7);
      final words = find.byKey(const ValueKey('generator-word-count'));
      await reveal(words);
      expect(
        tester.widget<TextField>(words).keyboardType,
        TextInputType.number,
      );
      await tester.enterText(words, '6');
      await tester.testTextInput.receiveAction(TextInputAction.done);
      await tester.pumpAndSettle();
      expect(options().passphrase.wordCount, 6);
      expect(find.widgetWithText(ChoiceChip, '7'), findsNothing);
      expect(
        tester
            .widgetList<ExpandableSection>(find.byType(ExpandableSection))
            .every((section) => !section.collapsible),
        isTrue,
      );
      for (final value in ['-', ' ', '.', '_']) {
        final separator = find.widgetWithText(
          ChoiceChip,
          value == ' ' ? l10n.generatorSpace : value,
        );
        await reveal(separator);
        await tester.tap(separator);
        await tester.pumpAndSettle();
        expect(options().passphrase.separator, value);
      }
      final separators = [
        for (final value in ['-', l10n.generatorSpace, '.', '_'])
          find.widgetWithText(ChoiceChip, value),
      ];
      final separatorWidth = tester.getSize(separators.first).width;
      for (final chip in separators) {
        expect(tester.getSize(chip).width, closeTo(separatorWidth, 0.01));
      }
      expect(
        tester
            .getTopLeft(
              find.widgetWithText(ChoiceChip, l10n.generatorCasePascal),
            )
            .dy,
        lessThan(tester.getTopLeft(separators.first).dy),
      );
      await mode(l10n.generatorCombined);
      expect(options().passphrase.wordCount, 6);
      expect(options().charset.length, 20);
      expect(options().passphrase.separator, '_');
      await mode(l10n.entryPassword);
      expect(options().passphrase.wordCount, 0);
      await mode(l10n.generatorPassphrase);
      expect(options().passphrase.separator, '_');
      final customOptions = options();
      container.read(provider.notifier).saveProfile('Synthetic profile');
      await tester.pump();
      for (final name in [...generatorProfiles.keys, 'Synthetic profile']) {
        final profile = find.widgetWithText(ListTile, l10n.generatorProfile);
        await reveal(profile);
        await tester.tap(profile);
        await tester.pumpAndSettle();
        await tester.tap(find.widgetWithText(ListTile, name));
        await tester.pumpAndSettle();
        expect(
          options(),
          name == 'Synthetic profile' ? customOptions : generatorProfiles[name],
        );
        await reveal(
          find.byWidgetPredicate((widget) => widget is SegmentedButton),
        );
        final selected = tester.widget<SegmentedButton>(
          find.byWidgetPredicate((widget) => widget is SegmentedButton),
        );
        final selectedSegment = selected.segments.singleWhere(
          (segment) => selected.selected.contains(segment.value),
        );
        final expected = options().charset.isEnabled
            ? (options().passphrase.isEnabled
                  ? l10n.generatorCombined
                  : l10n.entryPassword)
            : l10n.generatorPassphrase;
        expect((selectedSegment.label as Text).data, expected);
      }
      expect(
        tester
            .widget<Text>(find.byKey(GeneratorView.valueKey))
            .textSpan!
            .toPlainText(),
        container.read(provider).value,
      );
      expect(tester.takeException(), isNull);
    });
  }

  for (final dark in [false, true]) {
    testWidgets(
      'counter squares, custom separator and group colors: dark=$dark',
      (tester) async {
        final container = await _pump(tester, dark: dark);
        container.read(routerProvider).push<String>(AppRoutes.generator);
        await tester.pumpAndSettle();
        final viewModel = container.read(generatorViewModelProvider.notifier);
        viewModel.applyProfile('Passphrase5Plus');
        await tester.pumpAndSettle();
        final scrollable = find
            .descendant(
              of: find.byType(ListView).first,
              matching: find.byType(Scrollable),
            )
            .first;
        Future<void> reveal(Finder target) async {
          tester.state<ScrollableState>(scrollable).position.jumpTo(0);
          await tester.pumpAndSettle();
          await tester.scrollUntilVisible(target, 150, scrollable: scrollable);
          await tester.pumpAndSettle();
        }

        for (final key in [
          'generator-password-length',
          'generator-word-count',
        ]) {
          final field = find.byKey(ValueKey(key));
          await reveal(field);
          final input = tester.widget<TextField>(field);
          expect(input.decoration!.fillColor, AppColors.white);
          expect(input.style!.color, AppColors.ink);
          expect(tester.getSize(field), const Size(48, 48));
          final background = find
              .ancestor(of: field, matching: find.byType(Material))
              .first;
          expect(tester.widget<Material>(background).color, AppColors.white);
          expect(tester.getSize(background), const Size(48, 48));
          expect(
            tester.widget<Material>(background).clipBehavior,
            Clip.antiAlias,
          );
          expect(
            (tester.widget<Material>(background).shape!
                    as RoundedRectangleBorder)
                .borderRadius,
            BorderRadius.circular(8),
          );
          for (final value in ['3', '12', '64']) {
            await tester.enterText(field, value);
            await tester.testTextInput.receiveAction(TextInputAction.done);
            await tester.pumpAndSettle();
            await reveal(field);
            final editable = tester
                .state<EditableTextState>(
                  find.descendant(
                    of: field,
                    matching: find.byType(EditableText),
                  ),
                )
                .renderEditable;
            final boxes = editable.getBoxesForSelection(
              TextSelection(baseOffset: 0, extentOffset: value.length),
            );
            final bounds = boxes
                .map((box) => box.toRect())
                .reduce((left, right) => left.expandToInclude(right));
            final center = editable.localToGlobal(
              bounds.center,
              ancestor: tester.renderObject(background),
            );
            expect(
              center.dx,
              closeTo(tester.getSize(background).width / 2, 0.01),
              reason: '$key, value $value',
            );
          }
        }
        viewModel.applyProfile('Passphrase5Plus');
        await tester.pumpAndSettle();
        await reveal(find.byKey(const ValueKey('generator-word-count')));
        expect(
          find.widgetWithText(TextField, l10n.generatorCustomSeparator),
          findsOneWidget,
        );
        expect(
          tester
              .widgetList<ChoiceChip>(find.byType(ChoiceChip))
              .every((chip) => chip.showCheckmark == false),
          isTrue,
        );
        final customSeparator = tester.widget<TextField>(
          find.widgetWithText(TextField, l10n.generatorCustomSeparator),
        );
        expect(customSeparator.decoration!.hintText, isNull);
        expect(customSeparator.decoration!.helperText, isNull);
        final theme = Theme.of(tester.element(find.byType(GeneratorView)));
        for (final (chars, expected) in [
          (
            CharGroup.specials.chars,
            dark
                ? AppGeneratorColors.symbolDark
                : AppGeneratorColors.symbolLight,
          ),
          (CharGroup.specialsExtended.chars, theme.colorScheme.error),
        ]) {
          viewModel.update(
            GeneratorOptions(
              charset: CharsetOptions(
                length: chars.characters.length,
                requiredCharacters: chars,
              ),
            ),
          );
          await tester.pumpAndSettle();
          await reveal(find.byKey(GeneratorView.valueKey));
          final span =
              tester.widget<Text>(find.byKey(GeneratorView.valueKey)).textSpan
                  as TextSpan;
          expect(
            span.children!.every((child) => child.style!.color == expected),
            isTrue,
          );
        }
        viewModel.update(
          GeneratorOptions(
            charset: CharsetOptions(
              length: 64,
              groups: {
                CharGroup.upperCase,
                CharGroup.lowerCase,
                CharGroup.digits,
                CharGroup.specials,
                CharGroup.specialsExtended,
              },
              requiredCharacters: String.fromCharCodes(
                List.generate(59, (index) => 0x400 + index),
              ),
            ),
          ),
        );
        await tester.pumpAndSettle();
        expect(tester.takeException(), isNull);
      },
    );
  }

  for (final locale in [const Locale('it'), const Locale('en')]) {
    for (final dark in [false, true]) {
      testWidgets('modal compact ${locale.languageCode}, dark=$dark, 2x', (
        tester,
      ) async {
        final container = await _pump(
          tester,
          locale: locale,
          textScaler: TextScaler.linear(2),
          dark: dark,
        );
        container.read(routerProvider).push<String>(AppRoutes.generator);
        await tester.pumpAndSettle();
        for (final options in [
          defaultGeneratorOptions,
          generatorProfiles['Passphrase5Plus']!,
          generatorProfiles['Passphrase7']!,
        ]) {
          container.read(generatorViewModelProvider.notifier).update(options);
          await tester.pumpAndSettle();
          final scrollable = find
              .descendant(
                of: find.byType(ListView).first,
                matching: find.byType(Scrollable),
              )
              .first;
          tester.state<ScrollableState>(scrollable).position.jumpTo(0);
          await tester.pumpAndSettle();
          if (options.charset.isEnabled) {
            await tester.scrollUntilVisible(
              find.widgetWithText(FilterChip, 'A-Z'),
              150,
              scrollable: scrollable,
            );
            await tester.pumpAndSettle();
            expect(find.byType(FilterChip), findsNWidgets(5));
          }
          expect(tester.takeException(), isNull);
        }
      });
    }
  }

  for (final locale in const [
    Locale('it'),
    Locale('en'),
    Locale('de'),
    Locale('ru'),
    Locale('ar'),
    Locale('ur'),
  ]) {
    testWidgets(
      'Genera ${locale.languageCode}: compatta con testo 2x e disabilitata senza valore',
      (tester) async {
        final strings = lookupAppLocalizations(locale);
        final container = await _pump(
          tester,
          locale: locale,
          textScaler: TextScaler.linear(2),
        );
        await tester.tap(_tab(strings.navigationGenerate));
        await tester.pumpAndSettle();
        expect(tester.takeException(), isNull);
        for (final options in [
          defaultGeneratorOptions,
          generatorProfiles['Passphrase5Plus']!,
          const GeneratorOptions(
            charset: CharsetOptions(
              length: 64,
              groups: {CharGroup.lowerCase, CharGroup.digits},
            ),
          ),
          generatorProfiles['Passphrase7']!,
        ]) {
          container
              .read(tabGeneratorViewModelProvider.notifier)
              .update(options);
          await tester.pumpAndSettle();
          expect(tester.takeException(), isNull);
        }
        final list = find.descendant(
          of: find.byType(GeneratorView),
          matching: find.byType(ListView),
        );
        await tester.drag(list, const Offset(0, -2200));
        await tester.pumpAndSettle();
        expect(tester.takeException(), isNull);
        final scrollable = tester.state<ScrollableState>(
          find.descendant(of: list, matching: find.byType(Scrollable)).first,
        );
        scrollable.position.jumpTo(scrollable.position.maxScrollExtent);
        await tester.pumpAndSettle();
        expect(
          tester
              .getRect(
                find.widgetWithText(ChoiceChip, strings.generatorCasePascal),
              )
              .bottom,
          lessThan(tester.getRect(find.byType(DatabaseNavigationBar)).top),
        );
        container
            .read(tabGeneratorViewModelProvider.notifier)
            .update(const GeneratorOptions());
        await tester.pump();
        expect(
          tester
              .widget<IconButton>(_iconButton(strings.generatorSaveAsEntry))
              .onPressed,
          isNull,
        );
        scrollable.position.jumpTo(0);
        await tester.pumpAndSettle();
        final copy = find.byTooltip(strings.entryCopy(strings.entryPassword));
        await tester.scrollUntilVisible(
          copy,
          140,
          scrollable: find
              .descendant(of: list, matching: find.byType(Scrollable))
              .first,
        );
        expect(
          tester
              .widget<IconButton>(
                _iconButton(strings.entryCopy(strings.entryPassword)),
              )
              .onPressed,
          isNull,
        );
        expect(tester.takeException(), isNull);
      },
    );
  }

  test('destinazioni nuova voce: nessuna esclusione della root o del gruppo corrente', () {
    final db = newTestDatabase();
    final child = db.createGroup(parent: db.root, name: 'Servizi');
    final trash = db.createGroup(parent: db.root, name: 'Cestino');
    db.meta.recycleBinUuid = trash.uuid;
    final deleted = db.createGroup(parent: trash, name: 'Eliminato');
    expect(
      entryCreationDestinations(db).map((group) => group.id),
      containsAll([itemIdOf(db.root), itemIdOf(child)]),
    );
    expect(
      entryCreationDestinations(db).map((group) => group.id),
      isNot(contains(itemIdOf(trash))),
    );
    expect(
      entryCreationDestinations(db).map((group) => group.id),
      isNot(contains(itemIdOf(deleted))),
    );
  });
}
