import 'package:flutter/material.dart';
import 'package:design_system/design_system.dart';
import 'showcase_helper.dart';

class ProgressStepsShowcase extends StatefulWidget {
  const ProgressStepsShowcase({super.key});

  @override
  State<ProgressStepsShowcase> createState() => _ProgressStepsShowcaseState();
}

class _ProgressStepsShowcaseState extends State<ProgressStepsShowcase> {
  late ProgressStepController _controller;
  late ProgressStepController _viewController;

  final _steps = const [
    ProgressStep(label: Text('Account'), description: Text('Create your account')),
    ProgressStep(label: Text('Profile'), description: Text('Set up your profile')),
    ProgressStep(label: Text('Settings'), description: Text('Configure preferences')),
    ProgressStep(label: Text('Complete'), description: Text('Review & finish')),
  ];

  @override
  void initState() {
    super.initState();
    _controller = ProgressStepController(length: 4, initialStep: 1);
    _viewController = ProgressStepController(length: 3, initialStep: 0);
  }

  @override
  void dispose() {
    _controller.dispose();
    _viewController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // ── Icon Only ──
        WidgetExample(
          title: 'Icon Only (default)',
          preview: ProgressSteps(
            steps: _steps,
            controller: _controller,
            contentType: ProgressStepContentType.iconOnly,
            size: ProgressStepSize.md,
          ),
          code: '''ProgressSteps(
  steps: [
    ProgressStep(label: Text('Account'), description: Text('Create your account')),
    ProgressStep(label: Text('Profile'), description: Text('Set up your profile')),
    ProgressStep(label: Text('Settings'), description: Text('Configure preferences')),
    ProgressStep(label: Text('Complete'), description: Text('Review & finish')),
  ],
  controller: controller,
  contentType: ProgressStepContentType.iconOnly,
  size: ProgressStepSize.md,
)''',
        ),

        // ── Icon Left ──
        WidgetExample(
          title: 'Icon Left',
          preview: ProgressSteps(
            steps: _steps,
            controller: _controller,
            contentType: ProgressStepContentType.iconLeft,
            size: ProgressStepSize.md,
          ),
          code: '''ProgressSteps(
  steps: steps,
  controller: controller,
  contentType: ProgressStepContentType.iconLeft,
)''',
        ),

        // ── Icon Top ──
        WidgetExample(
          title: 'Icon Top',
          preview: ProgressSteps(
            steps: _steps,
            controller: _controller,
            contentType: ProgressStepContentType.iconTop,
            size: ProgressStepSize.md,
          ),
          code: '''ProgressSteps(
  steps: steps,
  controller: controller,
  contentType: ProgressStepContentType.iconTop,
)''',
        ),

        // ── Text Line ──
        WidgetExample(
          title: 'Text Line',
          preview: ProgressSteps(
            steps: _steps,
            controller: _controller,
            contentType: ProgressStepContentType.textLine,
            size: ProgressStepSize.md,
          ),
          code: '''ProgressSteps(
  steps: steps,
  controller: controller,
  contentType: ProgressStepContentType.textLine,
)''',
        ),

        // ── Featured Icon Left ──
        WidgetExample(
          title: 'Featured Icon Left',
          preview: ProgressSteps(
            steps: _steps,
            controller: _controller,
            contentType: ProgressStepContentType.featuredIconLeft,
            size: ProgressStepSize.md,
          ),
          code: '''ProgressSteps(
  steps: steps,
  controller: controller,
  contentType: ProgressStepContentType.featuredIconLeft,
)''',
        ),

        // ── Featured Icon Top ──
        WidgetExample(
          title: 'Featured Icon Top',
          preview: ProgressSteps(
            steps: _steps,
            controller: _controller,
            contentType: ProgressStepContentType.featuredIconTop,
            size: ProgressStepSize.md,
          ),
          code: '''ProgressSteps(
  steps: steps,
  controller: controller,
  contentType: ProgressStepContentType.featuredIconTop,
)''',
        ),

        // ── Sizes ──
        const SubSectionTitle('Size Variants'),
        WidgetExample(
          title: 'Small',
          preview: ProgressSteps(
            steps: _steps,
            controller: _controller,
            contentType: ProgressStepContentType.iconLeft,
            size: ProgressStepSize.sm,
          ),
          code: '''ProgressSteps(
  size: ProgressStepSize.sm,
  contentType: ProgressStepContentType.iconLeft,
  ...
)''',
        ),
        WidgetExample(
          title: 'Large',
          preview: ProgressSteps(
            steps: _steps,
            controller: _controller,
            contentType: ProgressStepContentType.iconLeft,
            size: ProgressStepSize.lg,
          ),
          code: '''ProgressSteps(
  size: ProgressStepSize.lg,
  contentType: ProgressStepContentType.iconLeft,
  ...
)''',
        ),

        // ── Interactive Navigation ──
        const SubSectionTitle('Interactive Navigation'),
        WidgetExample(
          title: 'ProgressSteps with navigation buttons',
          preview: StatefulBuilder(
            builder: (context, setInnerState) {
              return Column(
                children: [
                  ListenableBuilder(
                    listenable: _controller,
                    builder: (context, _) => ProgressSteps(
                      steps: _steps,
                      controller: _controller,
                      contentType: ProgressStepContentType.iconTop,
                      size: ProgressStepSize.md,
                    ),
                  ),
                  const SizedBox(height: AppSpacing.xl),
                  ListenableBuilder(
                    listenable: _controller,
                    builder: (context, _) => Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        SecondaryButton.sm(
                          onPressed: _controller.isFirstStep
                              ? null
                              : () => _controller.previousStep(),
                          child: const Text('Previous'),
                        ),
                        const SizedBox(width: AppSpacing.md),
                        PrimaryButton.sm(
                          onPressed: _controller.isLastStep
                              ? null
                              : () => _controller.nextStep(),
                          child: Text(_controller.isLastStep ? 'Done' : 'Next'),
                        ),
                      ],
                    ),
                  ),
                ],
              );
            },
          ),
          code: '''final controller = ProgressStepController(length: 4, initialStep: 0);

ProgressSteps(
  steps: steps,
  controller: controller,
  contentType: ProgressStepContentType.iconTop,
)

// Navigate:
controller.nextStep();
controller.previousStep();
controller.setCurrentStep(2);''',
        ),

        // ── ProgressStepsView ──
        const SubSectionTitle('ProgressStepsView (with page content)'),
        WidgetExample(
          title: 'ProgressSteps + ProgressStepsView',
          preview: SizedBox(
            height: 400,
            child: Column(
              children: [
                ListenableBuilder(
                  listenable: _viewController,
                  builder: (context, _) => ProgressSteps(
                    steps: const [
                      ProgressStep(label: Text('Step 1')),
                      ProgressStep(label: Text('Step 2')),
                      ProgressStep(label: Text('Step 3')),
                    ],
                    controller: _viewController,
                    contentType: ProgressStepContentType.iconOnly,
                  ),
                ),
                const SizedBox(height: AppSpacing.lg),
                Expanded(
                  child: ProgressStepsView(
                    controller: _viewController,
                    children: const [
                      Center(child: Text('Step 1 Content – Account Setup')),
                      Center(child: Text('Step 2 Content – Preferences')),
                      Center(child: Text('Step 3 Content – Confirmation')),
                    ],
                  ),
                ),
                const SizedBox(height: AppSpacing.md),
                ListenableBuilder(
                  listenable: _viewController,
                  builder: (context, _) => Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      SecondaryButton.sm(
                        onPressed: _viewController.isFirstStep
                            ? null
                            : () => _viewController.previousStep(),
                        child: const Text('Back'),
                      ),
                      const SizedBox(width: AppSpacing.md),
                      PrimaryButton.sm(
                        onPressed: _viewController.isLastStep
                            ? null
                            : () => _viewController.nextStep(),
                        child: const Text('Continue'),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          code: '''final controller = ProgressStepController(length: 3);

ProgressSteps(
  steps: steps,
  controller: controller,
  contentType: ProgressStepContentType.iconOnly,
)

ProgressStepsView(
  controller: controller,
  children: [
    Center(child: Text('Step 1 Content')),
    Center(child: Text('Step 2 Content')),
    Center(child: Text('Step 3 Content')),
  ],
)''',
        ),
      ],
    );
  }
}
