import 'package:flutter/material.dart';
import 'package:design_system/design_system.dart';
import 'showcase_helper.dart';

class NavigationShowcase extends StatefulWidget {
  const NavigationShowcase({super.key});

  @override
  State<NavigationShowcase> createState() => _NavigationShowcaseState();
}

class _NavigationShowcaseState extends State<NavigationShowcase> {
  String _bottomNavSelected = 'Home';
  String _sideNavSelected = 'Dashboard';
  String _headerNavSelected = 'Home';

  /// Build fresh NavItem lists each time to avoid reusing widget instances
  /// across rebuilds (which causes child._parent assertion errors).
  List<NavItem> get _bottomNavItems => [
    NavItem(title: 'Home', icon: AppIcon(AppIcons.house(), size: 24)),
    NavItem(title: 'Search', icon: AppIcon(AppIcons.magnifyingGlass(), size: 24)),
    NavItem(title: 'Orders', icon: AppIcon(AppIcons.shoppingCart(), size: 24)),
    NavItem(title: 'Profile', icon: AppIcon(AppIcons.user(), size: 24)),
  ];

  List<NavItem> get _sideNavItems => [
    NavItem(title: 'Dashboard', icon: AppIcon(AppIcons.squaresFour(), size: 24)),
    NavItem(title: 'Customers', icon: AppIcon(AppIcons.users(), size: 24)),
    NavItem(title: 'Products', icon: AppIcon(AppIcons.package(), size: 24)),
    NavItem(title: 'Analytics', icon: AppIcon(AppIcons.chartBar(), size: 24)),
  ];

  List<NavItem> get _sideNavEndItems => [
    NavItem(title: 'Settings', icon: AppIcon(AppIcons.gear(), size: 24)),
    NavItem(title: 'Help', icon: AppIcon(AppIcons.question(), size: 24)),
  ];

  List<NavItem> get _headerNavItems => [
    NavItem(title: 'Home', icon: AppIcon(AppIcons.house(), size: 20)),
    NavItem(title: 'Products', icon: AppIcon(AppIcons.package(), size: 20)),
    NavItem(title: 'Pricing', icon: AppIcon(AppIcons.currencyDollar(), size: 20)),
    NavItem(title: 'About', icon: AppIcon(AppIcons.info(), size: 20)),
  ];

  @override
  Widget build(BuildContext context) {
    final colors = context.theme.colors;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SubSectionTitle('Bottom Nav Bar'),
        WidgetExample(
          title: 'Bottom Navigation (selected: $_bottomNavSelected)',
          preview: Container(
            height: 80,
            decoration: BoxDecoration(
              border: Border.all(color: colors.borderSecondary),
              borderRadius: BorderRadius.circular(AppRadius.lg),
            ),
            clipBehavior: Clip.antiAlias,
            child: BottomNavBar(
              fixedItems: _bottomNavItems,
              onSelect: (item) => setState(() => _bottomNavSelected = item.title),
            ),
          ),
          code: '''BottomNavBar(
  fixedItems: [
    NavItem(title: 'Home', icon: AppIcon(AppIcons.house(), size: 24)),
    NavItem(title: 'Search', icon: AppIcon(AppIcons.magnifyingGlass(), size: 24)),
    NavItem(title: 'Orders', icon: AppIcon(AppIcons.shoppingCart(), size: 24)),
    NavItem(title: 'Profile', icon: AppIcon(AppIcons.user(), size: 24)),
  ],
  onSelect: (item) {
    // Handle selection
  },
)''',
        ),

        const SubSectionTitle('Side Nav Bar'),
        WidgetExample(
          title: 'Side Navigation (selected: $_sideNavSelected)',
          preview: Container(
            height: 400,
            width: 280,
            decoration: BoxDecoration(
              border: Border.all(color: colors.borderSecondary),
              borderRadius: BorderRadius.circular(AppRadius.lg),
            ),
            clipBehavior: Clip.antiAlias,
            child: SideNavBar(
              items: _sideNavItems,
              endItems: _sideNavEndItems,
              onSelect: (item) => setState(() => _sideNavSelected = item.title),
            ),
          ),
          code: '''SideNavBar(
  items: [
    NavItem(title: 'Dashboard', icon: AppIcon(AppIcons.squaresFour(), size: 24)),
    NavItem(title: 'Customers', icon: AppIcon(AppIcons.users(), size: 24)),
    NavItem(title: 'Products', icon: AppIcon(AppIcons.package(), size: 24)),
  ],
  endItems: [
    NavItem(title: 'Settings', icon: AppIcon(AppIcons.gear(), size: 24)),
  ],
  onSelect: (item) {
    // Handle selection
  },
)''',
        ),

        const SubSectionTitle('Header Nav Bar'),
        WidgetExample(
          title: 'Header Navigation (selected: $_headerNavSelected)',
          preview: Container(
            decoration: BoxDecoration(
              border: Border.all(color: colors.borderSecondary),
              borderRadius: BorderRadius.circular(AppRadius.lg),
            ),
            clipBehavior: Clip.antiAlias,
            child: HeaderNavBar(
              items: _headerNavItems,
              onSelect: (item) => setState(() => _headerNavSelected = item.title),
            ),
          ),
          code: '''HeaderNavBar(
  items: [
    NavItem(title: 'Home', icon: AppIcon(AppIcons.house(), size: 20)),
    NavItem(title: 'Products', icon: AppIcon(AppIcons.package(), size: 20)),
    NavItem(title: 'Pricing', icon: AppIcon(AppIcons.currencyDollar(), size: 20)),
  ],
  onSelect: (item) {
    // Handle selection
  },
)''',
        ),
      ],
    );
  }
}
