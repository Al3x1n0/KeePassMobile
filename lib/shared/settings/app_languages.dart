import 'dart:ui';

/// Lingue selezionabili, con i nomi visualizzati nella loro scrittura.
final appLanguageNames = Map<Locale, String>.unmodifiable({
  const Locale('id'): 'Bahasa Indonesia',
  const Locale('de'): 'Deutsch',
  const Locale('en'): 'English',
  const Locale('es'): 'Español',
  const Locale('fr'): 'Français',
  const Locale('it'): 'Italiano',
  const Locale('pl'): 'Polski',
  const Locale('pt'): 'Português',
  const Locale('tr'): 'Türkçe',
  const Locale('vi'): 'Tiếng Việt',
  const Locale('ru'): 'Русский',
  const Locale('ur'): 'اردو',
  const Locale('ar'): 'العربية',
  const Locale('fa'): 'فارسی',
  const Locale('mr'): 'मराठी',
  const Locale('hi'): 'हिन्दी',
  const Locale('bn'): 'বাংলা',
  const Locale('zh'): '简体中文',
  const Locale.fromSubtags(languageCode: 'zh', scriptCode: 'Hant'): '繁體中文',
  const Locale('ja'): '日本語',
  const Locale('ko'): '한국어',
});

Locale? matchAppLocale(Locale requested) {
  final language = requested.languageCode;
  if (language == 'zh') {
    final traditional = switch (requested.scriptCode) {
      'Hant' => true,
      null => const {'TW', 'HK', 'MO'}.contains(requested.countryCode),
      _ => false,
    };
    if (traditional) {
      return const Locale.fromSubtags(languageCode: 'zh', scriptCode: 'Hant');
    }
  }
  final base = Locale(language);
  return appLanguageNames.containsKey(base) ? base : null;
}

final _localeTag = RegExp(
  r'^([a-z]{2,3})(?:[-_]([A-Z][a-z]{3}))?(?:[-_]([A-Z]{2}|[0-9]{3}))?$',
  caseSensitive: false,
);

/// Accetta sia i tag BCP 47 sia i codici con underscore delle preferenze.
Locale? appLocaleFromCode(String? code) {
  if (code == null) return null;
  final match = _localeTag.firstMatch(code);
  if (match == null) return null;
  final script = match[2];
  return matchAppLocale(
    Locale.fromSubtags(
      languageCode: match[1]!.toLowerCase(),
      scriptCode: script == null
          ? null
          : script[0].toUpperCase() + script.substring(1).toLowerCase(),
      countryCode: match[3]?.toUpperCase(),
    ),
  );
}
