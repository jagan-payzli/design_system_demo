import 'package:flutter/material.dart';
import 'package:design_system/design_system.dart';
import 'showcase_helper.dart';

class LabelsShowcase extends StatelessWidget {
  const LabelsShowcase({super.key});

  // All non-pill, non-outline label types for the grid
  static const _basicTypes = [
    ('gray', LabelType.gray),
    ('brand', LabelType.brand),
    ('error', LabelType.error),
    ('warning', LabelType.warning),
    ('success', LabelType.success),
    ('grayBlue', LabelType.grayBlue),
    ('blueLight', LabelType.blueLight),
    ('blue', LabelType.blue),
    ('indigo', LabelType.indigo),
    ('purple', LabelType.purple),
    ('pink', LabelType.pink),
    ('orange', LabelType.orange),
    ('grayModern', LabelType.grayModern),
  ];

  static const _pillTypes = [
    ('grayPill', LabelType.grayPill),
    ('brandPill', LabelType.brandPill),
    ('errorPill', LabelType.errorPill),
    ('warningPill', LabelType.warningPill),
    ('successPill', LabelType.successPill),
    ('grayBluePill', LabelType.grayBluePill),
    ('blueLightPill', LabelType.blueLightPill),
    ('bluePill', LabelType.bluePill),
    ('indigoPill', LabelType.indigoPill),
    ('purplePill', LabelType.purplePill),
    ('pinkPill', LabelType.pinkPill),
    ('orangePill', LabelType.orangePill),
  ];

  static const _outlineTypes = [
    ('grayPillOutline', LabelType.grayPillOutline),
    ('brandPillOutline', LabelType.brandPillOutline),
    ('errorPillOutline', LabelType.errorPillOutline),
    ('warningPillOutline', LabelType.warningPillOutline),
    ('successPillOutline', LabelType.successPillOutline),
    ('grayBluePillOutline', LabelType.grayBluePillOutline),
    ('blueLightPillOutline', LabelType.blueLightPillOutline),
    ('bluePillOutline', LabelType.bluePillOutline),
    ('indigoPillOutline', LabelType.indigoPillOutline),
    ('purplePillOutline', LabelType.purplePillOutline),
    ('pinkPillOutline', LabelType.pinkPillOutline),
    ('orangePillOutline', LabelType.orangePillOutline),
  ];

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SubSectionTitle('Basic Labels (Rounded Rectangle)'),
        WidgetExample(
          title: 'All Types × All Sizes',
          preview: _buildGrid(_basicTypes),
          code: '''Label(
  type: LabelType.brand,
  size: BadgeSize.md,
  child: const Text('Brand'),
)

Label.sm(
  type: LabelType.success,
  child: const Text('Success'),
)''',
        ),

        const SubSectionTitle('Pill Labels'),
        WidgetExample(
          title: 'All Pill Types × All Sizes',
          preview: _buildGrid(_pillTypes),
          code: '''Label(
  type: LabelType.brandPill,
  size: BadgeSize.md,
  child: const Text('Brand'),
)''',
        ),

        const SubSectionTitle('Outline Pill Labels'),
        WidgetExample(
          title: 'All Outline Types × All Sizes',
          preview: _buildGrid(_outlineTypes),
          code: '''Label(
  type: LabelType.brandPillOutline,
  size: BadgeSize.md,
  child: const Text('Brand'),
)''',
        ),

        const SubSectionTitle('Labels with Leading & Trailing'),
        WidgetExample(
          title: 'With Icons',
          preview: SizeVariantRow(
            children: [
              Label.md(
                type: LabelType.brand,
                leading: AppIcon(AppIcons.star(), size: 12),
                child: const Text('Featured'),
              ),
              Label.md(
                type: LabelType.success,
                leading: AppIcon(AppIcons.check(), size: 12),
                child: const Text('Verified'),
              ),
              Label.md(
                type: LabelType.error,
                leading: AppIcon(AppIcons.warning(), size: 12),
                child: const Text('Error'),
              ),
              Label.md(
                type: LabelType.warningPill,
                trailing: AppIcon(AppIcons.x(), size: 12),
                child: const Text('Dismissible'),
              ),
            ],
          ),
          code: '''Label.md(
  type: LabelType.success,
  leading: AppIcon(AppIcons.check(), size: 12),
  child: const Text('Verified'),
)

Label.md(
  type: LabelType.warningPill,
  trailing: AppIcon(AppIcons.x(), size: 12),
  child: const Text('Dismissible'),
)''',
        ),
      ],
    );
  }

  Widget _buildGrid(List<(String, LabelType)> types) {
    const sizes = [
      ('xs', BadgeSize.xs),
      ('sm', BadgeSize.sm),
      ('md', BadgeSize.md),
      ('lg', BadgeSize.lg),
    ];

    return Column(
      children: types.map((typeEntry) {
        final (name, type) = typeEntry;
        return Padding(
          padding: const EdgeInsets.only(bottom: AppSpacing.md),
          child: Wrap(
            crossAxisAlignment: WrapCrossAlignment.center,
            spacing: AppSpacing.md,
            runSpacing: AppSpacing.sm,
            children: [
              SizedBox(
                width: 140,
                child: Text(name, style: const TextStyle(fontSize: 12)),
              ),
              ...sizes.map((sizeEntry) {
                final (_, size) = sizeEntry;
                return Label(
                  type: type,
                  size: size,
                  child: Text(name.length > 8
                      ? name.substring(0, 8)
                      : name),
                );
              }),
            ],
          ),
        );
      }).toList(),
    );
  }
}
