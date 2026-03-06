import 'package:flutter/material.dart';
import 'package:design_system/design_system.dart';
import 'showcase_helper.dart';

class ActionSheetShowcase extends StatelessWidget {
  const ActionSheetShowcase({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        WidgetExample(
          title: 'Action Sheet',
          preview: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              PrimaryButton.md(
                onPressed: () {
                  ActionSheet.show(
                    context,
                    header: const ActionSheetHeader(
                      Text('Edit Profile'),
                    ),
                    footer: ActionSheetFooter(
                      child: Row(
                        children: [
                          Expanded(
                            child: SecondaryButton.md(
                              onPressed: () => ActionSheet.close(context),
                              child: const Text('Cancel'),
                            ),
                          ),
                          const SizedBox(width: AppSpacing.lg),
                          Expanded(
                            child: PrimaryButton.md(
                              onPressed: () => ActionSheet.close(context),
                              child: const Text('Save'),
                            ),
                          ),
                        ],
                      ),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(AppSpacing.xl),
                      child: Column(
                        children: [
                          TextInput.md(
                            label: const Text('Full Name'),
                            placeholderText: 'John Doe',
                          ),
                          const SizedBox(height: AppSpacing.xl),
                          EmailInput.md(
                            label: const Text('Email'),
                            placeholderText: 'john@example.com',
                          ),
                          const SizedBox(height: AppSpacing.xl),
                          TextAreaInput.md(
                            label: const Text('Bio'),
                            placeholderText: 'Tell us about yourself...',
                          ),
                        ],
                      ),
                    ),
                  );
                },
                leading: AppIcon(AppIcons.slidersHorizontal(), size: 20),
                child: const Text('Open Action Sheet'),
              ),
              const SizedBox(height: AppSpacing.lg),
              SecondaryButton.md(
                onPressed: () {
                  ActionSheet.show(
                    context,
                    header: const ActionSheetHeader(
                      Text('Confirm Delete'),
                    ),
                    footer: ActionSheetFooter(
                      child: Row(
                        children: [
                          Expanded(
                            child: SecondaryButton.md(
                              onPressed: () => ActionSheet.close(context),
                              child: const Text('Cancel'),
                            ),
                          ),
                          const SizedBox(width: AppSpacing.lg),
                          Expanded(
                            child: PrimaryDestructiveButton.md(
                              onPressed: () => ActionSheet.close(context),
                              child: const Text('Delete'),
                            ),
                          ),
                        ],
                      ),
                    ),
                    child: const Padding(
                      padding: EdgeInsets.all(AppSpacing.xl),
                      child: Text(
                        'Are you sure you want to delete this item? This action cannot be undone.',
                      ),
                    ),
                  );
                },
                leading: AppIcon(AppIcons.trash(), size: 20),
                child: const Text('Open Destructive Action Sheet'),
              ),
            ],
          ),
          code: '''ActionSheet.show(
  context,
  header: const ActionSheetHeader(
    Text('Edit Profile'),
  ),
  footer: ActionSheetFooter(
    Row(
      children: [
        Expanded(
          child: SecondaryButton.md(
            onPressed: () => ActionSheet.close(context),
            child: const Text('Cancel'),
          ),
        ),
        const SizedBox(width: AppSpacing.lg),
        Expanded(
          child: PrimaryButton.md(
            onPressed: () => ActionSheet.close(context),
            child: const Text('Save'),
          ),
        ),
      ],
    ),
  ),
  child: Padding(
    padding: const EdgeInsets.all(AppSpacing.xl),
    child: Column(
      children: [
        TextInput.md(
          label: const Text('Name'),
          placeholderText: 'John Doe',
        ),
      ],
    ),
  ),
);

// Close:
ActionSheet.close(context);''',
        ),
      ],
    );
  }
}
