import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:flutter/widgets.dart';
import 'package:mars_launcher/l10n/l10n.dart';
import 'package:mars_launcher/main.dart' show resolveLocale;

/// Every translation must keep the English placeholders and the one
/// `[highlight]` pair of the onboarding texts, or the UI shows raw markup.
void main() {
  final dir = Directory('lib/l10n');
  final en = _readArb(File('${dir.path}/app_en.arb'));
  final keys = en.keys.where((k) => !k.startsWith('@')).toList();
  final placeholder = RegExp(r'\{(\w+)\}');

  Set<String> placeholdersOf(String s) =>
      placeholder.allMatches(s).map((m) => m.group(1)!).toSet();

  final translations = dir
      .listSync()
      .whereType<File>()
      .where((f) => f.path.endsWith('.arb') && !f.path.endsWith('app_en.arb'));

  for (final file in translations) {
    final arb = _readArb(file);
    final name = file.uri.pathSegments.last;

    test('$name has every key with intact placeholders and brackets', () {
      for (final key in keys) {
        final source = en[key] as String;
        final text = arb[key];
        expect(text, isA<String>(), reason: '$name: $key missing');
        text as String;
        expect(text.trim(), isNotEmpty, reason: '$name: $key empty');
        expect(placeholdersOf(text), placeholdersOf(source),
            reason: '$name: $key placeholders');
        expect('['.allMatches(text).length, '['.allMatches(source).length,
            reason: '$name: $key brackets');
        expect(']'.allMatches(text).length, ']'.allMatches(source).length,
            reason: '$name: $key brackets');
      }
    });
  }

  test('resolveLocale maps devices to the shipped languages', () {
    const supported = [
      Locale('en'),
      Locale('de'),
      Locale('zh'),
      Locale.fromSubtags(languageCode: 'zh', scriptCode: 'Hant'),
    ];
    const hant = Locale.fromSubtags(languageCode: 'zh', scriptCode: 'Hant');
    expect(resolveLocale(const Locale('de', 'AT'), supported), const Locale('de'));
    expect(resolveLocale(const Locale('zh', 'TW'), supported), hant);
    expect(resolveLocale(const Locale('zh', 'HK'), supported), hant);
    expect(
        resolveLocale(
            const Locale.fromSubtags(languageCode: 'zh', scriptCode: 'Hant', countryCode: 'TW'),
            supported),
        hant);
    expect(resolveLocale(const Locale('zh', 'CN'), supported), const Locale('zh'));
    expect(resolveLocale(const Locale('ar'), supported), const Locale('en'));
    expect(resolveLocale(null, supported), const Locale('en'));
  });

  test('splitHighlight finds the bracketed phrase', () {
    expect(splitHighlight('[Hold a slot] to set an app.'),
        ('', 'Hold a slot', ' to set an app.'));
    expect(splitHighlight('no brackets'), isNull);
    expect(stripHighlight('a [b] c'), 'a b c');
  });
}

Map<String, dynamic> _readArb(File f) =>
    jsonDecode(f.readAsStringSync()) as Map<String, dynamic>;
