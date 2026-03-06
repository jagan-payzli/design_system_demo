import 'package:flutter/material.dart';
import 'package:design_system/design_system.dart';
import 'showcase_helper.dart';

class MetricsCardShowcase extends StatelessWidget {
  const MetricsCardShowcase({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // ── Simple ──
        WidgetExample(
          title: 'Simple (default)',
          preview: MetricCard(
            type: MetricCardType.simple,
            viewText: const Text('Total Revenue'),
            numberText: const Text('\$45,231'),
            trendText: const Text('+20.1% from last month'),
            trend: 1,
          ),
          code: '''MetricCard(
  type: MetricCardType.simple,
  viewText: Text('Total Revenue'),
  numberText: Text('\\\$45,231'),
  trendText: Text('+20.1% from last month'),
  trend: 1,
)''',
        ),

        // ── Icon 1 ──
        WidgetExample(
          title: 'Icon 1',
          preview: MetricCard(
            type: MetricCardType.icon1,
            viewText: const Text('New Users'),
            numberText: const Text('2,350'),
            trendText: const Text('+180 this week'),
            trend: 1,
            headingIcon: AppIcon(AppIcons.users(), size: 20),
          ),
          code: '''MetricCard(
  type: MetricCardType.icon1,
  viewText: Text('New Users'),
  numberText: Text('2,350'),
  trendText: Text('+180 this week'),
  trend: 1,
  headingIcon: AppIcon(AppIcons.users(), size: 20),
)''',
        ),

        // ── Icon 2 ──
        WidgetExample(
          title: 'Icon 2',
          preview: MetricCard(
            type: MetricCardType.icon2,
            viewText: const Text('Orders'),
            numberText: const Text('1,245'),
            trendText: const Text('-5.2%'),
            trend: -1,
            headingIcon: AppIcon(AppIcons.shoppingCart(), size: 20),
          ),
          code: '''MetricCard(
  type: MetricCardType.icon2,
  viewText: Text('Orders'),
  numberText: Text('1,245'),
  trendText: Text('-5.2%'),
  trend: -1,
  headingIcon: AppIcon(AppIcons.shoppingCart(), size: 20),
)''',
        ),

        // ── Icon 3 ──
        WidgetExample(
          title: 'Icon 3',
          preview: MetricCard(
            type: MetricCardType.icon3,
            viewText: const Text('Active Sessions'),
            numberText: const Text('573'),
            trendText: const Text('Stable'),
            trend: 0,
            headingIcon: AppIcon(AppIcons.chartLine(), size: 20),
          ),
          code: '''MetricCard(
  type: MetricCardType.icon3,
  trend: 0,
  headingIcon: AppIcon(AppIcons.chartLine(), size: 20),
  ...
)''',
        ),

        // ── Chart variants ──
        const SubSectionTitle('Chart Variants'),
        WidgetExample(
          title: 'Chart 1 (with placeholder chart)',
          preview: MetricCard(
            type: MetricCardType.chart1,
            viewText: const Text('Page Views'),
            numberText: const Text('24.5K'),
            trendText: const Text('+12%'),
            trend: 1,
            chart: Container(
              height: 60,
              decoration: BoxDecoration(
                color: Colors.blue.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(AppRadius.sm),
              ),
              child: const Center(child: Text('Chart Placeholder')),
            ),
          ),
          code: '''MetricCard(
  type: MetricCardType.chart1,
  viewText: Text('Page Views'),
  numberText: Text('24.5K'),
  trendText: Text('+12%'),
  trend: 1,
  chart: YourChartWidget(),
)''',
        ),

        WidgetExample(
          title: 'Chart 2',
          preview: MetricCard(
            type: MetricCardType.chart2,
            viewText: const Text('Bandwidth'),
            numberText: const Text('8.2 GB'),
            trendText: const Text('+3.1%'),
            trend: 1,
            chart: Container(
              height: 60,
              decoration: BoxDecoration(
                color: Colors.green.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(AppRadius.sm),
              ),
              child: const Center(child: Text('Chart Placeholder')),
            ),
          ),
          code: '''MetricCard(
  type: MetricCardType.chart2,
  chart: YourChartWidget(),
  ...
)''',
        ),

        WidgetExample(
          title: 'Chart 3',
          preview: MetricCard(
            type: MetricCardType.chart3,
            viewText: const Text('Conversion Rate'),
            numberText: const Text('3.6%'),
            trendText: const Text('+0.4%'),
            trend: 1,
            chart: Container(
              height: 60,
              decoration: BoxDecoration(
                color: Colors.purple.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(AppRadius.sm),
              ),
              child: const Center(child: Text('Chart Placeholder')),
            ),
          ),
          code: '''MetricCard(
  type: MetricCardType.chart3,
  chart: YourChartWidget(),
  ...
)''',
        ),

        // ── With Actions ──
        const SubSectionTitle('With Actions'),
        WidgetExample(
          title: 'MetricCard with actions',
          preview: MetricCard(
            type: MetricCardType.icon1,
            viewText: const Text('Revenue'),
            numberText: const Text('\$12,450'),
            trendText: const Text('+15%'),
            trend: 1,
            headingIcon: AppIcon(AppIcons.currencyDollar(), size: 20),
            actions: Row(
              children: [
                LinkButton.sm(
                  child: const Text('View Details'),
                  onPressed: () {},
                ),
              ],
            ),
          ),
          code: '''MetricCard(
  type: MetricCardType.icon1,
  viewText: Text('Revenue'),
  numberText: Text('\\\$12,450'),
  trendText: Text('+15%'),
  trend: 1,
  headingIcon: AppIcon(AppIcons.currencyDollar(), size: 20),
  actions: Row(
    children: [
      LinkButton.sm(child: Text('View Details'), onPressed: () {}),
    ],
  ),
)''',
        ),

        // ── MetricCardContainer ──
        const SubSectionTitle('MetricCardContainer'),
        WidgetExample(
          title: 'MetricCardContainer wrapping multiple cards',
          preview: MetricCardContainer(
            child: Row(
              children: [
                Expanded(
                  child: MetricCard(
                    type: MetricCardType.simple,
                    viewText: const Text('Users'),
                    numberText: const Text('1,234'),
                    trend: 1,
                    trendText: const Text('+5%'),
                  ),
                ),
                Expanded(
                  child: MetricCard(
                    type: MetricCardType.simple,
                    viewText: const Text('Sessions'),
                    numberText: const Text('5,678'),
                    trend: -1,
                    trendText: const Text('-2%'),
                  ),
                ),
              ],
            ),
          ),
          code: '''MetricCardContainer(
  child: Row(
    children: [
      Expanded(child: MetricCard(type: MetricCardType.simple, ...)),
      Expanded(child: MetricCard(type: MetricCardType.simple, ...)),
    ],
  ),
)''',
        ),
      ],
    );
  }
}
