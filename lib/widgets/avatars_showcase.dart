import 'package:flutter/material.dart';
import 'package:design_system/design_system.dart';
import 'showcase_helper.dart';

class AvatarsShowcase extends StatelessWidget {
  const AvatarsShowcase({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SubSectionTitle('Avatar'),
        WidgetExample(
          title: 'All Sizes with Initials',
          preview: SizeVariantRow(
            children: [
              LabelledVariant(label: 'xs', child: Avatar.xs(initials: 'AB')),
              LabelledVariant(label: 'sm', child: Avatar.sm(initials: 'CD')),
              LabelledVariant(label: 'md', child: Avatar.md(initials: 'EF')),
              LabelledVariant(label: 'lg', child: Avatar.lg(initials: 'GH')),
              LabelledVariant(label: 'xl', child: Avatar.xl(initials: 'IJ')),
              LabelledVariant(label: 'xxl', child: Avatar.xxl(initials: 'KL')),
            ],
          ),
          code: '''Avatar.md(initials: 'JD')

Avatar.lg(initials: 'AB')''',
        ),
        WidgetExample(
          title: 'With Image URL',
          preview: SizeVariantRow(
            children: [
              LabelledVariant(
                label: 'sm',
                child: Avatar.sm(
                  url: 'https://i.pravatar.cc/150?img=1',
                ),
              ),
              LabelledVariant(
                label: 'md',
                child: Avatar.md(
                  url: 'https://i.pravatar.cc/150?img=2',
                ),
              ),
              LabelledVariant(
                label: 'lg',
                child: Avatar.lg(
                  url: 'https://i.pravatar.cc/150?img=3',
                ),
              ),
            ],
          ),
          code: '''Avatar.md(
  url: 'https://i.pravatar.cc/150?img=1',
)''',
        ),
        WidgetExample(
          title: 'With onTap Callback',
          preview: Avatar.lg(
            initials: 'JD',
            onTap: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Avatar tapped!')),
              );
            },
          ),
          code: '''Avatar.lg(
  initials: 'JD',
  onTap: () {
    // Handle tap
  },
)''',
        ),

        const SubSectionTitle('Avatar Group'),
        WidgetExample(
          title: 'Avatar Group Sizes',
          preview: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              LabelledVariant(
                label: 'xs (max 3)',
                child: AvatarGroup.xs(
                  maxDisplayed: 3,
                  avatars: [
                    Avatar.xs(initials: 'A'),
                    Avatar.xs(initials: 'B'),
                    Avatar.xs(initials: 'C'),
                    Avatar.xs(initials: 'D'),
                    Avatar.xs(initials: 'E'),
                  ],
                ),
              ),
              const SizedBox(height: AppSpacing.xl),
              LabelledVariant(
                label: 'sm (max 5)',
                child: AvatarGroup.sm(
                  maxDisplayed: 5,
                  avatars: [
                    Avatar.sm(initials: 'A'),
                    Avatar.sm(initials: 'B'),
                    Avatar.sm(initials: 'C'),
                    Avatar.sm(initials: 'D'),
                    Avatar.sm(initials: 'E'),
                    Avatar.sm(initials: 'F'),
                  ],
                ),
              ),
              const SizedBox(height: AppSpacing.xl),
              LabelledVariant(
                label: 'md (max 4)',
                child: AvatarGroup.md(
                  maxDisplayed: 4,
                  avatars: [
                    Avatar.md(initials: 'A'),
                    Avatar.md(initials: 'B'),
                    Avatar.md(initials: 'C'),
                    Avatar.md(initials: 'D'),
                    Avatar.md(initials: 'E'),
                  ],
                ),
              ),
            ],
          ),
          code: '''AvatarGroup.sm(
  maxDisplayed: 5,
  avatars: [
    Avatar.sm(initials: 'A'),
    Avatar.sm(initials: 'B'),
    Avatar.sm(initials: 'C'),
    Avatar.sm(initials: 'D'),
    Avatar.sm(initials: 'E'),
    Avatar.sm(initials: 'F'),
  ],
)''',
        ),

        const SubSectionTitle('Avatar Icon Button'),
        WidgetExample(
          title: 'Sizes',
          preview: SizeVariantRow(
            children: [
              LabelledVariant(
                label: 'xs',
                child: AvatarIconButton.xs(
                  onPressed: () {},
                  icon: AppIcon(AppIcons.plus(), size: 16),
                ),
              ),
              LabelledVariant(
                label: 'sm',
                child: AvatarIconButton.sm(
                  onPressed: () {},
                  icon: AppIcon(AppIcons.plus(), size: 20),
                ),
              ),
              LabelledVariant(
                label: 'md',
                child: AvatarIconButton.md(
                  onPressed: () {},
                  icon: AppIcon(AppIcons.plus(), size: 20),
                ),
              ),
            ],
          ),
          code: '''AvatarIconButton.sm(
  onPressed: () {},
  icon: AppIcon(AppIcons.plus(), size: 20),
)''',
        ),
      ],
    );
  }
}
