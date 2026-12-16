import 'package:example_app/common/app_tab.dart';
import 'package:example_app/l10n/app_localizations.dart';
import 'package:example_app/l10n/l10n.dart';
import 'package:example_app/l10n/locale_controller.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<Locale>(
      valueListenable: appLocale,
      builder: (context, locale, _) {
        return MaterialApp(
          onGenerateTitle: (context) => context.l10n.appTitle,
          locale: locale,
          supportedLocales: AppLocalizations.supportedLocales,
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          theme: ThemeData(
            colorScheme: .fromSeed(seedColor: Colors.blueAccent),
          ),
          home: const AppTab(),
        );
      },
    );
  }
}
