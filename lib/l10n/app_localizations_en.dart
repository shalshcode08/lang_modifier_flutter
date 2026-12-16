// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'Flutter Demo';

  @override
  String get homeTitle => 'Home';

  @override
  String get profileTitle => 'Profile';

  @override
  String get homeHeading => 'This is a simple testing app';

  @override
  String get homeIntro =>
      'This app is a small playground for trying out ideas and testing features. It has a home screen and a profile screen, and you can switch between them using the navigation bar at the bottom. Nothing here is real yet, so feel free to explore.';

  @override
  String get homeSimpleCardTitle => 'Simple card';

  @override
  String get homeSimpleCardSubtitle =>
      'A rounded card with a solid border, a title and a subtitle.';

  @override
  String get homeActionCardTitle => 'Action card';

  @override
  String get homeActionCardSubtitle =>
      'The same card with a primary and a secondary button below.';

  @override
  String get commonContinue => 'Continue';

  @override
  String get commonCancel => 'Cancel';

  @override
  String get profileName => 'Name';

  @override
  String get commonAppLanguage => 'App language';

  @override
  String get commonChooseLanguage => 'Choose language';
}
