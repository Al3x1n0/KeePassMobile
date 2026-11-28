// Riferimento: Keepass2Android, src/keepass2android-app/password/PasswordGenerator.cs,
// revisione 8b60a72fc8eb23e8580df053a49ca813a686c838. Il file originale reca
// Copyright 2013 Philipp Crocoll ed è basato su Keepassdroid, Copyright Brian
// Pellin; GPL versione 3 o successiva, senza garanzia. Comportamento ricreato
// in Dart nel 2026, con modifiche; vedi LICENSE.

import 'dart:math';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart' show StringCharacters;

import 'wordlist.dart';

/// Gruppi del generatore: nomi storici conservati per leggere i profili.
/// Gli speciali standard includono anche le parentesi.
enum CharGroup {
  upperCase('ABCDEFGHIJKLMNOPQRSTUVWXYZ'),
  lowerCase('abcdefghijklmnopqrstuvwxyz'),
  digits('0123456789'),
  minus('-'),
  underline('_'),
  space(' '),
  specials('!"#\$%&\'*+,./:;=?@\\^`[]{}()<>-_'),
  specialsExtended('§©®¢°±¹²³¼½×÷«âéïñù¡¿»¦Ø'),
  brackets('[]{}()<>');

  const CharGroup(this.chars);

  final String chars;
}

/// Caratteri che si confondono facilmente, esclusi se richiesto.
const lookAlikeChars = 'Il1|8B6GO0';

/// Maiuscole e minuscole delle parole della passphrase.
enum WordCase { lowercase, uppercase, pascalCase }

/// Opzioni della parte a caratteri casuali.
@immutable
class CharsetOptions {
  const CharsetOptions({
    this.length = 0,
    this.groups = const {},
    this.excludeLookAlike = false,
    this.atLeastOneFromEachGroup = true,
    this.requiredCharacters = '',
  });

  final int length;
  final Set<CharGroup> groups;
  final bool excludeLookAlike;
  // Conservato nel JSON per la compatibilità con le opzioni precedenti.
  final bool atLeastOneFromEachGroup;

  /// Insieme esplicito, deduplicato prima della generazione.
  final String requiredCharacters;

  /// Riserva un posto per ciascuno dei cinque gruppi selezionabili.
  static const maxRequiredCharacters = 59;
  static const maxLength = 64;

  List<String> get distinctRequiredCharacters =>
      normalizeRequiredCharacters(requiredCharacters).characters.toList();

  /// Un posto per gruppo più uno per ogni grafema obbligatorio distinto.
  int get minimumLength =>
      max(1, effectiveGroups.length + distinctRequiredCharacters.length);

  /// Adegua gruppi storici e quantità alle regole correnti del generatore.
  CharsetOptions get normalized {
    final migratedGroups = {...groups};
    final required = StringBuffer(requiredCharacters);
    for (final group in [
      CharGroup.minus,
      CharGroup.underline,
      CharGroup.space,
    ]) {
      if (migratedGroups.remove(group)) required.write(group.chars);
    }
    if (migratedGroups.remove(CharGroup.brackets)) {
      migratedGroups.add(CharGroup.specials);
    }
    final canonical = copyWith(
      groups: migratedGroups,
      requiredCharacters: normalizeRequiredCharacters(required.toString()),
      atLeastOneFromEachGroup: true,
    );
    return canonical.copyWith(
      length: isEnabled ? length.clamp(canonical.minimumLength, maxLength) : 0,
    );
  }

  bool get isEnabled => length > 0;

  /// Gruppi selezionati, nell'ordine di [CharGroup], senza i caratteri
  /// ambigui se richiesto. I gruppi rimasti vuoti vengono scartati.
  List<String> get effectiveGroups => [
    for (final g in CharGroup.values)
      if (groups.contains(g))
        excludeLookAlike
            ? g.chars.split('').where((c) => !lookAlikeChars.contains(c)).join()
            : g.chars,
  ].where((g) => g.isNotEmpty).toList();

  CharsetOptions copyWith({
    int? length,
    Set<CharGroup>? groups,
    bool? excludeLookAlike,
    bool? atLeastOneFromEachGroup,
    String? requiredCharacters,
  }) => CharsetOptions(
    length: length ?? this.length,
    groups: groups ?? this.groups,
    excludeLookAlike: excludeLookAlike ?? this.excludeLookAlike,
    atLeastOneFromEachGroup:
        atLeastOneFromEachGroup ?? this.atLeastOneFromEachGroup,
    requiredCharacters: requiredCharacters ?? this.requiredCharacters,
  );

  Map<String, Object> toJson() => {
    'length': length,
    'groups': [for (final g in groups) g.name],
    'excludeLookAlike': excludeLookAlike,
    'atLeastOneFromEachGroup': true,
    'requiredCharacters': distinctRequiredCharacters.join(),
  };

