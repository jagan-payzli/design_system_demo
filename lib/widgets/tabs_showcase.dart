import 'package:flutter/material.dart';
import 'package:design_system/design_system.dart';
import 'showcase_helper.dart';

class TabsShowcase extends StatelessWidget {
  const TabsShowcase({super.key});

  /// Create fresh tab title widgets each time to avoid reusing the same
  /// widget instances across multiple Tabs widgets (causes child._parent
  /// assertion errors).
  static List<Widget> _tabTitles() => const [
    Text('Overview'),
    Text('Details'),
    Text('Reviews'),
  ];

  static List<Widget> _tabViews() => const [
    Center(child: Padding(padding: EdgeInsets.all(AppSpacing.xl), child: Text('Overview content'))),
    Center(child: Padding(padding: EdgeInsets.all(AppSpacing.xl), child: Text('Details content'))),
    Center(child: Padding(padding: EdgeInsets.all(AppSpacing.xl), child: Text('Reviews content'))),
  ];

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        WidgetExample(
          title: 'Primary Tabs',
          preview: SizedBox(
            height: 150,
            child: Tabs(
              tabType: TabType.primary,
              tabTitles: _tabTitles(),
              tabViews: _tabViews(),
              onTabChange: (index) {},
            ),
          ),
          code: '''Tabs(
  tabType: TabType.primary,
  tabTitles: [
    Text('Overview'),
    Text('Details'),
    Text('Reviews'),
  ],
  tabViews: [
    Text('Overview content'),
    Text('Details content'),
    Text('Reviews content'),
  ],
  onTabChange: (index) {},
)''',
        ),
        WidgetExample(
          title: 'Gray Tabs',
          preview: SizedBox(
            height: 150,
            child: Tabs(
              tabType: TabType.gray,
              tabTitles: _tabTitles(),
              tabViews: _tabViews(),
              onTabChange: (index) {},
            ),
          ),
          code: '''Tabs(
  tabType: TabType.gray,
  tabTitles: tabTitles,
  tabViews: tabViews,
)''',
        ),
        WidgetExample(
          title: 'Underline Tabs',
          preview: SizedBox(
            height: 150,
            child: Tabs(
              tabType: TabType.underline,
              tabTitles: _tabTitles(),
              tabViews: _tabViews(),
              onTabChange: (index) {},
            ),
          ),
          code: '''Tabs(
  tabType: TabType.underline,
  tabTitles: tabTitles,
  tabViews: tabViews,
)''',
        ),
        WidgetExample(
          title: 'Underline Filled Tabs',
          preview: SizedBox(
            height: 150,
            child: Tabs(
              tabType: TabType.underlineFilled,
              tabTitles: _tabTitles(),
              tabViews: _tabViews(),
              onTabChange: (index) {},
            ),
          ),
          code: '''Tabs(
  tabType: TabType.underlineFilled,
  tabTitles: tabTitles,
  tabViews: tabViews,
)''',
        ),
        WidgetExample(
          title: 'White Border Tabs',
          preview: Container(
            decoration: BoxDecoration(
              color: context.theme.colors.bgSecondary,
              borderRadius: BorderRadius.circular(AppRadius.lg),
            ),
            height: 150,
            child: Tabs(
              tabType: TabType.whiteBorder,
              tabTitles: _tabTitles(),
              tabViews: _tabViews(),
              onTabChange: (index) {},
            ),
          ),
          code: '''Tabs(
  tabType: TabType.whiteBorder,
  tabTitles: tabTitles,
  tabViews: tabViews,
)''',
        ),
        WidgetExample(
          title: 'Expanded Tabs',
          preview: SizedBox(
            height: 150,
            child: Tabs(
              tabType: TabType.primary,
              tabTitles: _tabTitles(),
              tabViews: _tabViews(),
              expanded: true,
              onTabChange: (index) {},
            ),
          ),
          code: '''Tabs(
  tabType: TabType.primary,
  tabTitles: tabTitles,
  tabViews: tabViews,
  expanded: true,
)''',
        ),
      ],
    );
  }
}
