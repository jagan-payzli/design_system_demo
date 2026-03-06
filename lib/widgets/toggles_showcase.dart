import 'package:flutter/material.dart';
import 'package:design_system/design_system.dart';
import 'showcase_helper.dart';

class TogglesShowcase extends StatefulWidget {
  const TogglesShowcase({super.key});

  @override
  State<TogglesShowcase> createState() => _TogglesShowcaseState();
}

class _TogglesShowcaseState extends State<TogglesShowcase> {
  bool _xsValue = false;
  bool _smValue = true;
  final bool _disabledValue = true;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        WidgetExample(
          title: 'Toggle Sizes',
          preview: SizeVariantRow(
            children: [
              LabelledVariant(
                label: 'xs (${_xsValue ? "ON" : "OFF"})',
                child: Toggle.xs(
                  value: _xsValue,
                  onChanged: (v) => setState(() => _xsValue = v),
                ),
              ),
              LabelledVariant(
                label: 'sm (${_smValue ? "ON" : "OFF"})',
                child: Toggle.sm(
                  value: _smValue,
                  onChanged: (v) => setState(() => _smValue = v),
                ),
              ),
            ],
          ),
          code: '''Toggle.sm(
  value: isEnabled,
  onChanged: (value) {
    setState(() => isEnabled = value);
  },
)

Toggle.xs(
  value: isEnabled,
  onChanged: (value) {
    setState(() => isEnabled = value);
  },
)''',
        ),
        WidgetExample(
          title: 'Disabled Toggle',
          preview: SizeVariantRow(
            children: [
              LabelledVariant(
                label: 'disabled ON',
                child: Toggle.sm(
                  value: _disabledValue,
                  onChanged: null,
                ),
              ),
              LabelledVariant(
                label: 'disabled OFF',
                child: Toggle.sm(
                  value: false,
                  onChanged: null,
                ),
              ),
            ],
          ),
          code: '''// Disabled — pass null to onChanged
Toggle.sm(
  value: true,
  onChanged: null,
)''',
        ),
      ],
    );
  }
}
