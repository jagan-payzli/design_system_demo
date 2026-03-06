import 'package:flutter/material.dart';
import 'package:design_system/design_system.dart';
import 'package:design_system/foundations/theme/colors/color_variables.dart';
import 'showcase_helper.dart';
import 'buttons_showcase.dart';
import 'inputs_showcase.dart';
import 'dropdown_showcase.dart';
import 'labels_showcase.dart';
// import 'info_tips_showcase.dart';
import 'toggles_showcase.dart';
import 'checkboxes_showcase.dart';
import 'avatars_showcase.dart';
import 'notifications_showcase.dart';
import 'navigation_showcase.dart';
import 'action_sheet_showcase.dart';
import 'tabs_showcase.dart';
import 'colors_showcase.dart';
import 'typography_showcase.dart';
import 'spacing_shadows_showcase.dart';
import 'date_picker_showcase.dart';
import 'pagination_showcase.dart';
import 'table_showcase.dart';
import 'file_upload_showcase.dart';
import 'empty_state_showcase.dart';
import 'metrics_card_showcase.dart';
import 'bread_crumbs_showcase.dart';
import 'activity_feed_showcase.dart';
import 'messaging_showcase.dart';
import 'progress_steps_showcase.dart';
import 'headers_showcase.dart';
// import 'calendar_planner_showcase.dart';

/// A category entry used by the portal.
class _Category {
  _Category({
    required this.name,
    required this.icon,
    required this.widget,
    this.group,
  }) : key = GlobalKey();

  final String name;
  final IconData Function() icon;
  final Widget widget;
  final GlobalKey key;

  /// Optional group label — rendered as a header before this item
  /// when it is the first item in its group.
  final String? group;
}

class ShowcasePortal extends StatefulWidget {
  const ShowcasePortal({super.key});

  @override
  State<ShowcasePortal> createState() => _ShowcasePortalState();
}

class _ShowcasePortalState extends State<ShowcasePortal> {
  late final List<_Category> _categories;
  late final ScrollController _scrollController;
  int _activeIndex = 0;
  bool _programmaticScroll = false;

  @override
  void initState() {
    super.initState();

    _categories = [
      // ── Foundations ──
      _Category(name: 'Colors', icon: AppIcons.palette, widget: const ColorsShowcase(), group: 'Foundations'),
      _Category(name: 'Typography', icon: AppIcons.textAa, widget: const TypographyShowcase()),
      _Category(name: 'Spacing & Shadows', icon: AppIcons.boundingBox, widget: const SpacingShadowsShowcase()),

      // ── Components ──
      _Category(name: 'Buttons', icon: AppIcons.cursorClick, widget: const ButtonsShowcase(), group: 'Components'),
      _Category(name: 'Inputs', icon: AppIcons.textT, widget: const InputsShowcase()),
      _Category(name: 'Dropdown', icon: AppIcons.caretDown, widget: const DropdownShowcase()),
      _Category(name: 'Labels', icon: AppIcons.tag, widget: const LabelsShowcase()),
      // _Category(name: 'Info Tips', icon: AppIcons.info, widget: const InfoTipsShowcase()),
      _Category(name: 'Toggles', icon: AppIcons.toggleRight, widget: const TogglesShowcase()),
      _Category(name: 'Checkboxes', icon: AppIcons.checkSquare, widget: const CheckboxesShowcase()),
      _Category(name: 'Avatars', icon: AppIcons.userCircle, widget: const AvatarsShowcase()),

      // ── App Components ──
      _Category(name: 'Notifications', icon: AppIcons.bell, widget: const NotificationsShowcase(), group: 'App Components'),
      _Category(name: 'Navigation', icon: AppIcons.compass, widget: const NavigationShowcase()),
      _Category(name: 'Action Sheet', icon: AppIcons.slideshow, widget: const ActionSheetShowcase()),
      _Category(name: 'Tabs', icon: AppIcons.tabs, widget: const TabsShowcase()),
      _Category(name: 'Date Picker', icon: AppIcons.calendar, widget: const DatePickerShowcase()),
      _Category(name: 'Pagination', icon: AppIcons.arrowsLeftRight, widget: const PaginationShowcase()),
      _Category(name: 'Table', icon: AppIcons.table, widget: const TableShowcase()),
      _Category(name: 'File Upload', icon: AppIcons.cloudArrowUp, widget: const FileUploadShowcase()),
      _Category(name: 'Empty State', icon: AppIcons.image, widget: const EmptyStateShowcase()),
      _Category(name: 'Metrics Card', icon: AppIcons.chartBar, widget: const MetricsCardShowcase()),
      _Category(name: 'Bread Crumbs', icon: AppIcons.path, widget: const BreadCrumbsShowcase()),
      _Category(name: 'Activity Feed', icon: AppIcons.listBullets, widget: const ActivityFeedShowcase()),
      _Category(name: 'Messaging', icon: AppIcons.chatCircle, widget: const MessagingShowcase()),
      _Category(name: 'Progress Steps', icon: AppIcons.steps, widget: const ProgressStepsShowcase()),
      _Category(name: 'Headers', icon: AppIcons.textH, widget: const HeadersShowcase()),
      // _Category(name: 'Calendar', icon: AppIcons.calendarBlank, widget: const CalendarPlannerShowcase()),
    ];

    _scrollController = ScrollController();
    _scrollController.addListener(_onScroll);
  }

