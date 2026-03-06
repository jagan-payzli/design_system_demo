import 'package:flutter/material.dart';
import 'package:design_system/design_system.dart';
import 'showcase_helper.dart';

class ActivityFeedShowcase extends StatelessWidget {
  const ActivityFeedShowcase({super.key});

  @override
  Widget build(BuildContext context) {
    final now = DateTime.now();

    final notificationItems = [
      ActivityFeedItem(
        type: ActivityFeedType.notifications,
        avatar: const Avatar(initials: 'AJ', size: AvatarSize.sm),
        title: const Text('Alice Johnson'),
        subTitle: const Text('Updated the project settings'),
        dateTime: now.subtract(const Duration(minutes: 2)),
      ),
      ActivityFeedItem(
        type: ActivityFeedType.notifications,
        avatar: const Avatar(initials: 'BS', size: AvatarSize.sm),
        title: const Text('Bob Smith'),
        subTitle: const Text('Commented on your pull request'),
        dateTime: now.subtract(const Duration(minutes: 15)),
      ),
      ActivityFeedItem(
        type: ActivityFeedType.notifications,
        avatar: const Avatar(initials: 'CW', size: AvatarSize.sm),
        title: const Text('Carol White'),
        subTitle: const Text('Assigned a task to you'),
        dateTime: now.subtract(const Duration(hours: 1)),
      ),
    ];

    final messageItems = [
      ActivityFeedItem(
        type: ActivityFeedType.messages,
        avatar: const Avatar(initials: 'DB', size: AvatarSize.sm),
        title: const Text('Dave Brown'),
        subTitle: const Text('Hey, can you review the latest changes?'),
        dateTime: now.subtract(const Duration(minutes: 5)),
        trailing: Label(
          type: LabelType.brand,
          child: const Text('New'),
        ),
      ),
      ActivityFeedItem(
        type: ActivityFeedType.messages,
        avatar: const Avatar(initials: 'ED', size: AvatarSize.sm),
        title: const Text('Eve Davis'),
        subTitle: const Text('The deployment was successful!'),
        dateTime: now.subtract(const Duration(minutes: 30)),
      ),
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // ── Notifications – Line Divider ──
        WidgetExample(
          title: 'Notifications – Line Divider',
          preview: ActivityFeed(
            divider: ActivityFeedDivider.line,
            items: notificationItems,
          ),
          code: '''ActivityFeed(
  divider: ActivityFeedDivider.line,
  items: [
    ActivityFeedItem(
      type: ActivityFeedType.notifications,
      avatar: Avatar(initials: 'AJ', size: AvatarSize.sm),
      title: Text('Alice Johnson'),
      subTitle: Text('Updated the project settings'),
      dateTime: DateTime.now().subtract(Duration(minutes: 2)),
    ),
    // ...
  ],
)''',
        ),

        // ── Notifications – Connector Divider ──
        WidgetExample(
          title: 'Notifications – Connector Divider',
          preview: ActivityFeed(
            divider: ActivityFeedDivider.connector,
            items: notificationItems,
          ),
          code: '''ActivityFeed(
  divider: ActivityFeedDivider.connector,
  items: notificationItems,
)''',
        ),

        // ── Notifications – No Divider ──
        WidgetExample(
          title: 'Notifications – No Divider',
          preview: ActivityFeed(
            divider: ActivityFeedDivider.none,
            items: notificationItems,
          ),
          code: '''ActivityFeed(
  divider: ActivityFeedDivider.none,
  items: notificationItems,
)''',
        ),

        // ── Messages ──
        const SubSectionTitle('Messages Type'),
        WidgetExample(
          title: 'Messages – Line Divider',
          preview: ActivityFeed(
            divider: ActivityFeedDivider.line,
            items: messageItems,
          ),
          code: '''ActivityFeed(
  divider: ActivityFeedDivider.line,
  items: [
    ActivityFeedItem(
      type: ActivityFeedType.messages,
      avatar: Avatar(initials: 'DB', size: AvatarSize.sm),
      title: Text('Dave Brown'),
      subTitle: Text('Hey, can you review the latest changes?'),
      dateTime: DateTime.now().subtract(Duration(minutes: 5)),
      trailing: Label(child: Text('New'), type: LabelType.brand),
    ),
    // ...
  ],
)''',
        ),

        // ── With Content ──
        const SubSectionTitle('With Custom Content'),
        WidgetExample(
          title: 'Activity item with content widget',
          preview: ActivityFeed(
            divider: ActivityFeedDivider.connector,
            items: [
              ActivityFeedItem(
                type: ActivityFeedType.notifications,
                avatar: const Avatar(initials: 'SY', size: AvatarSize.sm),
                title: const Text('System'),
                subTitle: const Text('Deployment completed'),
                dateTime: now,
                content: Container(
                  padding: const EdgeInsets.all(AppSpacing.md),
                  decoration: BoxDecoration(
                    color: context.theme.colors.bgSuccessSecondary,
                    borderRadius: BorderRadius.circular(AppRadius.sm),
                  ),
                  child: const Text('All services are running normally.'),
                ),
              ),
              ActivityFeedItem(
                type: ActivityFeedType.notifications,
                avatar: const Avatar(initials: 'CI', size: AvatarSize.sm),
                title: const Text('CI/CD Pipeline'),
                subTitle: const Text('Build #1234 passed'),
                dateTime: now.subtract(const Duration(minutes: 10)),
                action: LinkButton.sm(
                  child: const Text('View logs'),
                  onPressed: () {},
                ),
              ),
            ],
          ),
          code: '''ActivityFeedItem(
  type: ActivityFeedType.notifications,
  avatar: Avatar(initials: 'SY', size: AvatarSize.sm),
  title: Text('System'),
  subTitle: Text('Deployment completed'),
  dateTime: DateTime.now(),
  content: Container(
    padding: EdgeInsets.all(AppSpacing.md),
    decoration: BoxDecoration(
      color: colors.bgSuccessSecondary,
      borderRadius: BorderRadius.circular(AppRadius.sm),
    ),
    child: Text('All services are running normally.'),
  ),
)''',
        ),
      ],
    );
  }
}
