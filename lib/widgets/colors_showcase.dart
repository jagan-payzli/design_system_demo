import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:design_system/design_system.dart';
import 'showcase_helper.dart';

/// Showcases the design system color palette and semantic tokens.
class ColorsShowcase extends StatelessWidget {
  const ColorsShowcase({super.key});

  @override
  Widget build(BuildContext context) {
    final colors = context.theme.colors;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // ── Brand Colors ──
        const SubSectionTitle('Brand Colors'),
        _buildColorRow('Brand', const {
          '25': AppColors.brand25,
          '50': AppColors.brand50,
          '100': AppColors.brand100,
          '200': AppColors.brand200,
          '300': AppColors.brand300,
          '400': AppColors.brand400,
          '500': AppColors.brand500,
          '600': AppColors.brand600,
          '700': AppColors.brand700,
          '800': AppColors.brand800,
          '900': AppColors.brand900,
          '950': AppColors.brand950,
        }),
        const SizedBox(height: AppSpacing.xl),

        // ── Gray Colors ──
        const SubSectionTitle('Gray Colors (Light Mode)'),
        _buildColorRow('Gray', const {
          '25': AppColors.grayLightMode25,
          '50': AppColors.grayLightMode50,
          '100': AppColors.grayLightMode100,
          '200': AppColors.grayLightMode200,
          '300': AppColors.grayLightMode300,
          '400': AppColors.grayLightMode400,
          '500': AppColors.grayLightMode500,
          '600': AppColors.grayLightMode600,
          '700': AppColors.grayLightMode700,
          '800': AppColors.grayLightMode800,
          '900': AppColors.grayLightMode900,
          '950': AppColors.grayLightMode950,
        }),
        const SizedBox(height: AppSpacing.xl),

        // ── Error Colors ──
        const SubSectionTitle('Error Colors'),
        _buildColorRow('Error', const {
          '25': AppColors.error25,
          '50': AppColors.error50,
          '100': AppColors.error100,
          '200': AppColors.error200,
          '300': AppColors.error300,
          '400': AppColors.error400,
          '500': AppColors.error500,
          '600': AppColors.error600,
          '700': AppColors.error700,
          '800': AppColors.error800,
          '900': AppColors.error900,
          '950': AppColors.error950,
        }),
        const SizedBox(height: AppSpacing.xl),

        // ── Warning Colors ──
        const SubSectionTitle('Warning Colors'),
        _buildColorRow('Warning', const {
          '25': AppColors.warning25,
          '50': AppColors.warning50,
          '100': AppColors.warning100,
          '200': AppColors.warning200,
          '300': AppColors.warning300,
          '400': AppColors.warning400,
          '500': AppColors.warning500,
          '600': AppColors.warning600,
          '700': AppColors.warning700,
          '800': AppColors.warning800,
          '900': AppColors.warning900,
          '950': AppColors.warning950,
        }),
        const SizedBox(height: AppSpacing.xl),

        // ── Success Colors ──
        const SubSectionTitle('Success Colors'),
        _buildColorRow('Success', const {
          '25': AppColors.success25,
          '50': AppColors.success50,
          '100': AppColors.success100,
          '200': AppColors.success200,
          '300': AppColors.success300,
          '400': AppColors.success400,
          '500': AppColors.success500,
          '600': AppColors.success600,
          '700': AppColors.success700,
          '800': AppColors.success800,
          '900': AppColors.success900,
          '950': AppColors.success950,
        }),
        const SizedBox(height: AppSpacing.xl),

        // ── Blue Colors ──
        const SubSectionTitle('Blue Colors'),
        _buildColorRow('Blue', const {
          '25': AppColors.blue25,
          '50': AppColors.blue50,
          '100': AppColors.blue100,
          '200': AppColors.blue200,
          '300': AppColors.blue300,
          '400': AppColors.blue400,
          '500': AppColors.blue500,
          '600': AppColors.blue600,
          '700': AppColors.blue700,
          '800': AppColors.blue800,
          '900': AppColors.blue900,
          '950': AppColors.blue950,
        }),
        const SizedBox(height: AppSpacing.xl),

        // ── Indigo Colors ──
        const SubSectionTitle('Indigo Colors'),
        _buildColorRow('Indigo', const {
          '25': AppColors.indigo25,
          '50': AppColors.indigo50,
          '100': AppColors.indigo100,
          '200': AppColors.indigo200,
          '300': AppColors.indigo300,
          '400': AppColors.indigo400,
          '500': AppColors.indigo500,
          '600': AppColors.indigo600,
          '700': AppColors.indigo700,
          '800': AppColors.indigo800,
          '900': AppColors.indigo900,
          '950': AppColors.indigo950,
        }),
        const SizedBox(height: AppSpacing.xl),

        // ── Purple Colors ──
        const SubSectionTitle('Purple Colors'),
        _buildColorRow('Purple', const {
          '25': AppColors.purple25,
          '50': AppColors.purple50,
          '100': AppColors.purple100,
          '200': AppColors.purple200,
          '300': AppColors.purple300,
          '400': AppColors.purple400,
          '500': AppColors.purple500,
          '600': AppColors.purple600,
          '700': AppColors.purple700,
          '800': AppColors.purple800,
          '900': AppColors.purple900,
          '950': AppColors.purple950,
        }),
        const SizedBox(height: AppSpacing.xl),

        // ── Pink Colors ──
        const SubSectionTitle('Pink Colors'),
        _buildColorRow('Pink', const {
          '25': AppColors.pink25,
          '50': AppColors.pink50,
          '100': AppColors.pink100,
          '200': AppColors.pink200,
          '300': AppColors.pink300,
          '400': AppColors.pink400,
          '500': AppColors.pink500,
          '600': AppColors.pink600,
          '700': AppColors.pink700,
          '800': AppColors.pink800,
          '900': AppColors.pink900,
          '950': AppColors.pink950,
        }),
        const SizedBox(height: AppSpacing.xl),

        // ── Orange Colors ──
        const SubSectionTitle('Orange Colors'),
        _buildColorRow('Orange', const {
          '25': AppColors.orange25,
          '50': AppColors.orange50,
          '100': AppColors.orange100,
          '200': AppColors.orange200,
          '300': AppColors.orange300,
          '400': AppColors.orange400,
          '500': AppColors.orange500,
          '600': AppColors.orange600,
          '700': AppColors.orange700,
          '800': AppColors.orange800,
          '900': AppColors.orange900,
          '950': AppColors.orange950,
        }),
        const SizedBox(height: AppSpacing.fourxl),

        // ── Semantic Tokens ──
        const SubSectionTitle('Semantic Tokens — Text'),
        _buildSemanticRow(context, {
          'textPrimary': colors.textPrimary,
          'textSecondary': colors.textSecondary,
          'textTertiary': colors.textTertiary,
          'textQuaternary': colors.textQuaternary,
          'textDisabled': colors.textDisabled,
          'textPlaceholder': colors.textPlaceholder,
          'textBrandPrimary': colors.textBrandPrimary,
          'textBrandSecondary': colors.textBrandSecondary,
          'textErrorPrimary': colors.textErrorPrimary,
          'textWarningPrimary': colors.textWarningPrimary,
          'textSuccessPrimary': colors.textSuccessPrimary,
        }),
        const SizedBox(height: AppSpacing.xl),

        const SubSectionTitle('Semantic Tokens — Foreground'),
        _buildSemanticRow(context, {
          'fgPrimary': colors.fgPrimary,
          'fgSecondary': colors.fgSecondary,
          'fgTertiary': colors.fgTertiary,
          'fgQuaternary': colors.fgQuaternary,
          'fgWhite': colors.fgWhite,
          'fgDisabled': colors.fgDisabled,
          'fgBrandPrimary': colors.fgBrandPrimary,
          'fgBrandSecondary': colors.fgBrandSecondary,
          'fgErrorPrimary': colors.fgErrorPrimary,
          'fgWarningPrimary': colors.fgWarningPrimary,
          'fgSuccessPrimary': colors.fgSuccessPrimary,
        }),
        const SizedBox(height: AppSpacing.xl),

        const SubSectionTitle('Semantic Tokens — Background'),
        _buildSemanticRow(context, {
          'bgPrimary': colors.bgPrimary,
          'bgPrimaryAlt': colors.bgPrimaryAlt,
          'bgSecondary': colors.bgSecondary,
          'bgSecondaryAlt': colors.bgSecondaryAlt,
          'bgTertiary': colors.bgTertiary,
          'bgQuaternary': colors.bgQuaternary,
          'bgDisabled': colors.bgDisabled,
          'bgBrandPrimary': colors.bgBrandPrimary,
          'bgBrandSecondary': colors.bgBrandSecondary,
          'bgBrandSolid': colors.bgBrandSolid,
          'bgErrorPrimary': colors.bgErrorPrimary,
          'bgWarningPrimary': colors.bgWarningPrimary,
          'bgSuccessPrimary': colors.bgSuccessPrimary,
        }),
        const SizedBox(height: AppSpacing.xl),

        const SubSectionTitle('Semantic Tokens — Border'),
        _buildSemanticRow(context, {
          'borderPrimary': colors.borderPrimary,
          'borderSecondary': colors.borderSecondary,
          'borderTertiary': colors.borderTertiary,
          'borderDisabled': colors.borderDisabled,
          'borderBrand': colors.borderBrand,
          'borderBrandSolid': colors.borderBrandSolid,
          'borderError': colors.borderError,
          'borderErrorSolid': colors.borderErrorSolid,
        }),
      ],
    );
  }

  Widget _buildColorRow(String family, Map<String, Color> shades) {
    return Wrap(
      spacing: AppSpacing.xs,
      runSpacing: AppSpacing.xs,
      children: shades.entries.map((e) {
        return _ColorSwatch(label: '$family ${e.key}', color: e.value);
      }).toList(),
    );
  }

  Widget _buildSemanticRow(BuildContext context, Map<String, Color> tokens) {
    return Wrap(
      spacing: AppSpacing.md,
      runSpacing: AppSpacing.md,
      children: tokens.entries.map((e) {
        return _ColorSwatch(label: e.key, color: e.value, wide: true);
      }).toList(),
    );
  }
}

