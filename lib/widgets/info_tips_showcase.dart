import 'package:flutter/material.dart';
import 'package:design_system/design_system.dart';
import 'showcase_helper.dart';

class InfoTipsShowcase extends StatelessWidget {
  const InfoTipsShowcase({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        WidgetExample(
          title: 'InfoTip with Label, Message & Child',
          preview: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              InfoTip(
                label: const Text('Pro Tip'),
                message: const Text(
                  'You can combine multiple components from the design system to build complex UIs quickly.',
                ),
              ),
              const SizedBox(height: AppSpacing.xl),
              InfoTip(
                label: const Text('Important'),
                message: const Text(
                  'Make sure to wrap your app with AppTheme.light for proper theming.',
                ),
                child: PrimaryButton.sm(
                  onPressed: () {},
                  child: const Text('Learn More'),
                ),
              ),
            ],
          ),
          code: '''InfoTip(
  label: const Text('Pro Tip'),
  message: const Text(
    'You can combine multiple components to build complex UIs.',
  ),
)

InfoTip(
  label: const Text('Important'),
  message: const Text('Use AppTheme.light for theming.'),
  child: PrimaryButton.sm(
    onPressed: () {},
    child: const Text('Learn More'),
  ),
)''',
        ),
      ],
    );
  }
}
