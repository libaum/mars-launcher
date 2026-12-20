import 'package:flutter/widgets.dart';
import 'package:mars_launcher/l10n/app_localizations.dart';

export 'package:mars_launcher/l10n/app_localizations.dart';

extension L10nContext on BuildContext {
  AppLocalizations get l10n => AppLocalizations.of(this);
}

/// The strings of the language the app currently shows, for code without a
/// [BuildContext] (toasts from managers). Updated by `MarsLauncher`'s builder.
AppLocalizations currentL10n = lookupAppLocalizations(const Locale('en'));

/// Splits [text] at the first `[…]` pair: (before, highlighted, after).
/// Returns null when the translation has no (or a broken) bracket pair, so the
/// caller can show the text plain instead of mangling it.
(String, String, String)? splitHighlight(String text) {
  final start = text.indexOf('[');
  final end = text.indexOf(']', start + 1);
  if (start < 0 || end < 0) return null;
  return (
    text.substring(0, start),
    text.substring(start + 1, end),
    text.substring(end + 1),
  );
}

/// [text] without its highlight brackets.
String stripHighlight(String text) => text.replaceAll('[', '').replaceAll(']', '');
