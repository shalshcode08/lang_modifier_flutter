import 'package:example_app/widgets/simple_card_text.dart';
import 'package:flutter/material.dart';

class CardWithCta extends StatelessWidget {
  const CardWithCta({
    super.key,
    required this.title,
    required this.subtitle,
    required this.primaryLabel,
    required this.secondaryLabel,
    this.onPrimaryPressed,
    this.onSecondaryPressed,
  });

  final String title;
  final String subtitle;
  final String primaryLabel;
  final String secondaryLabel;
  final VoidCallback? onPrimaryPressed;
  final VoidCallback? onSecondaryPressed;

  @override
  Widget build(BuildContext context) {
    return SimpleCardText(
      title: title,
      subtitle: subtitle,
      child: Row(
        children: [
          Expanded(
            child: FilledButton(
              onPressed: onPrimaryPressed,
              child: Text(primaryLabel),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: OutlinedButton(
              onPressed: onSecondaryPressed,
              child: Text(secondaryLabel),
            ),
          ),
        ],
      ),
    );
  }
}
