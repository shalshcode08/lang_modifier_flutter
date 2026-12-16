import 'package:example_app/widgets/card_with_cta.dart';
import 'package:example_app/widgets/simple_card_text.dart';
import 'package:flutter/material.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(title: const Text('Home')),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            Text(
              'This is a simple testing app',
              style: textTheme.headlineSmall?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              'This app is a small playground for trying out ideas and '
              'testing features. It has a home screen and a profile screen, '
              'and you can switch between them using the navigation bar at '
              'the bottom. Nothing here is real yet, so feel free to explore.',
              style: textTheme.bodyMedium,
            ),
            const SizedBox(height: 24),
            const SimpleCardText(
              title: 'Simple card',
              subtitle:
                  'A rounded card with a solid border, a title and a '
                  'subtitle.',
            ),
            const SizedBox(height: 16),
            CardWithCta(
              title: 'Action card',
              subtitle:
                  'The same card with a primary and a secondary '
                  'button below.',
              primaryLabel: 'Continue',
              secondaryLabel: 'Cancel',
              onPrimaryPressed: () {},
              onSecondaryPressed: () {},
            ),
          ],
        ),
      ),
    );
  }
}
