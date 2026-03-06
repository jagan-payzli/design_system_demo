import 'package:flutter/material.dart';
import 'package:design_system/design_system.dart';
import 'showcase_helper.dart';

class CalendarPlannerShowcase extends StatefulWidget {
  const CalendarPlannerShowcase({super.key});

  @override
  State<CalendarPlannerShowcase> createState() => _CalendarPlannerShowcaseState();
}

class _CalendarPlannerShowcaseState extends State<CalendarPlannerShowcase> {
  late EventsController<String> _dayController;
  late EventsController<String> _weekController;

  @override
  void initState() {
    super.initState();

    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);

    final events = [
      Event<String>(
        startTime: today.add(const Duration(hours: 9)),
        endTime: today.add(const Duration(hours: 10, minutes: 30)),
        title: 'Team Standup',
        data: 'standup',
      ),
      Event<String>(
        startTime: today.add(const Duration(hours: 11)),
        endTime: today.add(const Duration(hours: 12)),
        title: 'Design Review',
        data: 'design',
      ),
      Event<String>(
        startTime: today.add(const Duration(hours: 14)),
        endTime: today.add(const Duration(hours: 15, minutes: 30)),
        title: 'Sprint Planning',
        data: 'planning',
      ),
      Event<String>(
        startTime: today.add(const Duration(hours: 16)),
        endTime: today.add(const Duration(hours: 16, minutes: 45)),
        title: '1:1 Meeting',
        data: 'meeting',
      ),
    ];

    _dayController = EventsController<String>()
      ..updateCalendarData((data) {
        data.addEvents(events);
      });
    _weekController = EventsController<String>()
      ..updateCalendarData((data) {
        data.addEvents(events);
      });
  }

  @override
  void dispose() {
    _dayController.dispose();
    _weekController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // ── Day View ──
        WidgetExample(
          title: 'Day View',
          preview: SizedBox(
            height: 600,
            child: CalendarPlanner<String>(
              controller: _dayController,
              view: CalendarPlannerView.day,
              dayColumnCount: 1,
              dayViewHeader: DayViewCalendarHeader(
                controller: _dayController,
              ),
              initialVerticalScrollOffset: 8 * 60 * kHeightPerMinute,
            ),
          ),
          code: '''final controller = EventsController<String>()
  ..updateCalendarData(events);

CalendarPlanner<String>(
  controller: controller,
  view: CalendarPlannerView.day,
  dayColumnCount: 1,
  dayViewHeader: DayViewCalendarHeader(
    controller: controller,
  ),
  initialVerticalScrollOffset: 8 * 60 * kHeightPerMinute,
)''',
        ),

        // ── Week View ──
        WidgetExample(
          title: 'Week View',
          preview: SizedBox(
            height: 600,
            child: CalendarPlanner<String>(
              controller: _weekController,
              view: CalendarPlannerView.week,
              weekViewHeader: WeekViewCalendarHeader(
                controller: _weekController,
              ),
              initialVerticalScrollOffset: 8 * 60 * kHeightPerMinute,
            ),
          ),
          code: '''CalendarPlanner<String>(
  controller: controller,
  view: CalendarPlannerView.week,
  weekViewHeader: WeekViewCalendarHeader(
    controller: controller,
  ),
  initialVerticalScrollOffset: 8 * 60 * kHeightPerMinute,
)''',
        ),

        // ── Multi-column Day View ──
        WidgetExample(
          title: 'Multi-Column Day View (3 columns)',
          preview: SizedBox(
            height: 600,
            child: CalendarPlanner<String>(
              controller: _dayController,
              view: CalendarPlannerView.day,
              dayColumnCount: 3,
              columnMinWidth: 200,
              dayViewHeader: DayViewCalendarHeader(
                controller: _dayController,
              ),
              initialVerticalScrollOffset: 8 * 60 * kHeightPerMinute,
            ),
          ),
          code: '''CalendarPlanner<String>(
  controller: controller,
  view: CalendarPlannerView.day,
  dayColumnCount: 3,
  columnMinWidth: 200,
  dayViewHeader: DayViewCalendarHeader(
    controller: controller,
  ),
)''',
        ),

        // ── Custom heightPerMinute ──
        WidgetExample(
          title: 'Custom Height Per Minute (zoomed in)',
          preview: SizedBox(
            height: 400,
            child: CalendarPlanner<String>(
              controller: _dayController,
              view: CalendarPlannerView.day,
              heightPerMinute: 2.5,
              dayViewHeader: DayViewCalendarHeader(
                controller: _dayController,
              ),
              initialVerticalScrollOffset: 8 * 60 * 2.5,
            ),
          ),
          code: '''CalendarPlanner<String>(
  controller: controller,
  view: CalendarPlannerView.day,
  heightPerMinute: 2.5,
  initialVerticalScrollOffset: 8 * 60 * 2.5,
)''',
        ),
      ],
    );
  }
}
