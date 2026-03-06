import 'package:flutter/material.dart';
import 'package:design_system/design_system.dart';
// The headers barrel is empty, so import section_header directly
import 'package:design_system/app_components/headers/section_header.dart';
import 'showcase_helper.dart';

class HeadersShowcase extends StatelessWidget {
  const HeadersShowcase({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // ── Basic ──
        WidgetExample(
          title: 'Basic Section Header',
          preview: const SectionHeader(
            title: 'Team Members',
          ),
          code: '''SectionHeader(
  title: 'Team Members',
)''',
        ),

        // ── With Subtitle ──
        WidgetExample(
          title: 'With Subtitle',
          preview: const SectionHeader(
            title: 'Billing',
            subtitle: 'Manage your billing information and invoices.',
          ),
          code: '''SectionHeader(
  title: 'Billing',
  subtitle: 'Manage your billing information and invoices.',
)''',
        ),

        // ── With Divider ──
        WidgetExample(
          title: 'With Divider',
          preview: const SectionHeader(
            title: 'Notifications',
            subtitle: 'Configure how you receive alerts.',
            showDivider: true,
          ),
          code: '''SectionHeader(
  title: 'Notifications',
  subtitle: 'Configure how you receive alerts.',
  showDivider: true,
)''',
        ),

        // ── With Actions ──
        WidgetExample(
          title: 'With Actions',
          preview: SectionHeader(
            title: 'Projects',
            subtitle: 'All your active projects.',
            showDivider: true,
            actions: [
              SecondaryButton.sm(
                child: const Text('Export'),
                onPressed: () {},
              ),
              PrimaryButton.sm(
                child: const Text('New Project'),
                onPressed: () {},
              ),
            ],
          ),
          code: '''SectionHeader(
  title: 'Projects',
  subtitle: 'All your active projects.',
  showDivider: true,
  actions: [
    SecondaryButton.sm(
      child: Text('Export'),
      onPressed: () {},
    ),
    PrimaryButton.sm(
      child: Text('New Project'),
      onPressed: () {},
    ),
  ],
)''',
        ),

        // ── With Trailing ──
        WidgetExample(
          title: 'With Trailing Widget',
          preview: SectionHeader(
            title: 'API Keys',
            subtitle: 'Manage your API access tokens.',
            showDivider: true,
            trailing: Label(
              type: LabelType.success,
              child: const Text('3 active'),
            ),
          ),
          code: '''SectionHeader(
  title: 'API Keys',
  subtitle: 'Manage your API access tokens.',
  showDivider: true,
  trailing: Label(
    child: Text('3 active'),
    type: LabelType.success,
  ),
)''',
        ),

        // ── Without Help Icon ──
        WidgetExample(
          title: 'Without Help Icon',
          preview: const SectionHeader(
            title: 'Settings',
            subtitle: 'General application settings.',
            showHelpIcon: false,
            showDivider: true,
          ),
          code: '''SectionHeader(
  title: 'Settings',
  subtitle: 'General application settings.',
  showHelpIcon: false,
  showDivider: true,
)''',
        ),

        // ── Full Featured ──
        WidgetExample(
          title: 'Full Featured',
          preview: SectionHeader(
            title: 'Integrations',
            subtitle: 'Connect third-party services.',
            showDivider: true,
            showHelpIcon: true,
            trailing: Label(
              type: LabelType.warning,
              child: const Text('Beta'),
            ),
            actions: [
              SecondaryButton.sm(
                child: const Text('Add'),
                onPressed: () {},
              ),
            ],
          ),
          code: '''SectionHeader(
  title: 'Integrations',
  subtitle: 'Connect third-party services.',
  showDivider: true,
  showHelpIcon: true,
  trailing: Label(child: Text('Beta'), type: LabelType.warning),
  actions: [
    SecondaryButton.sm(child: Text('Add'), onPressed: () {}),
  ],
)''',
        ),
      ],
    );
  }
}
