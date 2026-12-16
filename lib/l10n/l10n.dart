import 'package:example_app/l10n/app_localizations.dart';
import 'package:flutter/widgets.dart';

/// Short access to translated strings: `context.l10n.homeTitle`.
///
/// Widgets that read strings this way rebuild automatically when the app
/// locale changes.
extension L10nX on BuildContext {
  AppLocalizations get l10n => AppLocalizations.of(this);
}
