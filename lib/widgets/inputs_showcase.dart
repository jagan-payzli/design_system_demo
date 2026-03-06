import 'package:flutter/material.dart';
import 'package:design_system/design_system.dart';
import 'showcase_helper.dart';

class InputsShowcase extends StatefulWidget {
  const InputsShowcase({super.key});

  @override
  State<InputsShowcase> createState() => _InputsShowcaseState();
}

class _InputsShowcaseState extends State<InputsShowcase> {
  final _textController = TextEditingController();
  final _emailController = TextEditingController();
  final _numberController = TextEditingController();
  final _phoneController = TextEditingController();
  final _websiteController = TextEditingController();
  final _textareaController = TextEditingController();
  final _amountController = TextEditingController();
  final _obscureController = TextEditingController();
  final _cardController = TextEditingController();

  @override
  void dispose() {
    _textController.dispose();
    _emailController.dispose();
    _numberController.dispose();
    _phoneController.dispose();
    _websiteController.dispose();
    _textareaController.dispose();
    _amountController.dispose();
    _obscureController.dispose();
    _cardController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SubSectionTitle('Text Input'),
        _textInputExamples(),
        const SubSectionTitle('Number Input'),
        _numberInputExamples(),
        const SubSectionTitle('Email Input'),
        _emailInputExamples(),
        const SubSectionTitle('Card Input'),
        _cardInputExamples(),
        const SubSectionTitle('Phone Input'),
        _phoneInputExamples(),
        const SubSectionTitle('Website Input'),
        _websiteInputExamples(),
        const SubSectionTitle('TextArea Input'),
        _textareaInputExamples(),
        const SubSectionTitle('Amount Input'),
        _amountInputExamples(),
        const SubSectionTitle('Obscure Input'),
        _obscureInputExamples(),
      ],
    );
  }

  Widget _textInputExamples() {
    return Column(
      children: [
        WidgetExample(
          title: 'Basic with Label & Hint',
          preview: Column(
            children: [
              TextInput.sm(
                controller: _textController,
                label: const Text('Full Name'),
                hint: const Text('Enter your legal name'),
                placeholderText: 'John Doe',
              ),
              const SizedBox(height: AppSpacing.xl),
              TextInput.md(
                label: const Text('Full Name (md)'),
                placeholderText: 'John Doe',
              ),
            ],
          ),
          code: '''TextInput.sm(
  controller: controller,
  label: const Text('Full Name'),
  hint: const Text('Enter your legal name'),
  placeholderText: 'John Doe',
)''',
        ),
        WidgetExample(
          title: 'With Leading/Trailing, Tooltip, Disabled & ReadOnly',
          preview: Column(
            children: [
              TextInput.md(
                label: const Text('Search'),
                placeholderText: 'Search...',
                leading: AppIcon(AppIcons.magnifyingGlass(), size: 20),
                trailing: AppIcon(AppIcons.x(), size: 20),
              ),
              const SizedBox(height: AppSpacing.xl),
              TextInput.md(
                label: const Text('With Tooltip'),
                placeholderText: 'Hover the label icon',
                tooltipText: 'This is a tooltip message',
              ),
              const SizedBox(height: AppSpacing.xl),
              TextInput.md(
                label: const Text('Disabled Input'),
                placeholderText: 'Cannot type here',
                enabled: false,
              ),
              const SizedBox(height: AppSpacing.xl),
              TextInput.md(
                label: const Text('Read Only'),
                placeholderText: 'Read only value',
                readOnly: true,
              ),
            ],
          ),
          code: '''TextInput.md(
  label: const Text('Search'),
  placeholderText: 'Search...',
  leading: AppIcon(AppIcons.magnifyingGlass(), size: 20),
  trailing: AppIcon(AppIcons.x(), size: 20),
)

TextInput.md(
  label: const Text('Disabled Input'),
  enabled: false,
)

TextInput.md(
  label: const Text('Read Only'),
  readOnly: true,
)''',
        ),
        WidgetExample(
          title: 'With Validation',
          preview: TextInput.md(
            label: const Text('Required Field'),
            placeholderText: 'This field is required',
            validators: [
              ValidatorFactory.createBlankValidator('This field cannot be empty'),
            ],
            autovalidateMode: AutovalidateMode.onUserInteraction,
          ),
          code: '''TextInput.md(
  label: const Text('Required Field'),
  placeholderText: 'This field is required',
  validators: [
    ValidatorFactory.createBlankValidator('This field cannot be empty'),
  ],
  autovalidateMode: AutovalidateMode.onUserInteraction,
)''',
        ),
      ],
    );
  }

  Widget _numberInputExamples() {
    return Column(
      children: [
        WidgetExample(
          title: 'Basic Number Input',
          preview: Column(
            children: [
              NumberInput.sm(
                controller: _numberController,
                label: const Text('Quantity'),
                placeholderText: '0',
              ),
              const SizedBox(height: AppSpacing.xl),
              NumberInput.md(
                label: const Text('Quantity (md)'),
                placeholderText: '0',
              ),
            ],
          ),
          code: '''NumberInput.sm(
  controller: controller,
  label: const Text('Quantity'),
  placeholderText: '0',
)''',
        ),
        WidgetExample(
          title: 'Decimal Control & Max Value',
          preview: Column(
            children: [
              NumberInput.md(
                label: const Text('No Decimals'),
                placeholderText: '0',
                allowDecimal: false,
              ),
              const SizedBox(height: AppSpacing.xl),
              NumberInput.md(
                label: const Text('Max 2 Decimals, Max Value 100'),
                placeholderText: '0.00',
                maxDigitsAfterDecimal: 2,
                maxValue: 100,
              ),
            ],
          ),
          code: '''NumberInput.md(
  label: const Text('No Decimals'),
  allowDecimal: false,
)

NumberInput.md(
  label: const Text('Max 2 Decimals, Max Value 100'),
  maxDigitsAfterDecimal: 2,
  maxValue: 100,
)''',
        ),
      ],
    );
  }

  Widget _emailInputExamples() {
    return WidgetExample(
      title: 'Email Input with Validation',
      preview: Column(
        children: [
          EmailInput.sm(
            controller: _emailController,
            label: const Text('Email Address'),
            placeholderText: 'name@example.com',
          ),
          const SizedBox(height: AppSpacing.xl),
          EmailInput.md(
            label: const Text('Email (md) with Validation'),
            placeholderText: 'name@example.com',
            validators: [
              ValidatorFactory.createBlankValidator(),
              ValidatorFactory.createEmailValidator(),
            ],
            autovalidateMode: AutovalidateMode.onUserInteraction,
          ),
        ],
      ),
      code: '''EmailInput.md(
  label: const Text('Email Address'),
  placeholderText: 'name@example.com',
  validators: [
    ValidatorFactory.createBlankValidator(),
    ValidatorFactory.createEmailValidator(),
  ],
  autovalidateMode: AutovalidateMode.onUserInteraction,
)''',
    );
  }

  Widget _cardInputExamples() {
    return WidgetExample(
      title: 'Card Input',
      preview: Column(
        children: [
          CardInput.sm(
            controller: _cardController,
            label: const Text('Card Number'),
            placeholderText: '0000 0000 0000 0000',
          ),
          const SizedBox(height: AppSpacing.xl),
          CardInput.md(
            label: const Text('Card Number (md)'),
            placeholderText: '0000 0000 0000 0000',
          ),
        ],
      ),
      code: '''CardInput.md(
  label: const Text('Card Number'),
  placeholderText: '0000 0000 0000 0000',
)''',
    );
  }

  Widget _phoneInputExamples() {
    return WidgetExample(
      title: 'Phone Input with Country Code',
      preview: Column(
        children: [
          PhoneInput.sm(
            controller: _phoneController,
            label: const Text('Phone Number'),
            placeholderText: '(555) 123-4567',
            initialCountryCode: '+1',
          ),
          const SizedBox(height: AppSpacing.xl),
          PhoneInput.md(
            label: const Text('Phone (md)'),
            placeholderText: '(555) 123-4567',
            initialCountryCode: '+1',
            onCountryCodeChanged: (code) {},
          ),
        ],
      ),
      code: '''PhoneInput.md(
  label: const Text('Phone Number'),
  placeholderText: '(555) 123-4567',
  initialCountryCode: '+1',
  onCountryCodeChanged: (code) {
    // Handle country code change
  },
)''',
    );
  }

  Widget _websiteInputExamples() {
    return WidgetExample(
      title: 'Website Input',
      preview: Column(
        children: [
          WebsiteInput.sm(
            controller: _websiteController,
            label: const Text('Website URL'),
            placeholderText: 'www.example.com',
          ),
          const SizedBox(height: AppSpacing.xl),
          WebsiteInput.md(
            label: const Text('Website (md) with Validation'),
            placeholderText: 'www.example.com',
            validators: [
              ValidatorFactory.createWebsiteValidator(),
            ],
            autovalidateMode: AutovalidateMode.onUserInteraction,
          ),
        ],
      ),
      code: '''WebsiteInput.md(
  label: const Text('Website URL'),
  placeholderText: 'www.example.com',
  validators: [
    ValidatorFactory.createWebsiteValidator(),
  ],
  autovalidateMode: AutovalidateMode.onUserInteraction,
)''',
    );
  }

  Widget _textareaInputExamples() {
    return WidgetExample(
      title: 'TextArea Input',
      preview: Column(
        children: [
          TextAreaInput.sm(
            controller: _textareaController,
            label: const Text('Description'),
            placeholderText: 'Enter a detailed description...',
            hint: const Text('Max 500 characters'),
          ),
          const SizedBox(height: AppSpacing.xl),
          TextAreaInput.md(
            label: const Text('Notes (md, 6 lines)'),
            placeholderText: 'Enter notes...',
            maxLines: 6,
          ),
        ],
      ),
      code: '''TextAreaInput.md(
  label: const Text('Description'),
  placeholderText: 'Enter a detailed description...',
  hint: const Text('Max 500 characters'),
  maxLines: 6,
)''',
    );
  }

  Widget _amountInputExamples() {
    return WidgetExample(
      title: 'Amount Input with Currency Code',
      preview: Column(
        children: [
          AmountInput.sm(
            controller: _amountController,
            label: const Text('Payment Amount'),
            placeholderText: '0.00',
            initialCurrencyCode: 'USD',
          ),
          const SizedBox(height: AppSpacing.xl),
          AmountInput.md(
            label: const Text('Amount (md)'),
            placeholderText: '0.00',
            initialCurrencyCode: 'USD',
            maxDigitsAfterDecimal: 2,
            maxDigitsBeforeDecimal: 8,
            onCurrencyCodeChanged: (code) {},
          ),
        ],
      ),
      code: '''AmountInput.md(
  label: const Text('Payment Amount'),
  placeholderText: '0.00',
  initialCurrencyCode: 'USD',
  maxDigitsAfterDecimal: 2,
  onCurrencyCodeChanged: (code) {
    // Handle currency code change
  },
)''',
    );
  }

  Widget _obscureInputExamples() {
    return WidgetExample(
      title: 'Obscure (Password) Input',
      preview: Column(
        children: [
          ObscureInput.sm(
            controller: _obscureController,
            label: const Text('Password'),
            placeholderText: 'Enter your password',
          ),
          const SizedBox(height: AppSpacing.xl),
          ObscureInput.md(
            label: const Text('Password (md)'),
            placeholderText: 'Enter your password',
            hint: const Text('Must be at least 8 characters'),
          ),
        ],
      ),
      code: '''ObscureInput.md(
  label: const Text('Password'),
  placeholderText: 'Enter your password',
  hint: const Text('Must be at least 8 characters'),
)''',
    );
  }
}
