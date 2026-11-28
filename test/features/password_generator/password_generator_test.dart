import 'dart:math';

import 'package:flutter_test/flutter_test.dart';
import 'package:keepass_mobile/features/password_generator/password_generator.dart';
import 'package:keepass_mobile/features/password_generator/wordlist.dart';

void main() {
  final random = Random(42);

  test('lista di parole di Keepass2Android: 7776 parole distinte', () {
    expect(passphraseWords, hasLength(7776));
    expect(passphraseWords.toSet(), hasLength(7776));
  });

  test('i profili predefiniti sono validi e generano la lunghezza attesa', () {
    for (final MapEntry(:key, :value) in generatorProfiles.entries) {
      expect(value.isValid, isTrue, reason: key);
      expect(generateSecret(value, random: random), isNotEmpty, reason: key);
    }
    expect(
      generateSecret(generatorProfiles['Simple12']!, random: random),
      hasLength(12),
    );
    expect(
      generateSecret(generatorProfiles['Password64']!, random: random),
      hasLength(64),
    );
  });

  test('usa solo i caratteri dei gruppi scelti', () {
    const options = GeneratorOptions(
      charset: CharsetOptions(length: 64, groups: {CharGroup.digits}),
    );
    expect(
      generateSecret(options, random: random),
      matches(RegExp(r'^\d{64}$')),
    );
  });

  test('almeno uno per gruppo: ogni gruppo compare sempre', () {
    const options = GeneratorOptions(
      charset: CharsetOptions(
        length: 4,
        groups: {
          CharGroup.upperCase,
          CharGroup.lowerCase,
          CharGroup.digits,
          CharGroup.brackets,
        },
        atLeastOneFromEachGroup: true,
      ),
    );
    for (var i = 0; i < 300; i++) {
      final value = generateSecret(options, random: random);
      expect(value, matches(RegExp(r'[A-Z]')));
      expect(value, matches(RegExp(r'[a-z]')));
      expect(value, matches(RegExp(r'\d')));
      expect(value, matches(RegExp(r'[\[\]{}()<>]')));
    }
  });

  test('esclude i caratteri simili', () {
    const options = GeneratorOptions(
      charset: CharsetOptions(
        length: 64,
        groups: {CharGroup.upperCase, CharGroup.lowerCase, CharGroup.digits},
        excludeLookAlike: true,
      ),
    );
    final value = generateSecret(options, random: random);
    for (final c in lookAlikeChars.split('')) {
      expect(value.contains(c), isFalse, reason: c);
    }
  });

  test('passphrase: numero di parole, separatore e maiuscole', () {
    const base = PassphraseOptions(wordCount: 5, separator: '-');
    final lower = generateSecret(
      const GeneratorOptions(passphrase: base),
      random: random,
    );
    final words = lower.split('-');
    expect(words, hasLength(5));
    expect(words.every(passphraseWords.contains), isTrue);

    final upper = generateSecret(
      GeneratorOptions(passphrase: base.copyWith(wordCase: WordCase.uppercase)),
      random: random,
    );
    expect(upper, upper.toUpperCase());

    final pascal = generateSecret(
      GeneratorOptions(
        passphrase: base.copyWith(wordCase: WordCase.pascalCase, separator: ''),
      ),
      random: random,
    );
    expect(pascal, matches(RegExp(r'^([A-Z][a-z\-]*){5}$')));
  });

  test('passphrase seguita dai caratteri casuali (Passphrase5Plus)', () {
    final value = generateSecret(
      generatorProfiles['Passphrase5Plus']!,
      random: random,
    );
    final parts = value.split(' ');
    expect(parts, hasLength(6));
    expect(parts.last, hasLength(2));
    expect(parts.last, matches(RegExp(r'\d')));
  });

  test('opzioni non valide', () {
    expect(const GeneratorOptions().isValid, isFalse);
    const noChars = GeneratorOptions(charset: CharsetOptions(length: 8));
    expect(noChars.isValid, isFalse);
    expect(
      () => generateSecret(noChars),
      throwsA(isA<InvalidGeneratorOptions>()),
    );
    expect(generationEntropyBits(noChars), 0);
  });

  test('entropia: gruppi senza caratteri simili e caratteri obbligatori', () {
    double log2(num x) => log(x) / ln2;
    // Senza Il1|8B6GO0: 22 maiuscole, 25 minuscole, 6 cifre.
    final expected = log2(22) + log2(25) + log2(6) + 9 * log2(53);
    expect(
      generationEntropyBits(generatorProfiles['Simple12']!),
      closeTo(expected, 1e-9),
    );
    expect(
      generationEntropyBits(generatorProfiles['Passphrase7']!),
      closeTo(7 * log2(7776), 1e-9),
    );
  });

  test(
    'ogni gruppo è obbligatorio anche con la vecchia opzione disattivata',
    () {
      const options = GeneratorOptions(
        charset: CharsetOptions(
          length: 3,
          groups: {CharGroup.upperCase, CharGroup.lowerCase, CharGroup.digits},
          atLeastOneFromEachGroup: false,
        ),
      );
      for (var i = 0; i < 100; i++) {
        final value = generateSecret(options, random: random);
        expect(value, hasLength(3));
        expect(value, matches(RegExp(r'[A-Z]')));
        expect(value, matches(RegExp(r'[a-z]')));
        expect(value, matches(RegExp(r'[0-9]')));
      }
    },
  );

  test(
    'lunghezza insufficiente rifiutata, normalizzazione al minimo dinamico',
    () {
      const charset = CharsetOptions(
        length: 1,
        groups: {CharGroup.upperCase, CharGroup.lowerCase, CharGroup.digits},
        requiredCharacters: r'!@#$_',
      );
      expect(charset.minimumLength, 8);
      expect(GeneratorOptions(charset: charset).isValid, isFalse);
      expect(
        () => generateSecret(GeneratorOptions(charset: charset)),
        throwsA(isA<InvalidGeneratorOptions>()),
      );
      expect(charset.normalized.length, 8);
      expect(
        generateSecret(
          GeneratorOptions(charset: charset.normalized),
          random: random,
        ),
        hasLength(8),
      );
    },
  );

  test(
    'caratteri espliciti sempre inclusi, anche esterni ai gruppi e simili',
    () {
      const options = GeneratorOptions(
        charset: CharsetOptions(
          length: 6,
          groups: {CharGroup.digits},
          requiredCharacters: 'I1!I1!',
          excludeLookAlike: true,
        ),
      );
      expect(options.charset.minimumLength, 4);
      for (var i = 0; i < 100; i++) {
        final value = generateSecret(options, random: random);
        expect(value, hasLength(6));
        for (final required in ['I', '1', '!']) {
          expect(value, contains(required));
        }
        expect(value, isNot(contains('0')));
      }
    },
  );

  test('caratteri obbligatori Unicode non separati e duplicati eliminati', () {
    const family = '👨‍👩‍👧‍👦';
    final charset = const CharsetOptions(
      length: 1,
      requiredCharacters: '😀😀éé👨‍👩‍👧‍👦👨‍👩‍👧‍👦',
    ).normalized;
    expect(charset.distinctRequiredCharacters, ['😀', 'é', family]);
    expect(charset.length, 3);
    final value = generateSecret(
      GeneratorOptions(charset: charset),
      random: random,
    );
    expect(value, contains('😀'));
    expect(value, contains('é'));
    expect(value, contains(family));
    expect(
      GeneratorOptions.fromJson(GeneratorOptions(charset: charset).toJson())
          .charset,
      charset,
    );
  });

  test(
    'solo caratteri obbligatori: minimo, riempimento e nessun bit inventato',
    () {
      const options = GeneratorOptions(
        charset: CharsetOptions(length: 5, requiredCharacters: r'!@#$_'),
      );
      expect(options.isValid, isTrue);
      final value = generateSecret(options, random: random);
      expect(value, hasLength(5));
      expect(value.split('').toSet(), {'!', '@', '#', r'$', '_'});
      expect(generationEntropyBits(options), 0);
      expect(
        generateSecret(
          options.copyWith(charset: options.charset.copyWith(length: 12)),
          random: random,
        ),
        hasLength(12),
      );
    },
  );

  test('caratteri espliciti non aggiungono entropia alle estrazioni', () {
    const options = GeneratorOptions(
      charset: CharsetOptions(
        length: 6,
        groups: {CharGroup.digits},
        requiredCharacters: '!@',
      ),
    );
    expect(generationEntropyBits(options), closeTo(4 * log(10) / ln2, 1e-9));
  });

  test(
    'vecchi profili migrati: parentesi in speciali e gruppi singoli espliciti',
    () {
      final loaded = CharsetOptions.fromJson({
        'length': 1,
        'groups': ['brackets', 'minus', 'underline', 'space'],
        'atLeastOneFromEachGroup': false,
      });
      expect(loaded.groups, {CharGroup.specials});
      expect(loaded.requiredCharacters, '-_ ');
      expect(loaded.minimumLength, 4);
      expect(loaded.length, 4);
      expect(loaded.atLeastOneFromEachGroup, isTrue);
      for (final bracket in '[]{}()<>'.split('')) {
        expect(CharGroup.specials.chars, contains(bracket));
      }
    },
  );

  test('caratteri obbligatori limitati a un insieme gestibile', () {
    final charset = CharsetOptions(
      length: 1,
      requiredCharacters: String.fromCharCodes(
        List.generate(300, (index) => 0x400 + index),
      ),
    ).normalized;
    expect(
      charset.distinctRequiredCharacters,
      hasLength(CharsetOptions.maxRequiredCharacters),
    );
    expect(charset.length, CharsetOptions.maxRequiredCharacters);
  });

  test('controlli non stampabili scartati dai caratteri obbligatori', () {
    expect(normalizeRequiredCharacters('a\n\t\u0000aa😀😀'), 'a😀');
  });

  test(
    'lunghezze troppo grandi limitate e campo opzionale malformato ignorato',
    () {
      final loaded = CharsetOptions.fromJson({
        'length': 999,
        'groups': ['digits'],
        'requiredCharacters': 42,
      });
      expect(loaded.length, CharsetOptions.maxLength);
      expect(loaded.requiredCharacters, isEmpty);
      expect(
        generateSecret(GeneratorOptions(charset: loaded), random: random),
        hasLength(CharsetOptions.maxLength),
      );
    },
  );

  test('speciali standard includono parentesi, trattino e underscore', () {
    for (final char in '[]{}()<>-_'.split('')) {
      expect(CharGroup.specials.chars, contains(char));
    }
    expect(CharsetOptions.maxLength, 64);
    final charset = CharsetOptions(
      length: 999,
      groups: {
        CharGroup.upperCase,
        CharGroup.lowerCase,
        CharGroup.digits,
        CharGroup.specials,
        CharGroup.specialsExtended,
      },
      requiredCharacters: String.fromCharCodes(
        List.generate(100, (index) => 0x400 + index),
      ),
    ).normalized;
    expect(charset.minimumLength, 64);
    expect(charset.length, 64);
    expect(GeneratorOptions(charset: charset).isValid, isTrue);
  });

  test('opzioni salvate e rilette in JSON', () {
    for (final options in generatorProfiles.values) {
      expect(GeneratorOptions.fromJson(options.toJson()), options);
    }
    expect(GeneratorOptions.fromJson(const {}), const GeneratorOptions());
  });
}
