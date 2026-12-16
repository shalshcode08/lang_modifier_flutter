import 'package:example_app/common/language_picker.dart';
import 'package:example_app/l10n/l10n.dart';
import 'package:flutter/material.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  static const String name = 'test';

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final l10n = context.l10n;

    return Scaffold(
      appBar: AppBar(title: Text(l10n.profileTitle)),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            Text(l10n.profileName, style: textTheme.labelLarge),
            const SizedBox(height: 4),
            Text(name, style: textTheme.titleLarge),
            const SizedBox(height: 16),
            const LanguagePickerTile(),
          ],
        ),
      ),
    );
  }
}
