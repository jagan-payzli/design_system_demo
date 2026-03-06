import 'package:flutter/material.dart';
import 'package:design_system/design_system.dart';
import 'showcase_helper.dart';

class DatePickerShowcase extends StatefulWidget {
  const DatePickerShowcase({super.key});

  @override
  State<DatePickerShowcase> createState() => _DatePickerShowcaseState();
}

class _DatePickerShowcaseState extends State<DatePickerShowcase> {
  List<DateTime> _singleDates = [];
  List<DateTime> _rangeDates = [];
  List<DateTime> _multiDates = [];

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // ── Single Date Picker ──
        WidgetExample(
          title: 'Single Date Picker',
          preview: DatePicker(
            selectedDates: _singleDates,
            pickerType: DatePickerType.single,
            onApply: (dates) => setState(() => _singleDates = dates),
          ),
          code: '''DatePicker(
  selectedDates: selectedDates,
  pickerType: DatePickerType.single,
  onApply: (dates) => setState(() => selectedDates = dates),
)''',
        ),

        // ── Range Date Picker ──
        WidgetExample(
          title: 'Range Date Picker',
          preview: DatePicker(
            selectedDates: _rangeDates,
            pickerType: DatePickerType.range,
            onApply: (dates) => setState(() => _rangeDates = dates),
          ),
          code: '''DatePicker(
  selectedDates: selectedDates,
  pickerType: DatePickerType.range,
  onApply: (dates) => setState(() => selectedDates = dates),
)''',
        ),

        // ── Multi Date Picker ──
        WidgetExample(
          title: 'Multi-Select Date Picker',
          preview: DatePicker(
            selectedDates: _multiDates,
            pickerType: DatePickerType.multi,
            onApply: (dates) => setState(() => _multiDates = dates),
          ),
          code: '''DatePicker(
  selectedDates: selectedDates,
  pickerType: DatePickerType.multi,
  onApply: (dates) => setState(() => selectedDates = dates),
)''',
        ),

        // ── Without Quick Select ──
        WidgetExample(
          title: 'Range Picker – No Quick Select',
          preview: DatePicker(
            pickerType: DatePickerType.range,
            showQuickSelect: false,
            onApply: (_) {},
          ),
          code: '''DatePicker(
  pickerType: DatePickerType.range,
  showQuickSelect: false,
  onApply: (dates) {},
)''',
        ),

        // ── Dialog Mode Enabled ──
        WidgetExample(
          title: 'Dialog Mode (always dialog)',
          preview: DatePicker(
            dialogMode: DialogMode.enabled,
            pickerType: DatePickerType.single,
            onApply: (_) {},
          ),
          code: '''DatePicker(
  dialogMode: DialogMode.enabled,
  pickerType: DatePickerType.single,
  onApply: (dates) {},
)''',
        ),

        // ── With Date Constraints ──
        WidgetExample(
          title: 'With Min / Max Date',
          preview: DatePicker(
            pickerType: DatePickerType.single,
            firstDate: DateTime.now().subtract(const Duration(days: 30)),
            lastDate: DateTime.now().add(const Duration(days: 30)),
            onApply: (_) {},
          ),
          code: '''DatePicker(
  pickerType: DatePickerType.single,
  firstDate: DateTime.now().subtract(Duration(days: 30)),
  lastDate: DateTime.now().add(Duration(days: 30)),
  onApply: (dates) {},
)''',
        ),

        // ── Inline Calendar Widget ──
        const SubSectionTitle('Inline Calendar Widget'),
        WidgetExample(
          title: 'CalenderWidget (inline, non-dialog)',
          preview: SizedBox(
            height: 380,
            child: CalenderWidget(
              isDialog: false,
              isCompact: true,
              showQuickSelect: false,
              onChange: (_) {},
            ),
          ),
          code: '''CalenderWidget(
  isDialog: false,
  isCompact: true,
  showQuickSelect: false,
  onChange: (dates) {},
)''',
        ),

        // ── Custom Translations ──
        WidgetExample(
          title: 'Custom Translations (Spanish labels)',
          preview: DatePicker(
            pickerType: DatePickerType.range,
            translations: const CalenderTranslations(
              today: 'Hoy',
              yesterday: 'Ayer',
              thisWeek: 'Esta semana',
              lastWeek: 'Semana pasada',
              apply: 'Aplicar',
              cancel: 'Cancelar',
              startDate: 'Fecha inicio',
              endDate: 'Fecha fin',
            ),
            onApply: (_) {},
          ),
          code: '''DatePicker(
  pickerType: DatePickerType.range,
  translations: CalenderTranslations(
    today: 'Hoy',
    yesterday: 'Ayer',
    thisWeek: 'Esta semana',
    lastWeek: 'Semana pasada',
    apply: 'Aplicar',
    cancel: 'Cancelar',
    startDate: 'Fecha inicio',
    endDate: 'Fecha fin',
  ),
  onApply: (dates) {},
)''',
        ),
      ],
    );
  }
}
