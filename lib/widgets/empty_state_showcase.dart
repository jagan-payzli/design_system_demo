import 'package:flutter/material.dart';
import 'package:design_system/design_system.dart';
import 'showcase_helper.dart';

class EmptyStateShowcase extends StatelessWidget {
  const EmptyStateShowcase({super.key});

  @override
  Widget build(BuildContext context) {
    final colors = context.theme.colors;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // ── Icon – Small ──
        WidgetExample(
          title: 'Icon Type – Small',
          preview: EmptyState(
            size: EmptyStateSize.sm,
            type: EmptyStateType.icon,
            icon: AppIcon(AppIcons.magnifyingGlass(), size: 24),
            text: const Text('No results found'),
            subText: const Text('Try adjusting your search or filters.'),
            actions: [
              PrimaryButton.sm(child: const Text('Clear filters'), onPressed: () {}),
            ],
          ),
          code: '''EmptyState(
  size: EmptyStateSize.sm,
  type: EmptyStateType.icon,
  icon: AppIcon(AppIcons.magnifyingGlass(), size: 24),
  text: Text('No results found'),
  subText: Text('Try adjusting your search or filters.'),
  actions: [
    PrimaryButton.sm(child: Text('Clear filters'), onPressed: () {}),
  ],
)''',
        ),

        // ── Icon – Medium ──
        WidgetExample(
          title: 'Icon Type – Medium',
          preview: EmptyState(
            size: EmptyStateSize.md,
            type: EmptyStateType.icon,
            icon: AppIcon(AppIcons.plusCircle(), size: 28),
            text: const Text('No projects yet'),
            subText: const Text('Create your first project to get started.'),
            actions: [
              PrimaryButton.sm(child: const Text('New Project'), onPressed: () {}),
              SecondaryButton.sm(child: const Text('Learn More'), onPressed: () {}),
            ],
          ),
          code: '''EmptyState(
  size: EmptyStateSize.md,
  type: EmptyStateType.icon,
  icon: AppIcon(AppIcons.plusCircle(), size: 28),
  text: Text('No projects yet'),
  subText: Text('Create your first project to get started.'),
  actions: [
    PrimaryButton.sm(child: Text('New Project'), onPressed: () {}),
    SecondaryGrayButton.sm(child: Text('Learn More'), onPressed: () {}),
  ],
)''',
        ),

        // ── Icon – Large ──
        WidgetExample(
          title: 'Icon Type – Large',
          preview: EmptyState(
            size: EmptyStateSize.lg,
            type: EmptyStateType.icon,
            icon: AppIcon(AppIcons.cloudArrowUp(), size: 32),
            text: const Text('Upload your files'),
            subText: const Text('Drag and drop or click to browse.'),
            actions: [
              PrimaryButton.md(child: const Text('Upload'), onPressed: () {}),
            ],
          ),
          code: '''EmptyState(
  size: EmptyStateSize.lg,
  type: EmptyStateType.icon,
  icon: AppIcon(AppIcons.cloudArrowUp(), size: 32),
  text: Text('Upload your files'),
  subText: Text('Drag and drop or click to browse.'),
  actions: [
    PrimaryButton.md(child: Text('Upload'), onPressed: () {}),
  ],
)''',
        ),

        // ── Illustration Type ──
        const SubSectionTitle('Illustration Type'),
        WidgetExample(
          title: 'Illustration – with ConcentricCircles background',
          preview: EmptyState(
            size: EmptyStateSize.md,
            type: EmptyStateType.illustration,
            icon: ConcentricCircles(borderColor: colors.borderSecondary),
            text: const Text('Nothing here yet'),
            subText: const Text('Start adding items to see them listed here.'),
          ),
          code: '''EmptyState(
  size: EmptyStateSize.md,
  type: EmptyStateType.illustration,
  icon: ConcentricCircles(borderColor: colors.borderSecondary),
  text: Text('Nothing here yet'),
  subText: Text('Start adding items to see them listed here.'),
)''',
        ),

        WidgetExample(
          title: 'Illustration – with GradientGrid background',
          preview: EmptyState(
            size: EmptyStateSize.md,
            type: EmptyStateType.illustration,
            icon: GradientGrid(borderColor: colors.borderSecondary),
            text: const Text('No data available'),
            subText: const Text('Your dashboard will populate once data is synced.'),
          ),
          code: '''EmptyState(
  size: EmptyStateSize.md,
  type: EmptyStateType.illustration,
  icon: GradientGrid(borderColor: colors.borderSecondary),
  text: Text('No data available'),
  subText: Text('...'),
)''',
        ),

        // ── FileType ──
        const SubSectionTitle('File Type'),
        WidgetExample(
          title: 'FileType – PDF icon',
          preview: EmptyState(
            size: EmptyStateSize.md,
            type: EmptyStateType.fileType,
            icon: const FileTypeIcon(FileTypeIcons.pdfSolid),
            text: const Text('No documents'),
            subText: const Text('Upload a PDF to get started.'),
            actions: [
              PrimaryButton.sm(child: const Text('Upload PDF'), onPressed: () {}),
            ],
          ),
          code: '''EmptyState(
  size: EmptyStateSize.md,
  type: EmptyStateType.fileType,
  icon: FileTypeIcon(FileTypeIcons.pdfSolid),
  text: Text('No documents'),
  subText: Text('Upload a PDF to get started.'),
  actions: [
    PrimaryButton.sm(child: Text('Upload PDF'), onPressed: () {}),
  ],
)''',
        ),

        // ── Standalone decorations ──
        const SubSectionTitle('Standalone Decorations'),
        WidgetExample(
          title: 'ConcentricCircles (standalone)',
          preview: SizedBox(
            height: 200,
            child: ConcentricCircles(
              borderColor: colors.borderSecondary,
              size: ConcentricCirclesSize.sm,
            ),
          ),
          code: '''ConcentricCircles(
  borderColor: colors.borderSecondary,
  size: ConcentricCirclesSize.sm,
)''',
        ),

        WidgetExample(
          title: 'GradientGrid (standalone)',
          preview: SizedBox(
            height: 200,
            child: GradientGrid(
              borderColor: colors.borderSecondary,
              size: GradientGridSize.sm,
            ),
          ),
          code: '''GradientGrid(
  borderColor: colors.borderSecondary,
  size: GradientGridSize.sm,
)''',
        ),
      ],
    );
  }
}
