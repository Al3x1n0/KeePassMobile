import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:keepass_mobile/shared/settings/app_locale.dart';

void main() {
  test('system locales resolve supported languages with English fallback', () {
    expect(resolveAppLocale(null, [const Locale('ro')]), const Locale('en'));
    expect(resolveAppLocale(null, []), const Locale('en'));
    expect(
      resolveAppLocale(null, [const Locale('it', 'CH')]),
      const Locale('it'),
    );
    expect(
      resolveAppLocale(null, [const Locale('ro'), const Locale('it')]),
      const Locale('it'),
    );
    expect(resolveAppLocale('en', [const Locale('it')]), const Locale('en'));
    expect(resolveAppLocale('it', [const Locale('en')]), const Locale('it'));
    expect(resolveAppLocale('ro', [const Locale('it')]), const Locale('it'));
  });
  test('system regions and legacy language codes map to app locales', () {
    const traditional = Locale.fromSubtags(
      languageCode: 'zh',
      scriptCode: 'Hant',
    );
    for (final (system, expected) in [
      (const Locale('zh', 'CN'), const Locale('zh')),
      (const Locale('zh', 'SG'), const Locale('zh')),
      (const Locale('zh', 'TW'), traditional),
      (const Locale('zh', 'HK'), traditional),
      (const Locale('zh', 'MO'), traditional),
      (
        const Locale.fromSubtags(
          languageCode: 'zh',
          scriptCode: 'Hant',
          countryCode: 'CN',
        ),
        traditional,
      ),
      (
        const Locale.fromSubtags(
          languageCode: 'zh',
          scriptCode: 'Hans',
          countryCode: 'TW',
        ),
        const Locale('zh'),
      ),
      (const Locale('pt', 'BR'), const Locale('pt')),
      (const Locale('es', '419'), const Locale('es')),
      (const Locale('in', 'ID'), const Locale('id')),
    ]) {
      expect(
        resolveAppLocale(null, [
          const Locale('xx'),
          system,
          const Locale('en'),
        ]),
        expected,
      );
      for (final override in [system.toLanguageTag(), system.toString()]) {
        expect(resolveAppLocale(override, [const Locale('it')]), expected);
      }
    }
    expect(resolveAppLocale('in', []), const Locale('id'));
    expect(resolveAppLocale('zh-hant-tw', []), traditional);
    expect(resolveAppLocale('PT-br', []), const Locale('pt'));
    expect(
      resolveAppLocale('it_broken', [const Locale('ja')]),
      const Locale('ja'),
    );
  });
}
