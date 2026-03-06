import 'package:flutter/material.dart';
import 'package:design_system/design_system.dart';
import 'showcase_helper.dart';

class NotificationsShowcase extends StatelessWidget {
  const NotificationsShowcase({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SubSectionTitle('Icon Notification'),
        WidgetExample(
          title: 'All Notification Types',
          preview: Column(
            children: [
              _notificationButton(context, 'Primary', NotificationType.primary),
              const SizedBox(height: AppSpacing.md),
              _notificationButton(context, 'Success', NotificationType.success),
              const SizedBox(height: AppSpacing.md),
              _notificationButton(context, 'Warning', NotificationType.warning),
              const SizedBox(height: AppSpacing.md),
              _notificationButton(context, 'Error', NotificationType.error),
              const SizedBox(height: AppSpacing.md),
              _notificationButton(context, 'No Icon', NotificationType.noIcon),
            ],
          ),
          code: '''// Trigger by calling .show(context)
IconNotification(
  type: NotificationType.success,
  label: const Text('Success'),
  content: const Text('Your changes have been saved.'),
  onDismiss: () {},
  actions: [
    SecondaryButton.sm(
      onPressed: () {},
      child: const Text('Undo'),
    ),
  ],
).show(context);''',
        ),
        WidgetExample(
          title: 'Inline Preview (expanded)',
          preview: Column(
            children: [
              IconNotification(
                type: NotificationType.primary,
                label: const Text('Info'),
                content: const Text('This is an inline preview of the notification.'),
                expands: true,
              ),
              const SizedBox(height: AppSpacing.md),
              IconNotification(
                type: NotificationType.success,
                label: const Text('Success'),
                content: const Text('Operation completed successfully.'),
                expands: true,
                actions: [
                  LinkButton.sm(
                    onPressed: () {},
                    child: const Text('View Details'),
                  ),
                ],
              ),
              const SizedBox(height: AppSpacing.md),
              IconNotification(
                type: NotificationType.warning,
                label: const Text('Warning'),
                content: const Text('Your session will expire in 5 minutes.'),
                expands: true,
              ),
              const SizedBox(height: AppSpacing.md),
              IconNotification(
                type: NotificationType.error,
                label: const Text('Error'),
                content: const Text('Something went wrong. Please try again.'),
                expands: true,
                actions: [
                  LinkButton.sm(
                    onPressed: () {},
                    child: const Text('Retry'),
                  ),
                ],
              ),
            ],
          ),
          code: '''IconNotification(
  type: NotificationType.success,
  label: const Text('Success'),
  content: const Text('Operation completed.'),
  expands: true,
  actions: [
    LinkButton.sm(
      onPressed: () {},
      child: const Text('View Details'),
    ),
  ],
)''',
        ),

        const SubSectionTitle('Image Notification'),
        WidgetExample(
          title: 'Image Notification (Inline)',
          preview: ImageNotification(
            image: Image.network(
              'https://i.pravatar.cc/80?img=5',
              width: 48,
              height: 48,
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) => Container(
                width: 48,
                height: 48,
                color: Theme.of(context).colorScheme.surfaceContainerHighest,
                child: const Icon(Icons.person, size: 24),
              ),
            ),
            label: const Text('New Message'),
            content: const Text('You have a new message from Jane.'),
            expands: true,
            actions: [
              LinkButton.sm(
                onPressed: () {},
                child: const Text('View'),
              ),
            ],
          ),
          code: '''ImageNotification(
  image: Image.network('https://...', width: 48, height: 48),
  label: const Text('New Message'),
  content: const Text('You have a new message.'),
  actions: [
    LinkButton.sm(
      onPressed: () {},
      child: const Text('View'),
    ),
  ],
).show(context);''',
        ),

        const SubSectionTitle('Notification Extension'),
        WidgetExample(
          title: 'Using context.showNotification()',
          preview: PrimaryButton.md(
            onPressed: () {
              context.showNotification(
                builder: (dismiss) => IconNotification(
                  type: NotificationType.success,
                  label: const Text('Saved!'),
                  content: const Text('All changes have been saved.'),
                  onDismiss: dismiss,
                ),
                duration: const Duration(seconds: 3),
                dismissible: true,
              );
            },
            child: const Text('Show Notification via Extension'),
          ),
          code: '''context.showNotification(
  builder: (dismiss) => IconNotification(
    type: NotificationType.success,
    label: const Text('Saved!'),
    content: const Text('All changes have been saved.'),
    onDismiss: dismiss,
  ),
  duration: const Duration(seconds: 3),
  dismissible: true,
);''',
        ),
      ],
    );
  }

  Widget _notificationButton(
    BuildContext context,
    String label,
    NotificationType type,
  ) {
    return SecondaryButton.sm(
      onPressed: () {
        IconNotification(
          type: type,
          label: Text(label),
          content: Text('This is a $label notification.'),
          onDismiss: () {},
        ).show(context);
      },
      expands: true,
      child: Text('Show $label Notification'),
    );
  }
}
