import 'dart:convert';
import 'dart:io';

import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:keepass_mobile/app/app.dart';
import 'package:keepass_mobile/features/device_blocked/device_blocked_view.dart';
import 'package:keepass_mobile/features/file_select/recent_files.dart';
import 'package:keepass_mobile/l10n/app_localizations.dart';
import 'package:keepass_mobile/shared/settings/app_languages.dart';
import 'package:keepass_mobile/shared/storage/file_storage.dart';
import 'package:keepass_mobile/shared/storage/preferences.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:xml/xml.dart';

void main() {
  test('all catalogs, endonyms and framework delegates agree', () {
    final locales = AppLocalizations.supportedLocales;
    expect(appLanguageNames.keys, unorderedEquals(locales));
    expect(appLanguageNames.values.toSet(), hasLength(locales.length));
    final files = Directory('lib/l10n')
        .listSync()
        .whereType<File>()
        .where((file) => file.path.endsWith('.arb'));
    expect(
      files.map((file) => file.uri.pathSegments.last),
      unorderedEquals(locales.map((locale) => 'app_$locale.arb')),
    );
    for (final locale in locales) {
      expect(appLocaleFromCode(locale.toString()), locale);
      for (final delegate in [
        ...GlobalMaterialLocalizations.delegates,
        ...AppLocalizations.localizationsDelegates,
      ]) {
        expect(
          delegate.isSupported(locale),
          isTrue,
          reason: '$delegate $locale',
        );
      }
      expect(lookupAppLocalizations(locale).localeName, locale.toString());
    }
  });

  test('every app locale has the native autofill and permission prompts', () {
    for (final locale in appLanguageNames.keys) {
      final androidSuffix = switch (locale.toString()) {
        'en' => '',
        'id' => '-in',
        'zh_Hant' => '-b+zh+Hant',
        final tag => '-$tag',
      };
      final strings = XmlDocument.parse(
        File('android/app/src/main/res/values$androidSuffix/strings.xml')
            .readAsStringSync(),
      );
      final unlock = strings
          .findAllElements('string')
          .singleWhere(
            (element) => element.getAttribute('name') == 'autofill_unlock',
          );
      expect(unlock.innerText, contains('KeePassMobile'), reason: '$locale');

      final appleTag = locale.languageCode == 'zh' && locale.scriptCode == null
          ? 'zh-Hans'
          : locale.toLanguageTag();
      for (final target in ['Runner', 'AutofillExtension']) {
        final file = File('ios/$target/$appleTag.lproj/InfoPlist.strings');
        final keys = RegExp(
          r'^"(\w+)"\s*=\s*"[^"]+";',
          multiLine: true,
        ).allMatches(file.readAsStringSync()).map((match) => match[1]);
        expect(
          keys,
          unorderedEquals([
            'NSFaceIDUsageDescription',
            if (target == 'Runner') ...[
              'NSCameraUsageDescription',
              'NSLocalNetworkUsageDescription',
            ],
          ]),
          reason: file.path,
        );
      }
    }
  });

  Map<String, dynamic> read(String language) =>
      jsonDecode(File('lib/l10n/app_$language.arb').readAsStringSync())
          as Map<String, dynamic>;
  final english = read('en');
  final keys = english.keys.where((key) => !key.startsWith('@')).toSet();
  final branches = RegExp(r'[,}]\s*(=\d+|zero|one|two|few|many|other)\s*\{');
  Set<String?> names(String value) =>
      RegExp(r'\{\s*(\w+)\s*[,}]')
          .allMatches(value.replaceAll(branches, '['))
          .map((match) => match[1])
          .toSet();

  for (final locale in appLanguageNames.keys) {
    test('$locale has every message, parameter and cardinal plural form', () {
      final translated = read(locale.toString());
      expect(
        translated.keys.where((key) => !key.startsWith('@')).toSet(),
        keys,
      );
      final categories = switch (locale.languageCode) {
        'ar' => {'zero', 'one', 'two', 'few', 'many', 'other'},
        'ru' || 'pl' => {'one', 'few', 'many', 'other'},
        'es' || 'fr' || 'pt' => {'one', 'many', 'other'},
        'id' || 'ja' || 'ko' || 'vi' || 'zh' => {'other'},
        _ => {'one', 'other'},
      };
      for (final key in keys) {
        final value = translated[key] as String;
        expect(value.trim(), isNotEmpty, reason: key);
        expect(names(value), names(english[key] as String), reason: key);
        if ((english[key] as String).contains(', plural,')) {
          final forms = branches
              .allMatches(value)
              .map((match) => match[1]!)
              .toSet();
          // The original English and Italian catalogs use an exact singular.
          if (forms.contains('=1')) forms.add('one');
          expect(forms, containsAll(categories), reason: key);
        }
      }
    });
  }

  test('Plural messages format singular and plural in both languages', () {
    final en = lookupAppLocalizations(const Locale('en'));
    final it = lookupAppLocalizations(const Locale('it'));
    expect(en.settingsSeconds(1), '1 second');
    expect(en.settingsSeconds(2), '2 seconds');
    expect(it.settingsSeconds(1), '1 secondo');
    expect(it.settingsSeconds(2), '2 secondi');
    expect(en.settingsMinutes(2), '2 minutes');
    expect(it.settingsMinutes(2), '2 minuti');
    expect(en.entryCopied(2), contains('2 seconds'));
    expect(it.entryCopied(2), contains('2 secondi'));
  });

  test('i plurali arabi, russi e polacchi seguono il conteggio', () {
    final ar = lookupAppLocalizations(const Locale('ar'));
    expect([0, 1, 2, 3, 11, 100].map(ar.settingsMinutes), [
      'صفر دقيقة',
      'دقيقة واحدة',
      'دقيقتان',
      '3 دقائق',
      '11 دقيقة',
      '100 دقيقة',
    ]);
    final ru = lookupAppLocalizations(const Locale('ru'));
    expect([1, 2, 11, 21, 22, 25].map(ru.settingsMinutes), [
      '1 минута',
      '2 минуты',
      '11 минут',
      '21 минута',
      '22 минуты',
      '25 минут',
    ]);
    final pl = lookupAppLocalizations(const Locale('pl'));
    expect([1, 2, 12, 21, 22].map(pl.settingsMinutes), [
      '1 minuta',
      '2 minuty',
      '12 minut',
      '21 minut',
      '22 minuty',
    ]);
  });

  for (final (requested, expected) in [
    (const Locale('it', 'CH'), const Locale('it')),
    (const Locale('en', 'GB'), const Locale('en')),
    (const Locale('fr'), const Locale('fr')),
    (const Locale('xx'), const Locale('en')),
  ]) {
    testWidgets('Locale $requested resolves to $expected', (tester) async {
      Locale? resolved;
      await tester.pumpWidget(
        MaterialApp(
          locale: requested,
          supportedLocales: AppLocalizations.supportedLocales,
          localizationsDelegates: [
            ...GlobalMaterialLocalizations.delegates,
            ...AppLocalizations.localizationsDelegates,
          ],
          home: Builder(
            builder: (context) {
              resolved = Localizations.localeOf(context);
              return const DeviceBlockedView();
            },
          ),
        ),
      );
      await tester.pumpAndSettle();
      expect(resolved, expected);
      expect(
        find.text(lookupAppLocalizations(expected).deviceBlockedTitle),
        findsOneWidget,
      );
    });
  }

  for (final locale in [const Locale('en'), const Locale('it')]) {
    testWidgets('Blocked screen renders at large text size in $locale', (
      tester,
    ) async {
      tester.view.physicalSize = const Size(320, 568);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);
      await tester.pumpWidget(
        MaterialApp(
          locale: locale,
          supportedLocales: AppLocalizations.supportedLocales,
          localizationsDelegates: [
            ...GlobalMaterialLocalizations.delegates,
            ...AppLocalizations.localizationsDelegates,
          ],
          builder: (context, child) => MediaQuery(
            data: MediaQuery.of(context)
                .copyWith(textScaler: const TextScaler.linear(2)),
            child: child!,
          ),
          home: const DeviceBlockedView(),
        ),
      );
      await tester.pumpAndSettle();
      expect(
        find.text(lookupAppLocalizations(locale).deviceBlockedTitle),
        findsOneWidget,
      );
      expect(tester.takeException(), isNull);
    });
  }
  for (final locale in [const Locale('en'), const Locale('it')]) {
    testWidgets('File selection renders with large text in $locale', (
      tester,
    ) async {
      tester.view.physicalSize = const Size(360, 640);
      tester.view.devicePixelRatio = 1;
      tester.platformDispatcher.localesTestValue = [locale];
      tester.platformDispatcher.textScaleFactorTestValue = 2;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);
      addTearDown(tester.platformDispatcher.clearLocalesTestValue);
      addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
      SharedPreferences.setMockInitialValues({
        RecentFilesRepository.storageKey: [
          jsonEncode(
            const RecentFile(
              database: FileRef(
                uri: 'file:///synthetic.kdbx',
                name: 'synthetic.kdbx',
              ),
            ).toJson(),
          ),
        ],
      });
      final prefs = await SharedPreferences.getInstance();
      await tester.pumpWidget(
        ProviderScope(
          overrides: [sharedPreferencesProvider.overrideWithValue(prefs)],
          child: const KeePassMobileApp(),
        ),
      );
      await tester.pumpAndSettle();
      await tester.binding.handlePopRoute();
      await tester.pumpAndSettle();
      expect(
        find.text(lookupAppLocalizations(locale).fileSelectTitle),
        findsOneWidget,
      );
      await tester.tap(find.text('synthetic.kdbx'));
      await tester.pumpAndSettle();
      expect(
        find.text(lookupAppLocalizations(locale).unlockPassword),
        findsOneWidget,
      );
      expect(tester.takeException(), isNull);
    });
  }
}
