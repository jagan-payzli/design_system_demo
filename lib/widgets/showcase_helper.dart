import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:design_system/design_system.dart';

/// A section header + content wrapper used inside the portal.
/// Each section is keyed so the sidebar can scroll to it.
class ShowcaseSection extends StatelessWidget {
  const ShowcaseSection({
    super.key,
    required this.title,
    required this.sectionKey,
    required this.child,
  });

  final String title;
  final GlobalKey sectionKey;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final colors = context.theme.colors;
    final text = context.theme.text;

    return Container(
      key: sectionKey,
      padding: const EdgeInsets.only(bottom: AppSpacing.fourxl),
      
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(
              horizontal: AppSpacing.xl,
              vertical: AppSpacing.lg,
            ),
            decoration: BoxDecoration(
              color: colors.bgDisabledSubtle,
              borderRadius: BorderRadius.circular(AppRadius.md),
            ),
            child: Row(
              children: [
                Flexible(
                  child: Text(
                    title,
                    style: text.headingXS.semibold.withColor(colors.textPrimary),
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                // clip icon
                const SizedBox(width: AppSpacing.sm),
                AppIcon(
                  AppIcons.link(),
                  size: 16,
                  color: colors.textTertiary,
                ),
              ],
            ),
          ),
          const SizedBox(height: AppSpacing.twoxl),
          child,
        ],
      ),
    );
  }
}

/// Renders a widget preview + optional code snippet.
class WidgetExample extends StatefulWidget {
  const WidgetExample({
    super.key,
    required this.title,
    required this.preview,
    this.code,
  });

  final String title;
  final Widget preview;
  final String? code;

  @override
  State<WidgetExample> createState() => _WidgetExampleState();
}

class _WidgetExampleState extends State<WidgetExample> {
  bool _showCode = false;
  bool _copied = false;

  void _copyCode() {
    if (widget.code == null) return;
    Clipboard.setData(ClipboardData(text: widget.code!));
    setState(() => _copied = true);
    Future.delayed(const Duration(seconds: 2), () {
      if (mounted) setState(() => _copied = false);
    });
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.theme.colors;
    final text = context.theme.text;

    return Container(
      margin: const EdgeInsets.only(bottom: AppSpacing.xl),
      decoration: BoxDecoration(
        border: Border.all(color: colors.borderSecondary),
        borderRadius: BorderRadius.circular(AppRadius.lg),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Title bar
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(
              horizontal: AppSpacing.xl,
              vertical: AppSpacing.md,
            ),
            decoration: BoxDecoration(
              color: colors.bgSecondarySubtle,
              borderRadius: const BorderRadius.vertical(
                top: Radius.circular(AppRadius.lg),
              ),
            ),
            child: Row(
              children: [
                Expanded(
                  child: Text(
                    widget.title,
                    style:
                        text.textSM.semibold.withColor(colors.textSecondary),
                  ),
                ),
                if (widget.code != null)
                  InkWell(
                    onTap: () => setState(() => _showCode = !_showCode),
                    borderRadius: BorderRadius.circular(AppRadius.sm),
                    child: Padding(
                      padding: const EdgeInsets.all(AppSpacing.xs),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          AppIcon(
                            _showCode
                                ? AppIcons.eyeSlash()
                                : AppIcons.code(),
                            size: 16,
                            color: colors.fgQuaternary,
                          ),
                          const SizedBox(width: AppSpacing.xs),
                          Text(
                            _showCode ? 'Hide Code' : 'Show Code',
                            style: text.textXS.medium
                                .withColor(colors.fgQuaternary),
                          ),
                        ],
                      ),
                    ),
                  ),
              ],
            ),
          ),

          // Preview
          Padding(
            padding: const EdgeInsets.all(AppSpacing.xl),
            child: widget.preview,
          ),

          // Code block
          if (_showCode && widget.code != null)
            Container(
              width: double.infinity,
              decoration: BoxDecoration(
                color: colors.bgPrimarySolid,
                borderRadius: const BorderRadius.vertical(
                  bottom: Radius.circular(AppRadius.lg),
                ),
              ),
              child: Stack(
                children: [
                  Padding(
                    padding: const EdgeInsets.all(AppSpacing.xl),
                    child: SelectableText(
                      widget.code!,
                      style: text.textXS.regular.withColor(colors.textWhite),
                    ),
                  ),
                  Positioned(
                    top: AppSpacing.md,
                    right: AppSpacing.md,
                    child: InkWell(
                      onTap: _copyCode,
                      borderRadius: BorderRadius.circular(AppRadius.sm),
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: AppSpacing.md,
                          vertical: AppSpacing.xs,
                        ),
                        decoration: BoxDecoration(
                          color: colors.alphaWhite10,
                          borderRadius:
                              BorderRadius.circular(AppRadius.sm),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            AppIcon(
                              _copied
                                  ? AppIcons.check()
                                  : AppIcons.copy(),
                              size: 14,
                              color: colors.textWhite,
                            ),
                            const SizedBox(width: AppSpacing.xs),
                            Text(
                              _copied ? 'Copied!' : 'Copy',
                              style: text.textXS.medium
                                  .withColor(colors.textWhite),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }
}

/// Lays out a list of labelled items horizontally (wrapping).
class SizeVariantRow extends StatelessWidget {
  const SizeVariantRow({
    super.key,
    required this.children,
  });

  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: AppSpacing.lg,
      runSpacing: AppSpacing.lg,
      crossAxisAlignment: WrapCrossAlignment.center,
      children: children,
    );
  }
}

/// A labelled variant (label on top, widget below).
class LabelledVariant extends StatelessWidget {
  const LabelledVariant({
    super.key,
    required this.label,
    required this.child,
  });

  final String label;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final colors = context.theme.colors;
    final text = context.theme.text;

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          label,
          style: text.textXS.medium.withColor(colors.textTertiary),
        ),
        const SizedBox(height: AppSpacing.sm),
        child,
      ],
    );
  }
}

/// A sub-section header inside a showcase.
class SubSectionTitle extends StatelessWidget {
  const SubSectionTitle(this.title, {super.key});

  final String title;

  @override
  Widget build(BuildContext context) {
    final colors = context.theme.colors;
    final text = context.theme.text;

    return Padding(
      padding: const EdgeInsets.only(
        top: AppSpacing.twoxl,
        bottom: AppSpacing.lg,
      ),
      child: Text(
        title,
        style: text.textMD.semibold.withColor(colors.textPrimary),
      ),
    );
  }
}
