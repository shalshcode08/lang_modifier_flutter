import 'package:example_app/l10n/l10n.dart';
import 'package:example_app/l10n/locale_controller.dart';
import 'package:flutter/material.dart';

/// A row showing the current app language. Tapping it opens the picker.
class LanguagePickerTile extends StatelessWidget {
  const LanguagePickerTile({super.key});

  @override
  Widget build(BuildContext context) {
    final currentCode = Localizations.localeOf(context).languageCode;

    return ListTile(
      contentPadding: EdgeInsets.zero,
      leading: const Icon(Icons.language),
      title: Text(context.l10n.commonAppLanguage),
      subtitle: Text(supportedLanguages[currentCode] ?? currentCode),
      trailing: const Icon(Icons.chevron_right),
      onTap: () => showLanguagePicker(context),
    );
  }
}

/// Opens a bottom sheet listing [supportedLanguages]. Picking one switches
/// the app language and closes the sheet.
Future<void> showLanguagePicker(BuildContext context) {
  return showModalBottomSheet<void>(
    context: context,
    builder: (_) => const _LanguagePickerSheet(),
  );
}

class _LanguagePickerSheet extends StatelessWidget {
  const _LanguagePickerSheet();

  @override
  Widget build(BuildContext context) {
    final currentCode = Localizations.localeOf(context).languageCode;

    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Text(
                context.l10n.commonChooseLanguage,
                style: Theme.of(context).textTheme.titleMedium,
              ),
            ),
            const SizedBox(height: 8),
            RadioGroup<String>(
              groupValue: currentCode,
              onChanged: (code) {
                if (code == null) return;
                setAppLocale(code);
                Navigator.pop(context);
              },
              child: Column(
                children: [
                  for (final entry in supportedLanguages.entries)
                    RadioListTile<String>(
                      value: entry.key,
                      title: Text(entry.value),
                    ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
