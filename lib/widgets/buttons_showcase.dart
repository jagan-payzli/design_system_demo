import 'package:flutter/material.dart';
import 'package:design_system/design_system.dart';
import 'showcase_helper.dart';

class ButtonsShowcase extends StatelessWidget {
  const ButtonsShowcase({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // ── Regular Buttons ──
        const SubSectionTitle('Primary Button'),
        _primaryButtonExamples(),

        const SubSectionTitle('Secondary Button'),
        _secondaryButtonExamples(),

        const SubSectionTitle('Secondary Color Button'),
        _secondaryColorButtonExamples(),

        const SubSectionTitle('Tertiary Button'),
        _tertiaryButtonExamples(),

        const SubSectionTitle('Tertiary Color Button'),
        _tertiaryColorButtonExamples(),

        const SubSectionTitle('Link Button'),
        _linkButtonExamples(),

        const SubSectionTitle('Link Color Button'),
        _linkColorButtonExamples(),

        // ── Destructive Buttons ──
        const SubSectionTitle('Primary Destructive Button'),
        _primaryDestructiveExamples(),

        const SubSectionTitle('Secondary Destructive Button'),
        _secondaryDestructiveExamples(),

        const SubSectionTitle('Tertiary Destructive Button'),
        _tertiaryDestructiveExamples(),

        const SubSectionTitle('Link Destructive Button'),
        _linkDestructiveExamples(),

        // ── Icon Buttons ──
        const SubSectionTitle('Primary Icon Button'),
        _primaryIconButtonExamples(),

        const SubSectionTitle('Secondary Icon Button'),
        _secondaryIconButtonExamples(),

        const SubSectionTitle('Secondary Color Icon Button'),
        _secondaryColorIconButtonExamples(),

        const SubSectionTitle('Tertiary Icon Button'),
        _tertiaryIconButtonExamples(),

        const SubSectionTitle('Tertiary Color Icon Button'),
        _tertiaryColorIconButtonExamples(),

        const SubSectionTitle('Primary Destructive Icon Button'),
        _primaryDestructiveIconButtonExamples(),

        const SubSectionTitle('Secondary Destructive Icon Button'),
        _secondaryDestructiveIconButtonExamples(),

        const SubSectionTitle('Tertiary Destructive Icon Button'),
        _tertiaryDestructiveIconButtonExamples(),
      ],
    );
  }

  // ── Primary Button ──

  Widget _primaryButtonExamples() {
    return Column(
      children: [
        WidgetExample(
          title: 'All Sizes',
          preview: SizeVariantRow(
            children: [
              LabelledVariant(
                label: 'xs',
                child: PrimaryButton.xs(
                  onPressed: () {},
                  child: const Text('Button'),
                ),
              ),
              LabelledVariant(
                label: 'sm',
                child: PrimaryButton.sm(
                  onPressed: () {},
                  child: const Text('Button'),
                ),
              ),
              LabelledVariant(
                label: 'md',
                child: PrimaryButton.md(
                  onPressed: () {},
                  child: const Text('Button'),
                ),
              ),
              LabelledVariant(
                label: 'lg',
                child: PrimaryButton.lg(
                  onPressed: () {},
                  child: const Text('Button'),
                ),
              ),
              LabelledVariant(
                label: 'xl',
                child: PrimaryButton.xl(
                  onPressed: () {},
                  child: const Text('Button'),
                ),
              ),
              LabelledVariant(
                label: 'xxl',
                child: PrimaryButton.xxl(
                  onPressed: () {},
                  child: const Text('Button'),
                ),
              ),
            ],
          ),
          code: '''PrimaryButton.sm(
  onPressed: () {},
  child: const Text('Button'),
)

PrimaryButton.lg(
  onPressed: () {},
  child: const Text('Button'),
)''',
        ),
        WidgetExample(
          title: 'With Leading & Trailing Icons',
          preview: SizeVariantRow(
            children: [
              PrimaryButton.md(
                onPressed: () {},
                leading: AppIcon(AppIcons.plus(), size: 20),
                child: const Text('Add Item'),
              ),
              PrimaryButton.md(
                onPressed: () {},
                trailing: AppIcon(AppIcons.arrowRight(), size: 20),
                child: const Text('Continue'),
              ),
              PrimaryButton.md(
                onPressed: () {},
                leading: AppIcon(AppIcons.plus(), size: 20),
                trailing: AppIcon(AppIcons.arrowRight(), size: 20),
                child: const Text('Both'),
              ),
            ],
          ),
          code: '''PrimaryButton.md(
  onPressed: () {},
  leading: AppIcon(AppIcons.plus(), size: 20),
  child: const Text('Add Item'),
)

PrimaryButton.md(
  onPressed: () {},
  trailing: AppIcon(AppIcons.arrowRight(), size: 20),
  child: const Text('Continue'),
)''',
        ),
        WidgetExample(
          title: 'Expanded & Disabled',
          preview: Column(
            children: [
              PrimaryButton.md(
                onPressed: () {},
                expands: true,
                child: const Text('Full Width Button'),
              ),
              const SizedBox(height: AppSpacing.lg),
              PrimaryButton.md(
                onPressed: null,
                expands: true,
                child: const Text('Disabled Button'),
              ),
            ],
          ),
          code: '''PrimaryButton.md(
  onPressed: () {},
  expands: true,
  child: const Text('Full Width Button'),
)

// Disabled — pass null to onPressed
PrimaryButton.md(
  onPressed: null,
  child: const Text('Disabled Button'),
)''',
        ),
      ],
    );
  }

  // ── Secondary Button ──

  Widget _secondaryButtonExamples() {
    return Column(
      children: [
        WidgetExample(
          title: 'All Sizes',
          preview: SizeVariantRow(
            children: [
              LabelledVariant(label: 'xs', child: SecondaryButton.xs(onPressed: () {}, child: const Text('Button'))),
              LabelledVariant(label: 'sm', child: SecondaryButton.sm(onPressed: () {}, child: const Text('Button'))),
              LabelledVariant(label: 'md', child: SecondaryButton.md(onPressed: () {}, child: const Text('Button'))),
              LabelledVariant(label: 'lg', child: SecondaryButton.lg(onPressed: () {}, child: const Text('Button'))),
              LabelledVariant(label: 'xl', child: SecondaryButton.xl(onPressed: () {}, child: const Text('Button'))),
              LabelledVariant(label: 'xxl', child: SecondaryButton.xxl(onPressed: () {}, child: const Text('Button'))),
            ],
          ),
          code: '''SecondaryButton.md(
  onPressed: () {},
  child: const Text('Button'),
)''',
        ),
        WidgetExample(
          title: 'With Icons & Disabled',
          preview: SizeVariantRow(
            children: [
              SecondaryButton.md(
                onPressed: () {},
                leading: AppIcon(AppIcons.plus(), size: 20),
                child: const Text('Add'),
              ),
              SecondaryButton.md(
                onPressed: () {},
                trailing: AppIcon(AppIcons.arrowRight(), size: 20),
                child: const Text('Next'),
              ),
              SecondaryButton.md(
                onPressed: null,
                child: const Text('Disabled'),
              ),
            ],
          ),
          code: '''SecondaryButton.md(
  onPressed: () {},
  leading: AppIcon(AppIcons.plus(), size: 20),
  child: const Text('Add'),
)''',
        ),
      ],
    );
  }

  // ── Secondary Color Button ──

  Widget _secondaryColorButtonExamples() {
    return Column(
      children: [
        WidgetExample(
          title: 'All Sizes',
          preview: SizeVariantRow(
            children: [
              LabelledVariant(label: 'xs', child: SecondaryColorButton.xs(onPressed: () {}, child: const Text('Button'))),
              LabelledVariant(label: 'sm', child: SecondaryColorButton.sm(onPressed: () {}, child: const Text('Button'))),
              LabelledVariant(label: 'md', child: SecondaryColorButton.md(onPressed: () {}, child: const Text('Button'))),
              LabelledVariant(label: 'lg', child: SecondaryColorButton.lg(onPressed: () {}, child: const Text('Button'))),
              LabelledVariant(label: 'xl', child: SecondaryColorButton.xl(onPressed: () {}, child: const Text('Button'))),
              LabelledVariant(label: 'xxl', child: SecondaryColorButton.xxl(onPressed: () {}, child: const Text('Button'))),
            ],
          ),
          code: '''SecondaryColorButton.md(
  onPressed: () {},
  child: const Text('Button'),
)''',
        ),
        WidgetExample(
          title: 'With Icons & Disabled',
          preview: SizeVariantRow(
            children: [
              SecondaryColorButton.md(
                onPressed: () {},
                leading: AppIcon(AppIcons.heart(), size: 20),
                child: const Text('Like'),
              ),
              SecondaryColorButton.md(
                onPressed: null,
                child: const Text('Disabled'),
              ),
            ],
          ),
          code: '''SecondaryColorButton.md(
  onPressed: () {},
  leading: AppIcon(AppIcons.heart(), size: 20),
  child: const Text('Like'),
)''',
        ),
      ],
    );
  }

  // ── Tertiary Button ──

  Widget _tertiaryButtonExamples() {
    return Column(
      children: [
        WidgetExample(
          title: 'All Sizes',
          preview: SizeVariantRow(
            children: [
              LabelledVariant(label: 'xs', child: TertiaryButton.xs(onPressed: () {}, child: const Text('Button'))),
              LabelledVariant(label: 'sm', child: TertiaryButton.sm(onPressed: () {}, child: const Text('Button'))),
              LabelledVariant(label: 'md', child: TertiaryButton.md(onPressed: () {}, child: const Text('Button'))),
              LabelledVariant(label: 'lg', child: TertiaryButton.lg(onPressed: () {}, child: const Text('Button'))),
              LabelledVariant(label: 'xl', child: TertiaryButton.xl(onPressed: () {}, child: const Text('Button'))),
              LabelledVariant(label: 'xxl', child: TertiaryButton.xxl(onPressed: () {}, child: const Text('Button'))),
            ],
          ),
          code: '''TertiaryButton.md(
  onPressed: () {},
  child: const Text('Button'),
)''',
        ),
        WidgetExample(
          title: 'With Icons & Disabled',
          preview: SizeVariantRow(
            children: [
              TertiaryButton.md(
                onPressed: () {},
                leading: AppIcon(AppIcons.funnel(), size: 20),
                child: const Text('Filter'),
              ),
              TertiaryButton.md(
                onPressed: null,
                child: const Text('Disabled'),
              ),
            ],
          ),
          code: '''TertiaryButton.md(
  onPressed: () {},
  leading: AppIcon(AppIcons.funnel(), size: 20),
  child: const Text('Filter'),
)''',
        ),
      ],
    );
  }

  // ── Tertiary Color Button ──

  Widget _tertiaryColorButtonExamples() {
    return Column(
      children: [
        WidgetExample(
          title: 'Sizes & States',
          preview: SizeVariantRow(
            children: [
              LabelledVariant(label: 'sm', child: TertiaryColorButton.sm(onPressed: () {}, child: const Text('Button'))),
              LabelledVariant(label: 'md', child: TertiaryColorButton.md(onPressed: () {}, child: const Text('Button'))),
              LabelledVariant(label: 'lg', child: TertiaryColorButton.lg(onPressed: () {}, child: const Text('Button'))),
              LabelledVariant(label: 'disabled', child: TertiaryColorButton.md(onPressed: null, child: const Text('Disabled'))),
            ],
          ),
          code: '''TertiaryColorButton.md(
  onPressed: () {},
  child: const Text('Button'),
)''',
        ),
      ],
    );
  }

  // ── Link Button ──

  Widget _linkButtonExamples() {
    return Column(
      children: [
        WidgetExample(
          title: 'Sizes & States',
          preview: SizeVariantRow(
            children: [
              LabelledVariant(label: 'sm', child: LinkButton.sm(onPressed: () {}, child: const Text('Link'))),
              LabelledVariant(label: 'md', child: LinkButton.md(onPressed: () {}, child: const Text('Link'))),
              LabelledVariant(label: 'lg', child: LinkButton.lg(onPressed: () {}, child: const Text('Link'))),
              LabelledVariant(label: 'disabled', child: LinkButton.md(onPressed: null, child: const Text('Disabled'))),
            ],
          ),
          code: '''LinkButton.md(
  onPressed: () {},
  child: const Text('Link'),
)''',
        ),
      ],
    );
  }

  // ── Link Color Button ──

  Widget _linkColorButtonExamples() {
    return Column(
      children: [
        WidgetExample(
          title: 'Sizes & States',
          preview: SizeVariantRow(
            children: [
              LabelledVariant(label: 'sm', child: LinkColorButton.sm(onPressed: () {}, child: const Text('Link'))),
              LabelledVariant(label: 'md', child: LinkColorButton.md(onPressed: () {}, child: const Text('Link'))),
              LabelledVariant(label: 'lg', child: LinkColorButton.lg(onPressed: () {}, child: const Text('Link'))),
              LabelledVariant(label: 'disabled', child: LinkColorButton.md(onPressed: null, child: const Text('Disabled'))),
            ],
          ),
          code: '''LinkColorButton.md(
  onPressed: () {},
  child: const Text('Link'),
)''',
        ),
      ],
    );
  }

  // ── Destructive Buttons ──

  Widget _primaryDestructiveExamples() {
    return Column(
      children: [
        WidgetExample(
          title: 'All Sizes',
          preview: SizeVariantRow(
            children: [
              LabelledVariant(label: 'xs', child: PrimaryDestructiveButton.xs(onPressed: () {}, child: const Text('Delete'))),
              LabelledVariant(label: 'sm', child: PrimaryDestructiveButton.sm(onPressed: () {}, child: const Text('Delete'))),
              LabelledVariant(label: 'md', child: PrimaryDestructiveButton.md(onPressed: () {}, child: const Text('Delete'))),
              LabelledVariant(label: 'lg', child: PrimaryDestructiveButton.lg(onPressed: () {}, child: const Text('Delete'))),
              LabelledVariant(label: 'xl', child: PrimaryDestructiveButton.xl(onPressed: () {}, child: const Text('Delete'))),
              LabelledVariant(label: 'xxl', child: PrimaryDestructiveButton.xxl(onPressed: () {}, child: const Text('Delete'))),
            ],
          ),
          code: '''PrimaryDestructiveButton.md(
  onPressed: () {},
  child: const Text('Delete'),
)''',
        ),
        WidgetExample(
          title: 'With Icons & Disabled',
          preview: SizeVariantRow(
            children: [
              PrimaryDestructiveButton.md(
                onPressed: () {},
                leading: AppIcon(AppIcons.trash(), size: 20),
                child: const Text('Delete Item'),
              ),
              PrimaryDestructiveButton.md(
                onPressed: null,
                child: const Text('Disabled'),
              ),
            ],
          ),
          code: '''PrimaryDestructiveButton.md(
  onPressed: () {},
  leading: AppIcon(AppIcons.trash(), size: 20),
  child: const Text('Delete Item'),
)''',
        ),
      ],
    );
  }

  Widget _secondaryDestructiveExamples() {
    return WidgetExample(
      title: 'Sizes & States',
      preview: SizeVariantRow(
        children: [
          LabelledVariant(label: 'sm', child: SecondaryDestructiveButton.sm(onPressed: () {}, child: const Text('Remove'))),
          LabelledVariant(label: 'md', child: SecondaryDestructiveButton.md(onPressed: () {}, child: const Text('Remove'))),
          LabelledVariant(label: 'lg', child: SecondaryDestructiveButton.lg(onPressed: () {}, child: const Text('Remove'))),
          LabelledVariant(label: 'disabled', child: SecondaryDestructiveButton.md(onPressed: null, child: const Text('Disabled'))),
        ],
      ),
      code: '''SecondaryDestructiveButton.md(
  onPressed: () {},
  child: const Text('Remove'),
)''',
    );
  }

  Widget _tertiaryDestructiveExamples() {
    return WidgetExample(
      title: 'Sizes & States',
      preview: SizeVariantRow(
        children: [
          LabelledVariant(label: 'sm', child: TertiaryDestructiveButton.sm(onPressed: () {}, child: const Text('Remove'))),
          LabelledVariant(label: 'md', child: TertiaryDestructiveButton.md(onPressed: () {}, child: const Text('Remove'))),
          LabelledVariant(label: 'lg', child: TertiaryDestructiveButton.lg(onPressed: () {}, child: const Text('Remove'))),
          LabelledVariant(label: 'disabled', child: TertiaryDestructiveButton.md(onPressed: null, child: const Text('Disabled'))),
        ],
      ),
      code: '''TertiaryDestructiveButton.md(
  onPressed: () {},
  child: const Text('Remove'),
)''',
    );
  }

  Widget _linkDestructiveExamples() {
    return WidgetExample(
      title: 'Sizes & States',
      preview: SizeVariantRow(
        children: [
          LabelledVariant(label: 'sm', child: LinkDestructiveButton.sm(onPressed: () {}, child: const Text('Remove'))),
          LabelledVariant(label: 'md', child: LinkDestructiveButton.md(onPressed: () {}, child: const Text('Remove'))),
          LabelledVariant(label: 'lg', child: LinkDestructiveButton.lg(onPressed: () {}, child: const Text('Remove'))),
          LabelledVariant(label: 'disabled', child: LinkDestructiveButton.md(onPressed: null, child: const Text('Disabled'))),
        ],
      ),
      code: '''LinkDestructiveButton.md(
  onPressed: () {},
  child: const Text('Remove'),
)''',
    );
  }

  // ── Icon Buttons ──

  Widget _primaryIconButtonExamples() {
    return Column(
      children: [
        WidgetExample(
          title: 'All Sizes',
          preview: SizeVariantRow(
            children: [
              LabelledVariant(label: 'xs', child: PrimaryIconButton.xs(onPressed: () {}, icon: AppIcon(AppIcons.plus(), size: 16))),
              LabelledVariant(label: 'sm', child: PrimaryIconButton.sm(onPressed: () {}, icon: AppIcon(AppIcons.plus(), size: 20))),
              LabelledVariant(label: 'md', child: PrimaryIconButton.md(onPressed: () {}, icon: AppIcon(AppIcons.plus(), size: 20))),
              LabelledVariant(label: 'lg', child: PrimaryIconButton.lg(onPressed: () {}, icon: AppIcon(AppIcons.plus(), size: 20))),
              LabelledVariant(label: 'xl', child: PrimaryIconButton.xl(onPressed: () {}, icon: AppIcon(AppIcons.plus(), size: 24))),
              LabelledVariant(label: 'xxl', child: PrimaryIconButton.xxl(onPressed: () {}, icon: AppIcon(AppIcons.plus(), size: 28))),
            ],
          ),
          code: '''PrimaryIconButton.md(
  onPressed: () {},
  icon: AppIcon(AppIcons.plus(), size: 20),
)''',
        ),
        WidgetExample(
          title: 'Circular & Disabled',
          preview: SizeVariantRow(
            children: [
              LabelledVariant(
                label: 'circular',
                child: PrimaryIconButton.md(
                  onPressed: () {},
                  icon: AppIcon(AppIcons.plus(), size: 20),
                  circular: true,
                ),
              ),
              LabelledVariant(
                label: 'disabled',
                child: PrimaryIconButton.md(
                  onPressed: null,
                  icon: AppIcon(AppIcons.plus(), size: 20),
                ),
              ),
            ],
          ),
          code: '''PrimaryIconButton.md(
  onPressed: () {},
  icon: AppIcon(AppIcons.plus(), size: 20),
  circular: true,
)''',
        ),
      ],
    );
  }

  Widget _secondaryIconButtonExamples() {
    return WidgetExample(
      title: 'Sizes, Circular & Disabled',
      preview: SizeVariantRow(
        children: [
          LabelledVariant(label: 'sm', child: SecondaryIconButton.sm(onPressed: () {}, icon: AppIcon(AppIcons.pencilSimple(), size: 20))),
          LabelledVariant(label: 'md', child: SecondaryIconButton.md(onPressed: () {}, icon: AppIcon(AppIcons.pencilSimple(), size: 20))),
          LabelledVariant(label: 'lg', child: SecondaryIconButton.lg(onPressed: () {}, icon: AppIcon(AppIcons.pencilSimple(), size: 20))),
          LabelledVariant(label: 'circular', child: SecondaryIconButton.md(onPressed: () {}, icon: AppIcon(AppIcons.pencilSimple(), size: 20), circular: true)),
          LabelledVariant(label: 'disabled', child: SecondaryIconButton.md(onPressed: null, icon: AppIcon(AppIcons.pencilSimple(), size: 20))),
        ],
      ),
      code: '''SecondaryIconButton.md(
  onPressed: () {},
  icon: AppIcon(AppIcons.pencilSimple(), size: 20),
)''',
    );
  }

  Widget _secondaryColorIconButtonExamples() {
    return WidgetExample(
      title: 'Sizes & Circular',
      preview: SizeVariantRow(
        children: [
          LabelledVariant(label: 'sm', child: SecondaryColorIconButton.sm(onPressed: () {}, icon: AppIcon(AppIcons.star(), size: 20))),
          LabelledVariant(label: 'md', child: SecondaryColorIconButton.md(onPressed: () {}, icon: AppIcon(AppIcons.star(), size: 20))),
          LabelledVariant(label: 'lg', child: SecondaryColorIconButton.lg(onPressed: () {}, icon: AppIcon(AppIcons.star(), size: 20))),
          LabelledVariant(label: 'circular', child: SecondaryColorIconButton.md(onPressed: () {}, icon: AppIcon(AppIcons.star(), size: 20), circular: true)),
        ],
      ),
      code: '''SecondaryColorIconButton.md(
  onPressed: () {},
  icon: AppIcon(AppIcons.star(), size: 20),
)''',
    );
  }

  Widget _tertiaryIconButtonExamples() {
    return WidgetExample(
      title: 'Sizes & Circular',
      preview: SizeVariantRow(
        children: [
          LabelledVariant(label: 'sm', child: TertiaryIconButton.sm(onPressed: () {}, icon: AppIcon(AppIcons.dotsThreeVertical(), size: 20))),
          LabelledVariant(label: 'md', child: TertiaryIconButton.md(onPressed: () {}, icon: AppIcon(AppIcons.dotsThreeVertical(), size: 20))),
          LabelledVariant(label: 'lg', child: TertiaryIconButton.lg(onPressed: () {}, icon: AppIcon(AppIcons.dotsThreeVertical(), size: 20))),
          LabelledVariant(label: 'circular', child: TertiaryIconButton.md(onPressed: () {}, icon: AppIcon(AppIcons.dotsThreeVertical(), size: 20), circular: true)),
        ],
      ),
      code: '''TertiaryIconButton.md(
  onPressed: () {},
  icon: AppIcon(AppIcons.dotsThreeVertical(), size: 20),
)''',
    );
  }

  Widget _tertiaryColorIconButtonExamples() {
    return WidgetExample(
      title: 'Sizes & Circular',
      preview: SizeVariantRow(
        children: [
          LabelledVariant(label: 'sm', child: TertiaryColorIconButton.sm(onPressed: () {}, icon: AppIcon(AppIcons.gear(), size: 20))),
          LabelledVariant(label: 'md', child: TertiaryColorIconButton.md(onPressed: () {}, icon: AppIcon(AppIcons.gear(), size: 20))),
          LabelledVariant(label: 'lg', child: TertiaryColorIconButton.lg(onPressed: () {}, icon: AppIcon(AppIcons.gear(), size: 20))),
          LabelledVariant(label: 'circular', child: TertiaryColorIconButton.md(onPressed: () {}, icon: AppIcon(AppIcons.gear(), size: 20), circular: true)),
        ],
      ),
      code: '''TertiaryColorIconButton.md(
  onPressed: () {},
  icon: AppIcon(AppIcons.gear(), size: 20),
)''',
    );
  }

  Widget _primaryDestructiveIconButtonExamples() {
    return WidgetExample(
      title: 'Sizes & Circular',
      preview: SizeVariantRow(
        children: [
          LabelledVariant(label: 'sm', child: PrimaryDestructiveIconButton.sm(onPressed: () {}, icon: AppIcon(AppIcons.trash(), size: 20))),
          LabelledVariant(label: 'md', child: PrimaryDestructiveIconButton.md(onPressed: () {}, icon: AppIcon(AppIcons.trash(), size: 20))),
          LabelledVariant(label: 'lg', child: PrimaryDestructiveIconButton.lg(onPressed: () {}, icon: AppIcon(AppIcons.trash(), size: 20))),
          LabelledVariant(label: 'circular', child: PrimaryDestructiveIconButton.md(onPressed: () {}, icon: AppIcon(AppIcons.trash(), size: 20), circular: true)),
        ],
      ),
      code: '''PrimaryDestructiveIconButton.md(
  onPressed: () {},
  icon: AppIcon(AppIcons.trash(), size: 20),
)''',
    );
  }

  Widget _secondaryDestructiveIconButtonExamples() {
    return WidgetExample(
      title: 'Sizes & Circular',
      preview: SizeVariantRow(
        children: [
          LabelledVariant(label: 'sm', child: SecondaryDestructiveIconButton.sm(onPressed: () {}, icon: AppIcon(AppIcons.trash(), size: 20))),
          LabelledVariant(label: 'md', child: SecondaryDestructiveIconButton.md(onPressed: () {}, icon: AppIcon(AppIcons.trash(), size: 20))),
          LabelledVariant(label: 'lg', child: SecondaryDestructiveIconButton.lg(onPressed: () {}, icon: AppIcon(AppIcons.trash(), size: 20))),
          LabelledVariant(label: 'circular', child: SecondaryDestructiveIconButton.md(onPressed: () {}, icon: AppIcon(AppIcons.trash(), size: 20), circular: true)),
        ],
      ),
      code: '''SecondaryDestructiveIconButton.md(
  onPressed: () {},
  icon: AppIcon(AppIcons.trash(), size: 20),
)''',
    );
  }

  Widget _tertiaryDestructiveIconButtonExamples() {
    return WidgetExample(
      title: 'Sizes & Circular',
      preview: SizeVariantRow(
        children: [
          LabelledVariant(label: 'sm', child: TertiaryDestructiveIconButton.sm(onPressed: () {}, icon: AppIcon(AppIcons.trash(), size: 20))),
          LabelledVariant(label: 'md', child: TertiaryDestructiveIconButton.md(onPressed: () {}, icon: AppIcon(AppIcons.trash(), size: 20))),
          LabelledVariant(label: 'lg', child: TertiaryDestructiveIconButton.lg(onPressed: () {}, icon: AppIcon(AppIcons.trash(), size: 20))),
          LabelledVariant(label: 'circular', child: TertiaryDestructiveIconButton.md(onPressed: () {}, icon: AppIcon(AppIcons.trash(), size: 20), circular: true)),
        ],
      ),
      code: '''TertiaryDestructiveIconButton.md(
  onPressed: () {},
  icon: AppIcon(AppIcons.trash(), size: 20),
)''',
    );
  }
}
