import 'package:flutter/material.dart';
import 'package:design_system/design_system.dart';
import 'showcase_helper.dart';

class FileUploadShowcase extends StatelessWidget {
  const FileUploadShowcase({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // ── Single File Upload ──
        WidgetExample(
          title: 'Single File Upload',
          preview: FileUpload(
            controller: FakeFileUploadController(),
            subText: 'SVG, PNG, JPG or GIF (max. 800×400px)',
          ),
          code: '''FileUpload(
  controller: FakeFileUploadController(),
  subText: 'SVG, PNG, JPG or GIF (max. 800×400px)',
)''',
        ),

        // ── Multi-File Upload ──
        WidgetExample(
          title: 'Multi-File Upload',
          preview: FileUpload(
            controller: FakeFileUploadController(),
            allowMultiple: true,
            subText: 'Upload multiple files at once',
          ),
          code: '''FileUpload(
  controller: FakeFileUploadController(),
  allowMultiple: true,
  subText: 'Upload multiple files at once',
)''',
        ),

        // ── Expanded Upload ──
        WidgetExample(
          title: 'Expanded (full width)',
          preview: FileUpload(
            controller: FakeFileUploadController(),
            expanded: true,
            subText: 'PDF, DOC up to 10MB',
          ),
          code: '''FileUpload(
  controller: FakeFileUploadController(),
  expanded: true,
  subText: 'PDF, DOC up to 10MB',
)''',
        ),

        // ── Custom Translations ──
        WidgetExample(
          title: 'Custom Translations',
          preview: FileUpload(
            controller: FakeFileUploadController(),
            translations: const FileUploadTranslations(
              clickToUpload: 'Subir archivo',
              orDragAndDrop: ' o arrastrar y soltar',
              unsupportedFile: 'Archivo no soportado',
            ),
            subText: 'Archivos hasta 5MB',
          ),
          code: '''FileUpload(
  controller: FakeFileUploadController(),
  translations: FileUploadTranslations(
    clickToUpload: 'Subir archivo',
    orDragAndDrop: ' o arrastrar y soltar',
    unsupportedFile: 'Archivo no soportado',
  ),
)''',
        ),
      ],
    );
  }
}
