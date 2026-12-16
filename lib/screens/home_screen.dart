import 'package:example_app/l10n/l10n.dart';
import 'package:example_app/widgets/card_with_cta.dart';
import 'package:example_app/widgets/simple_card_text.dart';
import 'package:flutter/material.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final l10n = context.l10n;

    return Scaffold(
      appBar: AppBar(title: Text(l10n.homeTitle)),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            Text(
              l10n.homeHeading,
              style: textTheme.headlineSmall?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),
            Text(l10n.homeIntro, style: textTheme.bodyMedium),
            const SizedBox(height: 24),
            SimpleCardText(
              title: l10n.homeSimpleCardTitle,
              subtitle: l10n.homeSimpleCardSubtitle,
            ),
            const SizedBox(height: 16),
            CardWithCta(
              title: l10n.homeActionCardTitle,
              subtitle: l10n.homeActionCardSubtitle,
              primaryLabel: l10n.commonContinue,
              secondaryLabel: l10n.commonCancel,
              onPrimaryPressed: () {},
              onSecondaryPressed: () {},
            ),
          ],
        ),
      ),
    );
  }
}
