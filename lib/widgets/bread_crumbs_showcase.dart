import 'package:flutter/material.dart';
import 'package:design_system/design_system.dart';
import 'showcase_helper.dart';

class BreadCrumbsShowcase extends StatelessWidget {
  const BreadCrumbsShowcase({super.key});

  List<BreadCrumbItem> get _sampleItems => [
        BreadCrumbItem(title: 'Home', onPressed: () {}),
        BreadCrumbItem(title: 'Settings', onPressed: () {}),
        BreadCrumbItem(title: 'Profile'),
      ];

  List<BreadCrumbItem> get _iconItems => [
        BreadCrumbItem(
          title: 'Dashboard',
          icon: AppIcon(AppIcons.house(), size: 16),
          onPressed: () {},
        ),
        BreadCrumbItem(
          title: 'Projects',
          icon: AppIcon(AppIcons.folder(), size: 16),
          onPressed: () {},
        ),
        BreadCrumbItem(
          title: 'Design System',
          icon: AppIcon(AppIcons.paintBrush(), size: 16),
        ),
      ];

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // ── Text – Chevron ──
        WidgetExample(
          title: 'Text / Chevron divider',
          preview: BreadCrumbs(
            type: BreadCrumbsType.text,
            divider: BreadCrumbsDivider.chevron,
            items: _sampleItems,
          ),
          code: '''BreadCrumbs(
  type: BreadCrumbsType.text,
  divider: BreadCrumbsDivider.chevron,
  items: [
    BreadCrumbItem(title: 'Home', onPressed: () {}),
    BreadCrumbItem(title: 'Settings', onPressed: () {}),
    BreadCrumbItem(title: 'Profile'),
  ],
)''',
        ),

        // ── Text – Slash ──
        WidgetExample(
          title: 'Text / Slash divider',
          preview: BreadCrumbs(
            type: BreadCrumbsType.text,
            divider: BreadCrumbsDivider.slash,
            items: _sampleItems,
          ),
          code: '''BreadCrumbs(
  type: BreadCrumbsType.text,
  divider: BreadCrumbsDivider.slash,
  items: items,
)''',
        ),

        // ── Text With Line ──
        WidgetExample(
          title: 'Text With Line / Chevron',
          preview: BreadCrumbs(
            type: BreadCrumbsType.textWithLine,
            divider: BreadCrumbsDivider.chevron,
            items: _sampleItems,
          ),
          code: '''BreadCrumbs(
  type: BreadCrumbsType.textWithLine,
  divider: BreadCrumbsDivider.chevron,
  items: items,
)''',
        ),

        // ── Button Brand ──
        WidgetExample(
          title: 'Button Brand / Chevron',
          preview: BreadCrumbs(
            type: BreadCrumbsType.buttonBrand,
            divider: BreadCrumbsDivider.chevron,
            items: _sampleItems,
          ),
          code: '''BreadCrumbs(
  type: BreadCrumbsType.buttonBrand,
  divider: BreadCrumbsDivider.chevron,
  items: items,
)''',
        ),

        // ── Button Gray ──
        WidgetExample(
          title: 'Button Gray / Slash',
          preview: BreadCrumbs(
            type: BreadCrumbsType.buttonGray,
            divider: BreadCrumbsDivider.slash,
            items: _sampleItems,
          ),
          code: '''BreadCrumbs(
  type: BreadCrumbsType.buttonGray,
  divider: BreadCrumbsDivider.slash,
  items: items,
)''',
        ),

        // ── With Icons ──
        const SubSectionTitle('With Icons'),
        WidgetExample(
          title: 'Text + Icons + Chevron',
          preview: BreadCrumbs(
            type: BreadCrumbsType.text,
            divider: BreadCrumbsDivider.chevron,
            items: _iconItems,
          ),
          code: '''BreadCrumbs(
  type: BreadCrumbsType.text,
  divider: BreadCrumbsDivider.chevron,
  items: [
    BreadCrumbItem(
      title: 'Dashboard',
      icon: AppIcon(AppIcons.house(), size: 16),
      onPressed: () {},
    ),
    BreadCrumbItem(
      title: 'Projects',
      icon: AppIcon(AppIcons.folder(), size: 16),
      onPressed: () {},
    ),
    BreadCrumbItem(
      title: 'Design System',
      icon: AppIcon(AppIcons.paintBrush(), size: 16),
    ),
  ],
)''',
        ),

        WidgetExample(
          title: 'Button Brand + Icons + Slash',
          preview: BreadCrumbs(
            type: BreadCrumbsType.buttonBrand,
            divider: BreadCrumbsDivider.slash,
            items: _iconItems,
          ),
          code: '''BreadCrumbs(
  type: BreadCrumbsType.buttonBrand,
  divider: BreadCrumbsDivider.slash,
  items: iconItems,
)''',
        ),
      ],
    );
  }
}
