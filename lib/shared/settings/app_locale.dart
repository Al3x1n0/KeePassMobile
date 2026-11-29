import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'app_languages.dart';
import 'app_settings.dart';

Locale resolveAppLocale(String? languageCode, List<Locale> systemLocales) {
  final override = appLocaleFromCode(languageCode);
  if (override != null) return override;
  for (final locale in systemLocales) {
    final supported = matchAppLocale(locale);
    if (supported != null) return supported;
  }
  return const Locale('en');
}

final appLocaleProvider = Provider<Locale>((ref) {
  final binding = WidgetsBinding.instance;
  final observer = _LocaleObserver(ref.invalidateSelf);
  binding.addObserver(observer);
  ref.onDispose(() => binding.removeObserver(observer));
  return resolveAppLocale(
    ref.watch(appSettingsProvider.select((settings) => settings.languageCode)),
    binding.platformDispatcher.locales,
  );
});

class _LocaleObserver extends WidgetsBindingObserver {
  _LocaleObserver(this.onChange);
  final VoidCallback onChange;

  @override
  void didChangeLocales(List<Locale>? locales) => onChange();
}