class _ColorSwatch extends StatelessWidget {
  const _ColorSwatch({
    required this.label,
    required this.color,
    this.wide = false,
  });

  final String label;
  final Color color;
  final bool wide;

  @override
  Widget build(BuildContext context) {
    final hex =
        '#${color.toARGB32().toRadixString(16).padLeft(8, '0').substring(2).toUpperCase()}';
    final textColor =
        color.computeLuminance() > 0.5 ? Colors.black87 : Colors.white;

    return GestureDetector(
      onTap: () {
        Clipboard.setData(ClipboardData(text: hex));
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Copied $hex'),
            duration: const Duration(seconds: 1),
          ),
        );
      },
      child: Container(
        width: wide ? 140 : 72,
        height: wide ? 72 : 64,
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.circular(AppRadius.md),
          border: Border.all(
            color: context.theme.colors.borderSecondary,
            width: 0.5,
          ),
        ),
        padding: const EdgeInsets.all(4),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.end,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              wide ? label : label.split(' ').last,
              style: TextStyle(
                fontSize: 9,
                fontWeight: FontWeight.w600,
                color: textColor,
              ),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
            Text(
              hex,
              style: TextStyle(fontSize: 8, color: textColor.withValues(alpha: 0.7)),
            ),
          ],
        ),
      ),
    );
  }
}
