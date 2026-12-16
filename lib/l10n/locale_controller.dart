import 'package:flutter/widgets.dart';

/// Languages the user can pick, keyed by language code.
///
/// Names are written in their own script so they are recognisable whatever
/// the current app language is, and are never translated.
const Map<String, String> supportedLanguages = {
  'en': 'English',
  'hi': 'हिन्दी',
};

/// The current app UI language. `MyApp` listens to this and rebuilds.
///
/// Kept in memory only: the app always starts in English.
final ValueNotifier<Locale> appLocale = ValueNotifier(const Locale('en'));

/// Switches the app UI language.
///
/// Later this is where the choice gets saved to the backend.
void setAppLocale(String languageCode) {
  appLocale.value = Locale(languageCode);
}