  static CharsetOptions fromJson(Map<String, Object?> json) => CharsetOptions(
    length: (json['length'] as num?)?.toInt() ?? 0,
    groups: {
      for (final name in (json['groups'] as List?) ?? const [])
        ...CharGroup.values.where((g) => g.name == name),
    },
    excludeLookAlike: json['excludeLookAlike'] == true,
    requiredCharacters: json['requiredCharacters'] is String
        ? json['requiredCharacters'] as String
        : '',
  ).normalized;

  @override
  bool operator ==(Object other) =>
      other is CharsetOptions &&
      other.length == length &&
      setEquals(other.groups, groups) &&
      other.requiredCharacters == requiredCharacters &&
      other.excludeLookAlike == excludeLookAlike &&
      other.atLeastOneFromEachGroup == atLeastOneFromEachGroup;

  @override
  int get hashCode => Object.hash(
    length,
    Object.hashAllUnordered(groups),
    excludeLookAlike,
    atLeastOneFromEachGroup,
    requiredCharacters,
  );
}

/// Elimina controlli non stampabili e duplicati, preservando i grafemi Unicode.
String normalizeRequiredCharacters(String text) =>
    String.fromCharCodes(text.runes)
        .replaceAll(RegExp(r'[\u0000-\u001f\u007f-\u009f]'), '')
        .characters
        .toSet()
        .take(CharsetOptions.maxRequiredCharacters)
        .join();

/// Opzioni della passphrase.
@immutable
class PassphraseOptions {
  const PassphraseOptions({
    this.wordCount = 0,
    this.separator = ' ',
    this.wordCase = WordCase.lowercase,
  });

  final int wordCount;
  final String separator;
  final WordCase wordCase;

  bool get isEnabled => wordCount > 0;

  PassphraseOptions copyWith({
    int? wordCount,
    String? separator,
    WordCase? wordCase,
  }) => PassphraseOptions(
    wordCount: wordCount ?? this.wordCount,
    separator: separator ?? this.separator,
    wordCase: wordCase ?? this.wordCase,
  );

  Map<String, Object> toJson() => {
    'wordCount': wordCount,
    'separator': separator,
    'wordCase': wordCase.name,
  };

  static PassphraseOptions fromJson(Map<String, Object?> json) =>
      PassphraseOptions(
        wordCount: (json['wordCount'] as num?)?.toInt() ?? 0,
        separator: json['separator'] as String? ?? ' ',
        wordCase: WordCase.values.firstWhere(
          (c) => c.name == json['wordCase'],
          orElse: () => WordCase.lowercase,
        ),
      );

  @override
  bool operator ==(Object other) =>
      other is PassphraseOptions &&
      other.wordCount == wordCount &&
      other.separator == separator &&
      other.wordCase == wordCase;

  @override
  int get hashCode => Object.hash(wordCount, separator, wordCase);
}

/// Opzioni complete: passphrase seguita (se attivi entrambi) dai caratteri
/// casuali, come CombinedKeyOptions di Keepass2Android.
@immutable
class GeneratorOptions {
  const GeneratorOptions({
    this.charset = const CharsetOptions(),
    this.passphrase = const PassphraseOptions(),
  });

  final CharsetOptions charset;
  final PassphraseOptions passphrase;

  /// Parte attiva e quantità sufficiente per gruppi e caratteri obbligatori.
  bool get isValid =>
      (charset.isEnabled || passphrase.isEnabled) &&
      (!charset.isEnabled ||
          (charset.length >= charset.minimumLength &&
              charset.length <= CharsetOptions.maxLength &&
              (charset.effectiveGroups.isNotEmpty ||
                  charset.distinctRequiredCharacters.isNotEmpty)));

  GeneratorOptions get normalized => copyWith(charset: charset.normalized);

  GeneratorOptions copyWith({
    CharsetOptions? charset,
    PassphraseOptions? passphrase,
  }) => GeneratorOptions(
    charset: charset ?? this.charset,
    passphrase: passphrase ?? this.passphrase,
  );

  Map<String, Object> toJson() => {
    'charset': charset.toJson(),
    'passphrase': passphrase.toJson(),
  };

  static GeneratorOptions fromJson(Map<String, Object?> json) =>
      GeneratorOptions(
        charset: CharsetOptions.fromJson(
          (json['charset'] as Map?)?.cast<String, Object?>() ?? const {},
        ),
        passphrase: PassphraseOptions.fromJson(
          (json['passphrase'] as Map?)?.cast<String, Object?>() ?? const {},
        ),
      );

  @override
  bool operator ==(Object other) =>
      other is GeneratorOptions &&
      other.charset == charset &&
      other.passphrase == passphrase;

  @override
  int get hashCode => Object.hash(charset, passphrase);
}

