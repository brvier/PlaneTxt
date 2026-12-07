import 'dart:ui' show PlatformDispatcher;

import 'package:flutter/widgets.dart';
import 'package:intl/intl.dart';
import 'package:planetxt/l10n/app_localizations.dart';

export 'package:planetxt/l10n/app_localizations.dart';

extension L10nContext on BuildContext {
  /// The app's strings in the language of the app, or in English where no
  /// localizations are set up, such as a widget pumped alone in a test.
  AppLocalizations get l10n =>
      AppLocalizations.of(this) ?? lookupAppLocalizations(const Locale('en'));
}

/// The app's strings in the device's language, for code that has no
/// [BuildContext]: notifications, the home screen widget.
AppLocalizations get deviceL10n => lookupAppLocalizations(
    basicLocaleListResolution(PlatformDispatcher.instance.locales,
        AppLocalizations.supportedLocales));

extension DateLocale on AppLocalizations {
  /// The locale to format a date shown to the user with: the app's language
  /// once its day and month names are loaded, which MaterialApp does, and
  /// the default English before that, as in a test or a background task.
  /// Never for a date in a file name or in a file.
  String? get dateLocale {
    try {
      return DateFormat.localeExists(localeName) ? localeName : null;
    } on Exception {
      // intl throws a LocaleDataException, which it does not export, when
      // no names are loaded at all.
      return null;
    }
  }
}