  @override
  void dispose() {
    _scrollController.removeListener(_onScroll);
    _scrollController.dispose();
    super.dispose();
  }

  /// Find which section's top is closest to the viewport top.
  void _onScroll() {
    if (_programmaticScroll) return;

    int closestIndex = 0;
    double closestDistance = double.infinity;

    for (int i = 0; i < _categories.length; i++) {
      final keyContext = _categories[i].key.currentContext;
      if (keyContext == null) continue;

      final renderBox = keyContext.findRenderObject() as RenderBox;
      final position = renderBox.localToGlobal(
        Offset.zero,
        ancestor: context.findRenderObject(),
      );

      // Position relative to viewport — if the section top is above the
      // middle of the screen, it is the "current" section.
      final distance = (position.dy - 120).abs(); // 120 ≈ offset for appbar
      if (distance < closestDistance) {
        closestDistance = distance;
        closestIndex = i;
      }
    }

    if (closestIndex != _activeIndex) {
      setState(() => _activeIndex = closestIndex);
    }
  }

  Future<void> _scrollToCategory(int index) async {
    setState(() {
      _activeIndex = index;
      _programmaticScroll = true;
    });

    final keyContext = _categories[index].key.currentContext;
    if (keyContext != null) {
      await Scrollable.ensureVisible(
        keyContext,
        duration: const Duration(milliseconds: 400),
        curve: Curves.easeInOut,
        alignment: 0.0,
      );
    }

    // Delay re-enabling scroll listener to avoid conflict with animation.
    Future.delayed(const Duration(milliseconds: 450), () {
      if (mounted) _programmaticScroll = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.theme.colors;
    final isMobile = context.isMobile;

    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Design System',
          style: context.theme.text.textLG.semibold
              .withColor(colors.textPrimary),
        ),
        backgroundColor: colors.bgPrimary,
        surfaceTintColor: colors.bgPrimary,
        elevation: 0,
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(1),
          child: Container(height: 1, color: colors.borderSecondary),
        ),
      ),
      drawer: isMobile ? _buildDrawer(colors) : null,
      body: Container(
        color: colors.bgPrimary,
        child: Row(
          children: [
            // ── Sidebar (desktop / tablet) ──
            if (!isMobile) _buildSidebar(colors),
        
            // ── Main body ──
            Expanded(
              child: SingleChildScrollView(
                controller: _scrollController,
                padding: EdgeInsets.all(isMobile ? AppSpacing.xl : AppSpacing.fourxl),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: _categories
                      .map(
                        (cat) => ShowcaseSection(
                          title: cat.name,
                          sectionKey: cat.key,
                          child: cat.widget,
                        ),
                      )
                      .toList(),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSidebar(ColorVariables colors) {
    final text = context.theme.text;

    return Container(
      width: 240,
      decoration: BoxDecoration(
        color: colors.bgPrimary,
        border: Border(
          right: BorderSide(color: colors.borderSecondary),
        ),
      ),
      child: Column(
        children: [
          // Sidebar header
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(
              horizontal: AppSpacing.xl,
              vertical: AppSpacing.xl,
            ),
            child: Text(
              'Components',
              style: text.textMD.semibold.withColor(colors.textPrimary),
            ),
          ),
          Divider(height: 1, color: colors.borderSecondary),

          // Items
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.symmetric(vertical: AppSpacing.md),
              itemCount: _categories.length,
              itemBuilder: (context, index) {
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    if (_categories[index].group != null) ...[                    
                      if (index > 0)
                        SizedBox(height: AppSpacing.md),
                      _buildGroupHeader(_categories[index].group!, colors, text),
                    ],
                    _buildSidebarItem(index, colors, text),
                  ],
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildGroupHeader(
    String label,
    ColorVariables colors,
    TextVariables text,
  ) {
    return Padding(
      padding: const EdgeInsets.only(
        left: AppSpacing.xl,
        right: AppSpacing.xl,
        top: AppSpacing.sm,
        bottom: AppSpacing.xs,
      ),
      child: Text(
        label.toUpperCase(),
        style: text.textXS.semibold.withColor(colors.textQuaternary),
      ),
    );
  }

  Widget _buildSidebarItem(
    int index,
    ColorVariables colors,
    TextVariables text,
  ) {
    final cat = _categories[index];
    final isActive = index == _activeIndex;

    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.md,
        vertical: AppSpacing.xxs,
      ),
      child: Material(
        color: isActive ? colors.bgBrandPrimary : Colors.transparent,
        borderRadius: BorderRadius.circular(AppRadius.md),
        child: InkWell(
          onTap: () => _scrollToCategory(index),
          borderRadius: BorderRadius.circular(AppRadius.md),
          child: Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: AppSpacing.lg,
              vertical: AppSpacing.md,
            ),
            child: Row(
              children: [
                AppIcon(
                  cat.icon(),
                  size: 18,
                  color: isActive
                      ? colors.fgBrandPrimary
                      : colors.fgQuaternary,
                ),
                const SizedBox(width: AppSpacing.md),
                Expanded(
                  child: Text(
                    cat.name,
                    style: (isActive ? text.textSM.semibold : text.textSM.medium)
                        .withColor(
                      isActive ? colors.textBrandSecondary : colors.textSecondary,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildDrawer(ColorVariables colors) {
    final text = context.theme.text;

    return Drawer(
      backgroundColor: colors.bgPrimary,
      child: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.all(AppSpacing.xl),
              child: Text(
                'Components',
                style: text.textLG.semibold.withColor(colors.textPrimary),
              ),
            ),
            Divider(height: 1, color: colors.borderSecondary),
            Expanded(
              child: ListView.builder(
                padding: const EdgeInsets.symmetric(vertical: AppSpacing.md),
                itemCount: _categories.length,
                itemBuilder: (context, index) {
                  final cat = _categories[index];
                  final isActive = index == _activeIndex;

                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      if (cat.group != null) ...[                    
                        if (index > 0)
                          const SizedBox(height: 12),
                        Padding(
                          padding: const EdgeInsets.only(
                            left: AppSpacing.xl,
                            top: AppSpacing.sm,
                            bottom: AppSpacing.xs,
                          ),
                          child: Text(
                            cat.group!.toUpperCase(),
                            style: text.textXS.semibold
                                .withColor(colors.textQuaternary),
                          ),
                        ),
                      ],
                      ListTile(
                    leading: AppIcon(
                      cat.icon(),
                      size: 20,
                      color: isActive
                          ? colors.fgBrandPrimary
                          : colors.fgQuaternary,
                    ),
                    title: Text(
                      cat.name,
                      style: (isActive ? text.textSM.semibold : text.textSM.medium)
                          .withColor(
                        isActive ? colors.textBrandSecondary : colors.textSecondary,
                      ),
                    ),
                    selected: isActive,
                    selectedTileColor: colors.bgBrandPrimary,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(AppRadius.md),
                    ),
                    onTap: () {
                      Navigator.pop(context); // close drawer
                      _scrollToCategory(index);
                    },
                  ),
                    ],
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