/// Profili predefiniti di Keepass2Android (GeneratePasswordActivity).
const generatorProfiles = <String, GeneratorOptions>{
  'Simple12': GeneratorOptions(
    charset: CharsetOptions(
      length: 12,
      groups: {CharGroup.upperCase, CharGroup.lowerCase, CharGroup.digits},
      excludeLookAlike: true,
      atLeastOneFromEachGroup: true,
    ),
  ),
  'Special12': GeneratorOptions(
    charset: CharsetOptions(
      length: 12,
      groups: {
        CharGroup.upperCase,
        CharGroup.lowerCase,
        CharGroup.digits,
        CharGroup.specials,
      },
      excludeLookAlike: true,
      atLeastOneFromEachGroup: true,
    ),
  ),
  'Password64': GeneratorOptions(
    charset: CharsetOptions(
      length: 64,
      groups: {
        CharGroup.upperCase,
        CharGroup.lowerCase,
        CharGroup.digits,
        CharGroup.specials,
        CharGroup.specialsExtended,
      },
      requiredCharacters: '-_ ',
      atLeastOneFromEachGroup: true,
    ),
  ),
  'Passphrase7': GeneratorOptions(passphrase: PassphraseOptions(wordCount: 7)),
  'Passphrase5Plus': GeneratorOptions(
    passphrase: PassphraseOptions(wordCount: 5, wordCase: WordCase.pascalCase),
    charset: CharsetOptions(
      length: 2,
      groups: {CharGroup.digits, CharGroup.specials},
      excludeLookAlike: true,
      atLeastOneFromEachGroup: true,
    ),
  ),
};

/// Opzioni iniziali senza preferenze salvate (Keepass2Android: 12 caratteri,
/// maiuscole, minuscole e cifre).
const defaultGeneratorOptions = GeneratorOptions(
  charset: CharsetOptions(
    length: 12,
    groups: {CharGroup.upperCase, CharGroup.lowerCase, CharGroup.digits},
  ),
);

/// Opzioni non valide: nessuna parte attiva o nessun carattere disponibile.
final class InvalidGeneratorOptions implements Exception {
  const InvalidGeneratorOptions();
}

/// Genera una password o passphrase con casualità crittografica e indici
/// senza bias, garantendo gruppi e caratteri obbligatori.
String generateSecret(GeneratorOptions options, {Random? random}) {
  if (!options.isValid) throw const InvalidGeneratorOptions();
  final rng = random ?? Random.secure();
  final out = StringBuffer();

  final passphrase = options.passphrase;
  if (passphrase.isEnabled) {
    for (var i = 0; i < passphrase.wordCount; i++) {
      final word = passphraseWords[rng.nextInt(passphraseWords.length)];
      out.write(switch (passphrase.wordCase) {
        WordCase.lowercase => word.toLowerCase(),
        WordCase.uppercase => word.toUpperCase(),
        WordCase.pascalCase => word[0].toUpperCase() + word.substring(1),
      });
      // Come Keepass2Android: separatore anche dopo l'ultima parola se segue
      // la parte a caratteri casuali.
      if (i < passphrase.wordCount - 1 || options.charset.isEnabled) {
        out.write(passphrase.separator);
      }
    }
  }

  final charset = options.charset;
  if (charset.isEnabled) {
    final groups = charset.effectiveGroups;
    final required = charset.distinctRequiredCharacters;
    final all = groups.isEmpty ? required : groups.join().characters.toList();
    final chars = <String>[
      ...required,
      for (final group in groups) group[rng.nextInt(group.length)],
    ];
    while (chars.length < charset.length) {
      chars.add(all[rng.nextInt(all.length)]);
    }
    // Fisher-Yates: né i gruppi né i caratteri espliciti hanno posizioni fisse.
    for (var i = chars.length - 1; i >= 1; i--) {
      final j = rng.nextInt(i + 1);
      final tmp = chars[i];
      chars[i] = chars[j];
      chars[j] = tmp;
    }
    out.write(chars.join());
  }
  return out.toString();
}

/// Entropia del processo di generazione in bit (non del singolo valore):
/// Le parole e le estrazioni casuali contribuiscono ai bit; i caratteri
/// espliciti sono noti e non aggiungono entropia. Si ignora conservativamente
/// il contributo del mescolamento.
double generationEntropyBits(GeneratorOptions options) {
  if (!options.isValid) return 0;
  double log2(num x) => log(x) / ln2;
  var bits = 0.0;
  if (options.passphrase.isEnabled) {
    bits += options.passphrase.wordCount * log2(passphraseWords.length);
  }
  final charset = options.charset;
  if (charset.isEnabled) {
    final groups = charset.effectiveGroups;
    final all = groups.isEmpty
        ? charset.distinctRequiredCharacters.length
        : groups.join().characters.length;
    var free = charset.length - charset.distinctRequiredCharacters.length;
    for (final group in groups) {
      bits += log2(group.length);
    }
    free -= groups.length;
    if (free > 0) bits += free * log2(all);
  }
  return bits;
}
