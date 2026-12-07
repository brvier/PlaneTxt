import 'dart:convert';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:intl/intl.dart';
import 'package:planetxt/l10n/l10n.dart';

/// The messages of an ARB file, without its `@` metadata.
Map<String, dynamic> _arb(String path) =>
    jsonDecode(File(path).readAsStringSync()) as Map<String, dynamic>;

void main() {
  final english = _arb('lib/l10n/app_en.arb');
  final translations = Directory('lib/l10n')
      .listSync()
      .whereType<File>()
      .where((f) => f.path.endsWith('.arb') && !f.path.endsWith('app_en.arb'))
      .toList();

  test('French translates every text', () {
    final french = _arb('lib/l10n/app_fr.arb');
    final missing = english.keys
        .where((k) => !k.startsWith('@') && (french[k] as String?) == null)
        .toList();
    expect(missing, isEmpty);
  });

  for (final file in translations) {
    final name = file.uri.pathSegments.last;

    test('$name only has texts of app_en.arb, with their placeholders', () {
      final translated = _arb(file.path);
      for (final entry in translated.entries) {
        if (entry.key.startsWith('@')) continue;
        expect(english.containsKey(entry.key), isTrue,
            reason: '${entry.key} is not in app_en.arb');
        final value = entry.value as String;
        expect(value.trim(), isNotEmpty, reason: '${entry.key} is empty');

        // A placeholder the English text shows must be in the translation,
        // or its value would be lost.
        final meta = english['@${entry.key}'] as Map<String, dynamic>?;
        final placeholders =
            (meta?['placeholders'] as Map<String, dynamic>?)?.keys ?? const [];
        final source = english[entry.key] as String;
        bool shows(String text, String p) =>
            text.contains('{$p}') || text.contains('{$p,');
        for (final p in placeholders.where((p) => shows(source, p))) {
          expect(shows(value, p), isTrue,
              reason: '${entry.key} in $name lost {$p}');
        }
      }
    });
  }

  testWidgets('the texts follow the language of the app', (tester) async {
    late AppLocalizations l10n;
    await tester.pumpWidget(MaterialApp(
      locale: const Locale('fr'),
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      home: Builder(builder: (context) {
        l10n = context.l10n;
        return const SizedBox();
      }),
    ));

    expect(l10n.localeName, 'fr');
    expect(l10n.commonCancel, 'Annuler');
    // MaterialApp loaded the French day and month names.
    expect(l10n.dateLocale, 'fr');
  });

  testWidgets('without localizations, the texts are in English',
      (tester) async {
    late AppLocalizations l10n;
    await tester.pumpWidget(Builder(builder: (context) {
      l10n = context.l10n;
      return const SizedBox();
    }));

    expect(l10n.localeName, 'en');
    expect(l10n.commonCancel, 'Cancel');
    // Whether day and month names are loaded or not, dates are in English.
    expect(DateFormat('EEE d MMM', l10n.dateLocale).format(DateTime(2026, 10, 7)),
        'Wed 7 Oct');
  });
}
