import 'package:flutter/material.dart';
import 'package:design_system/design_system.dart';
import 'showcase_helper.dart';

class CheckboxesShowcase extends StatefulWidget {
  const CheckboxesShowcase({super.key});

  @override
  State<CheckboxesShowcase> createState() => _CheckboxesShowcaseState();
}

class _CheckboxesShowcaseState extends State<CheckboxesShowcase> {
  bool _xsChecked = false;
  bool _smChecked = true;
  bool? _tristateValue; // null = indeterminate

  String _radioValue = 'option1';

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SubSectionTitle('CheckBox'),
        WidgetExample(
          title: 'Sizes & States',
          preview: SizeVariantRow(
            children: [
              LabelledVariant(
                label: 'xs (${_xsChecked ? "✓" : "○"})',
                child: CheckBox.xs(
                  value: _xsChecked,
                  onChanged: (v) => setState(() => _xsChecked = v ?? false),
                ),
              ),
              LabelledVariant(
                label: 'sm (${_smChecked ? "✓" : "○"})',
                child: CheckBox.sm(
                  value: _smChecked,
                  onChanged: (v) => setState(() => _smChecked = v ?? false),
                ),
              ),
              LabelledVariant(
                label: 'disabled',
                child: CheckBox.sm(
                  value: true,
                  onChanged: null,
                ),
              ),
            ],
          ),
          code: '''CheckBox.sm(
  value: isChecked,
  onChanged: (value) {
    setState(() => isChecked = value ?? false);
  },
)''',
        ),
        WidgetExample(
          title: 'Tristate (Indeterminate)',
          preview: Row(
            children: [
              CheckBox.sm(
                value: _tristateValue,
                tristate: true,
                onChanged: (v) => setState(() => _tristateValue = v),
              ),
              const SizedBox(width: AppSpacing.md),
              Text(
                _tristateValue == null
                    ? 'Indeterminate'
                    : _tristateValue! ? 'Checked' : 'Unchecked',
              ),
            ],
          ),
          code: '''CheckBox.sm(
  value: tristateValue, // null = indeterminate
  tristate: true,
  onChanged: (value) {
    setState(() => tristateValue = value);
  },
)''',
        ),

        const SubSectionTitle('RadioCheck'),
        WidgetExample(
          title: 'Radio Group',
          preview: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _radioOption('option1', 'Option One'),
              const SizedBox(height: AppSpacing.md),
              _radioOption('option2', 'Option Two'),
              const SizedBox(height: AppSpacing.md),
              _radioOption('option3', 'Option Three'),
              const SizedBox(height: AppSpacing.lg),
              Label(
                type: LabelType.brandPill,
                child: Text('Selected: $_radioValue'),
              ),
            ],
          ),
          code: '''RadioCheck<String>(
  value: 'option1',
  groupValue: selectedValue,
  onChanged: (value) {
    setState(() => selectedValue = value);
  },
)''',
        ),
      ],
    );
  }

  Widget _radioOption(String value, String label) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        RadioCheck<String>(
          value: value,
          groupValue: _radioValue,
          onChanged: (v) => setState(() => _radioValue = v ?? _radioValue),
        ),
        const SizedBox(width: AppSpacing.md),
        Text(label),
      ],
    );
  }
}
