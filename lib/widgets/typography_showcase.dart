import 'package:flutter/material.dart';
import 'package:design_system/design_system.dart';
import 'showcase_helper.dart';

/// Showcases the typography scale and font-weight extensions.
class TypographyShowcase extends StatelessWidget {
  const TypographyShowcase({super.key});

  @override
  Widget build(BuildContext context) {
    final text = context.theme.text;
    final colors = context.theme.colors;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // ── Heading Styles ──
        const SubSectionTitle('Headings'),
        WidgetExample(
          title: 'Heading 2XL (72px)',
          code: "context.theme.text.heading2XL.semibold\n    .withColor(colors.textPrimary)",
          preview: Text(
            'Heading 2XL',
            style: text.heading2XL.semibold.withColor(colors.textPrimary),
          ),
        ),
        WidgetExample(
          title: 'Heading XL (60px)',
          code: "context.theme.text.headingXL.semibold\n    .withColor(colors.textPrimary)",
          preview: Text(
            'Heading XL',
            style: text.headingXL.semibold.withColor(colors.textPrimary),
          ),
        ),
        WidgetExample(
          title: 'Heading LG (48px)',
          code: "context.theme.text.headingLG.semibold\n    .withColor(colors.textPrimary)",
          preview: Text(
            'Heading LG',
            style: text.headingLG.semibold.withColor(colors.textPrimary),
          ),
        ),
        WidgetExample(
          title: 'Heading MD (36px)',
          code: "context.theme.text.headingMD.semibold\n    .withColor(colors.textPrimary)",
          preview: Text(
            'Heading MD',
            style: text.headingMD.semibold.withColor(colors.textPrimary),
          ),
        ),
        WidgetExample(
          title: 'Heading SM (30px)',
          code: "context.theme.text.headingSM.semibold\n    .withColor(colors.textPrimary)",
          preview: Text(
            'Heading SM',
            style: text.headingSM.semibold.withColor(colors.textPrimary),
          ),
        ),
        WidgetExample(
          title: 'Heading XS (24px)',
          code: "context.theme.text.headingXS.semibold\n    .withColor(colors.textPrimary)",
          preview: Text(
            'Heading XS',
            style: text.headingXS.semibold.withColor(colors.textPrimary),
          ),
        ),

        const SizedBox(height: AppSpacing.fourxl),

        // ── Text Styles ──
        const SubSectionTitle('Text Styles'),
        WidgetExample(
          title: 'Text XL (20px)',
          code: "context.theme.text.textXL.regular\n    .withColor(colors.textPrimary)",
          preview: Text(
            'Text XL — The quick brown fox jumps over the lazy dog',
            style: text.textXL.regular.withColor(colors.textPrimary),
          ),
        ),
        WidgetExample(
          title: 'Text LG (18px)',
          code: "context.theme.text.textLG.regular\n    .withColor(colors.textPrimary)",
          preview: Text(
            'Text LG — The quick brown fox jumps over the lazy dog',
            style: text.textLG.regular.withColor(colors.textPrimary),
          ),
        ),
        WidgetExample(
          title: 'Text MD (16px)',
          code: "context.theme.text.textMD.regular\n    .withColor(colors.textPrimary)",
          preview: Text(
            'Text MD — The quick brown fox jumps over the lazy dog',
            style: text.textMD.regular.withColor(colors.textPrimary),
          ),
        ),
        WidgetExample(
          title: 'Text SM (14px)',
          code: "context.theme.text.textSM.regular\n    .withColor(colors.textPrimary)",
          preview: Text(
            'Text SM — The quick brown fox jumps over the lazy dog',
            style: text.textSM.regular.withColor(colors.textPrimary),
          ),
        ),
        WidgetExample(
          title: 'Text XS (12px)',
          code: "context.theme.text.textXS.regular\n    .withColor(colors.textPrimary)",
          preview: Text(
            'Text XS — The quick brown fox jumps over the lazy dog',
            style: text.textXS.regular.withColor(colors.textPrimary),
          ),
        ),

        const SizedBox(height: AppSpacing.fourxl),

        // ── Font Weight Extensions ──
        const SubSectionTitle('Font Weight Modifiers (FontTypes extension)'),
        _buildWeightDemo(context, 'regular', text.textLG.regular, colors),
        _buildWeightDemo(context, 'medium', text.textLG.medium, colors),
        _buildWeightDemo(context, 'semibold', text.textLG.semibold, colors),
        _buildWeightDemo(context, 'bold', text.textLG.bold, colors),

        const SizedBox(height: AppSpacing.fourxl),

        // ── Style Modifiers ──
        const SubSectionTitle('Style Modifiers'),
        Wrap(
          spacing: AppSpacing.fourxl,
          runSpacing: AppSpacing.lg,
          children: [
            Text(
              '.italic',
              style: text.textLG.medium.italic.withColor(colors.textPrimary),
            ),
            Text(
              '.underline',
              style: text.textLG.medium.underline.withColor(colors.textPrimary),
            ),
            Text(
              '.lineThrough',
              style: text.textLG.medium.lineThrough.withColor(colors.textPrimary),
            ),
            Text(
              '.withColor(brand500)',
              style: text.textLG.medium.withColor(AppColors.brand500),
            ),
          ],
        ),

        const SizedBox(height: AppSpacing.fourxl),

        // ── All sizes with semibold ──
        const SubSectionTitle('Full Text Scale (semibold)'),
        WidgetExample(
          title: 'All text sizes side-by-side',
          code: '''// Available via context.theme.text
heading2XL (72px)
headingXL  (60px)
headingLG  (48px)
headingMD  (36px)
headingSM  (30px)
headingXS  (24px)
textXL     (20px)
textLG     (18px)
textMD     (16px)
textSM     (14px)
textXS     (12px)

// Weight modifiers (FontTypes extension on TextStyle)
.regular   .medium   .semibold   .bold

// Style modifiers
.italic   .underline   .lineThrough
.withColor(Color)''',
          preview: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('heading2XL', style: text.heading2XL.semibold.withColor(colors.textPrimary)),
              Text('headingXL', style: text.headingXL.semibold.withColor(colors.textPrimary)),
              Text('headingLG', style: text.headingLG.semibold.withColor(colors.textPrimary)),
              Text('headingMD', style: text.headingMD.semibold.withColor(colors.textPrimary)),
              Text('headingSM', style: text.headingSM.semibold.withColor(colors.textPrimary)),
              Text('headingXS', style: text.headingXS.semibold.withColor(colors.textPrimary)),
              const SizedBox(height: AppSpacing.md),
              Text('textXL', style: text.textXL.semibold.withColor(colors.textPrimary)),
              Text('textLG', style: text.textLG.semibold.withColor(colors.textPrimary)),
              Text('textMD', style: text.textMD.semibold.withColor(colors.textPrimary)),
              Text('textSM', style: text.textSM.semibold.withColor(colors.textPrimary)),
              Text('textXS', style: text.textXS.semibold.withColor(colors.textPrimary)),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildWeightDemo(
    BuildContext context,
    String label,
    TextStyle style,
    dynamic colors,
  ) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: AppSpacing.xs),
      child: Row(
        children: [
          SizedBox(
            width: 100,
            child: Text(
              '.$label',
              style: context.theme.text.textSM.medium
                  .withColor(context.theme.colors.textTertiary),
            ),
          ),
          Expanded(
            child: Text(
              'The quick brown fox jumps over the lazy dog',
              style: style.withColor(context.theme.colors.textPrimary),
            ),
          ),
        ],
      ),
    );
  }
}
