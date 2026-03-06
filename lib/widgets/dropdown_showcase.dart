import 'package:flutter/material.dart';
import 'package:design_system/design_system.dart';
import 'showcase_helper.dart';

class DropdownShowcase extends StatefulWidget {
  const DropdownShowcase({super.key});

  @override
  State<DropdownShowcase> createState() => _DropdownShowcaseState();
}

class _DropdownShowcaseState extends State<DropdownShowcase> {
  final _items = [
    DropdownItem(value: 'apple', label: 'Apple'),
    DropdownItem(value: 'banana', label: 'Banana'),
    DropdownItem(value: 'cherry', label: 'Cherry'),
    DropdownItem(value: 'date', label: 'Date'),
    DropdownItem(value: 'elderberry', label: 'Elderberry'),
    DropdownItem(value: 'fig', label: 'Fig'),
  ];

  String? _selectedFruit;
  List<String> _selectedFruits = [];

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        WidgetExample(
          title: 'Single Select Dropdown',
          preview: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Dropdown<String>(
                items: _items,
                label: const Text('Fruit'),
                hint: const Text('Choose your favourite fruit'),
                placeholderText: 'Select a fruit',
                onSelect: (value) {
                  setState(() => _selectedFruit = value);
                },
              ),
              if (_selectedFruit != null)
                Padding(
                  padding: const EdgeInsets.only(top: AppSpacing.md),
                  child: Label(
                    type: LabelType.successPill,
                    child: Text('Selected: $_selectedFruit'),
                  ),
                ),
            ],
          ),
          code: '''Dropdown<String>(
  items: [
    DropdownItem(value: 'apple', label: 'Apple'),
    DropdownItem(value: 'banana', label: 'Banana'),
    DropdownItem(value: 'cherry', label: 'Cherry'),
  ],
  label: const Text('Fruit'),
  placeholderText: 'Select a fruit',
  onSelect: (value) {
    // Handle selection
  },
)''',
        ),
        WidgetExample(
          title: 'Multi-Select Dropdown',
          preview: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Dropdown<String>(
                items: _items,
                multiSelect: true,
                label: const Text('Fruits'),
                hint: const Text('Choose multiple fruits'),
                placeholderText: 'Select fruits',
                onMultiSelect: (values) {
                  setState(() {
                    _selectedFruits = values;
                  });
                },
              ),
              if (_selectedFruits.isNotEmpty)
                Padding(
                  padding: const EdgeInsets.only(top: AppSpacing.md),
                  child: Wrap(
                    spacing: AppSpacing.xs,
                    children: _selectedFruits
                        .map((f) => Label(
                              type: LabelType.brandPill,
                              size: BadgeSize.sm,
                              child: Text(f),
                            ))
                        .toList(),
                  ),
                ),
            ],
          ),
          code: '''Dropdown<String>(
  items: items,
  multiSelect: true,
  label: const Text('Fruits'),
  placeholderText: 'Select fruits',
  onMultiSelect: (values) {
    // Handle multi-selection
  },
)''',
        ),
        WidgetExample(
          title: 'With Search & Initial Selection',
          preview: Dropdown<String>(
            items: _items,
            enableSearch: true,
            label: const Text('Searchable Dropdown'),
            placeholderText: 'Type to search...',
            initialSelections: [
              DropdownItem(value: 'apple', label: 'Apple'),
            ],
            onSelect: (value) {},
          ),
          code: '''Dropdown<String>(
  items: items,
  enableSearch: true,
  label: const Text('Searchable Dropdown'),
  placeholderText: 'Type to search...',
  initialSelections: [
    DropdownItem(value: 'apple', label: 'Apple'),
  ],
  onSelect: (value) {},
)''',
        ),
        WidgetExample(
          title: 'With Leading Icon & Disabled',
          preview: Column(
            children: [
              Dropdown<String>(
                items: _items,
                label: const Text('With Icon'),
                placeholderText: 'Select...',
                leading: AppIcon(AppIcons.orange(), size: 20),
                onSelect: (value) {},
              ),
              const SizedBox(height: AppSpacing.xl),
              Dropdown<String>(
                items: _items,
                enabled: false,
                label: const Text('Disabled Dropdown'),
                placeholderText: 'Cannot interact',
                onSelect: (value) {},
              ),
            ],
          ),
          code: '''Dropdown<String>(
  items: items,
  enabled: false,
  label: const Text('Disabled Dropdown'),
  placeholderText: 'Cannot interact',
)''',
        ),
      ],
    );
  }
}
