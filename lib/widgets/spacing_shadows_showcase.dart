import 'package:flutter/material.dart';
import 'package:design_system/design_system.dart';
import 'showcase_helper.dart';

/// Showcases spacing, radius, shadows, focus rings, and width breakpoints.
class SpacingShadowsShowcase extends StatelessWidget {
  const SpacingShadowsShowcase({super.key});

  @override
  Widget build(BuildContext context) {
    final colors = context.theme.colors;
    final text = context.theme.text;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // ── Spacing Scale ──
        const SubSectionTitle('Spacing Scale (AppSpacing)'),
        WidgetExample(
          title: 'All spacing values',
          code: '''AppSpacing.none   // 0
AppSpacing.xxs    // 2
AppSpacing.xs     // 4
AppSpacing.sm     // 6
AppSpacing.md     // 8
AppSpacing.lg     // 12
AppSpacing.xl     // 16
AppSpacing.twoxl  // 20
AppSpacing.threexl // 24
AppSpacing.fourxl  // 32
AppSpacing.fivexl  // 40
AppSpacing.sixxl   // 48
AppSpacing.sevenxl // 64
AppSpacing.eightxl // 80
AppSpacing.ninexl  // 96
AppSpacing.tenxl   // 128''',
          preview: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _spacingBar(context, 'none (0)', AppSpacing.none),
              _spacingBar(context, 'xxs (2)', AppSpacing.xxs),
              _spacingBar(context, 'xs (4)', AppSpacing.xs),
              _spacingBar(context, 'sm (6)', AppSpacing.sm),
              _spacingBar(context, 'md (8)', AppSpacing.md),
              _spacingBar(context, 'lg (12)', AppSpacing.lg),
              _spacingBar(context, 'xl (16)', AppSpacing.xl),
              _spacingBar(context, 'twoxl (20)', AppSpacing.twoxl),
              _spacingBar(context, 'threexl (24)', AppSpacing.threexl),
              _spacingBar(context, 'fourxl (32)', AppSpacing.fourxl),
              _spacingBar(context, 'fivexl (40)', AppSpacing.fivexl),
              _spacingBar(context, 'sixxl (48)', AppSpacing.sixxl),
              _spacingBar(context, 'sevenxl (64)', AppSpacing.sevenxl),
              _spacingBar(context, 'eightxl (80)', AppSpacing.eightxl),
            ],
          ),
        ),

        const SizedBox(height: AppSpacing.fourxl),

        // ── Radius Scale ──
        const SubSectionTitle('Border Radius (AppRadius)'),
        WidgetExample(
          title: 'All radius values',
          code: '''AppRadius.none  // 0
AppRadius.xxs   // 2
AppRadius.xs    // 4
AppRadius.sm    // 6
AppRadius.md    // 8
AppRadius.lg    // 10
AppRadius.xl    // 12
AppRadius.xxl   // 16
AppRadius.xxxl  // 20
AppRadius.xxxxl // 24
AppRadius.full  // 99999''',
          preview: Wrap(
            spacing: AppSpacing.lg,
            runSpacing: AppSpacing.lg,
            children: [
              _radiusBox(context, 'none', AppRadius.none),
              _radiusBox(context, 'xxs', AppRadius.xxs),
              _radiusBox(context, 'xs', AppRadius.xs),
              _radiusBox(context, 'sm', AppRadius.sm),
              _radiusBox(context, 'md', AppRadius.md),
              _radiusBox(context, 'lg', AppRadius.lg),
              _radiusBox(context, 'xl', AppRadius.xl),
              _radiusBox(context, 'xxl', AppRadius.xxl),
              _radiusBox(context, 'xxxl', AppRadius.xxxl),
              _radiusBox(context, 'xxxxl', AppRadius.xxxxl),
              _radiusBox(context, 'full', AppRadius.full),
            ],
          ),
        ),

        const SizedBox(height: AppSpacing.fourxl),

        // ── Shadows ──
        const SubSectionTitle('Shadows (AppShadows)'),
        WidgetExample(
          title: 'Shadow elevation levels',
          code: '''AppShadows.xs
AppShadows.sm
AppShadows.md
AppShadows.lg
AppShadows.xl
AppShadows.xxl
AppShadows.xxxl''',
          preview: Wrap(
            spacing: AppSpacing.threexl,
            runSpacing: AppSpacing.threexl,
            children: [
              _shadowBox(context, 'xs', AppShadows.xs),
              _shadowBox(context, 'sm', AppShadows.sm),
              _shadowBox(context, 'md', AppShadows.md),
              _shadowBox(context, 'lg', AppShadows.lg),
              _shadowBox(context, 'xl', AppShadows.xl),
              _shadowBox(context, 'xxl', AppShadows.xxl),
              _shadowBox(context, 'xxxl', AppShadows.xxxl),
            ],
          ),
        ),

        const SizedBox(height: AppSpacing.fourxl),

        // ── Focus Rings ──
        const SubSectionTitle('Focus Rings (AppFocusRings)'),
        WidgetExample(
          title: 'Focus ring presets',
          code: '''AppFocusRings.brand
AppFocusRings.gray
AppFocusRings.graySecondary
AppFocusRings.error''',
          preview: Wrap(
            spacing: AppSpacing.fourxl,
            runSpacing: AppSpacing.xl,
            children: [
              _focusRingBox(context, 'brand', AppFocusRings.brand),
              _focusRingBox(context, 'gray', AppFocusRings.gray),
              _focusRingBox(context, 'graySecondary', AppFocusRings.graySecondary),
              _focusRingBox(context, 'error', AppFocusRings.error),
            ],
          ),
        ),

        const SizedBox(height: AppSpacing.fourxl),

        // ── Width Breakpoints ──
        const SubSectionTitle('Width Breakpoints (AppWidth)'),
        WidgetExample(
          title: 'Responsive breakpoints',
          code: '''AppWidth.xxs   // 320
AppWidth.xs    // 384
AppWidth.sm    // 480
AppWidth.md    // 560
AppWidth.lg    // 640
AppWidth.xl    // 768
AppWidth.twoxl // 1024
AppWidth.threexl // 1280
AppWidth.fourxl  // 1440
AppWidth.fivexl  // 1600
AppWidth.sixxl   // 1920

// Responsive helpers via ThemeGetter:
context.isMobile   // width < 600
context.isTablet   // 600 <= width < 1024
context.isDesktop  // width >= 1024
context.width      // MediaQuery width
context.height     // MediaQuery height''',
          preview: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _breakpointRow(context, 'xxs', AppWidth.xxs),
              _breakpointRow(context, 'xs', AppWidth.xs),
              _breakpointRow(context, 'sm', AppWidth.sm),
              _breakpointRow(context, 'md', AppWidth.md),
              _breakpointRow(context, 'lg', AppWidth.lg),
              _breakpointRow(context, 'xl', AppWidth.xl),
              _breakpointRow(context, 'twoxl', AppWidth.twoxl),
              _breakpointRow(context, 'threexl', AppWidth.threexl),
              _breakpointRow(context, 'fourxl', AppWidth.fourxl),
              _breakpointRow(context, 'fivexl', AppWidth.fivexl),
              _breakpointRow(context, 'sixxl', AppWidth.sixxl),
              const SizedBox(height: AppSpacing.lg),
              Container(
                padding: const EdgeInsets.all(AppSpacing.lg),
                decoration: BoxDecoration(
                  color: colors.bgSecondary,
                  borderRadius: BorderRadius.circular(AppRadius.md),
                ),
                child: Row(
                  children: [
                    AppIcon(AppIcons.deviceMobile(), size: 16, color: colors.fgSecondary),
                    const SizedBox(width: AppSpacing.md),
                    Flexible(
                      child: Text(
                        'Current: ${context.width.toStringAsFixed(0)}px — ${context.isMobile ? "Mobile" : context.isTablet ? "Tablet" : "Desktop"}',
                        style: text.textSM.medium.withColor(colors.textPrimary),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _spacingBar(BuildContext context, String label, double value) {
    final colors = context.theme.colors;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 3),
      child: Row(
        children: [
          SizedBox(
            width: 120,
            child: Text(
              label,
              style: context.theme.text.textXS.medium
                  .withColor(colors.textTertiary),
            ),
          ),
          Container(
            width: value,
            height: 20,
            decoration: BoxDecoration(
              color: colors.bgBrandSolid,
              borderRadius: BorderRadius.circular(2),
            ),
          ),
        ],
      ),
    );
  }

  Widget _radiusBox(BuildContext context, String label, double value) {
    final colors = context.theme.colors;
    return Column(
      children: [
        Container(
          width: 56,
          height: 56,
          decoration: BoxDecoration(
            color: colors.bgBrandPrimary,
            border: Border.all(color: colors.borderBrandSolid, width: 2),
            borderRadius: BorderRadius.circular(value),
          ),
        ),
        const SizedBox(height: 4),
        Text(
          label,
          style: context.theme.text.textXS.medium
              .withColor(colors.textTertiary),
        ),
      ],
    );
  }

  Widget _shadowBox(BuildContext context, String label, List<BoxShadow> shadow) {
    final colors = context.theme.colors;
    return Column(
      children: [
        Container(
          width: 80,
          height: 80,
          decoration: BoxDecoration(
            color: colors.bgPrimary,
            borderRadius: BorderRadius.circular(AppRadius.lg),
            boxShadow: shadow,
          ),
          child: Center(
            child: Text(
              label,
              style: context.theme.text.textSM.medium
                  .withColor(colors.textSecondary),
            ),
          ),
        ),
      ],
    );
  }

  Widget _focusRingBox(
    BuildContext context,
    String label,
    List<BoxShadow> ring,
  ) {
    final colors = context.theme.colors;
    return Column(
      children: [
        Container(
          width: 64,
          height: 36,
          decoration: BoxDecoration(
            color: colors.bgPrimary,
            borderRadius: BorderRadius.circular(AppRadius.md),
            border: Border.all(color: colors.borderPrimary),
            boxShadow: ring,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          label,
          style: context.theme.text.textXS.medium
              .withColor(colors.textTertiary),
        ),
      ],
    );
  }

  Widget _breakpointRow(BuildContext context, String label, double value) {
    final colors = context.theme.colors;
    final screenWidth = context.width;

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 2),
      child: Row(
        children: [
          SizedBox(
            width: 100,
            child: Text(
              '$label (${value.toInt()})',
              style: context.theme.text.textXS.medium
                  .withColor(colors.textTertiary),
              overflow: TextOverflow.ellipsis,
            ),
          ),
          Expanded(
            child: FractionallySizedBox(
              alignment: Alignment.centerLeft,
              widthFactor: (value / 1920).clamp(0.02, 1.0),
              child: Container(
                height: 16,
                decoration: BoxDecoration(
                  color: screenWidth >= value
                      ? colors.bgBrandSolid
                      : colors.bgDisabled,
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
