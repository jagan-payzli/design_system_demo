import 'package:flutter/material.dart';
import 'package:design_system/design_system.dart';
import 'showcase_helper.dart';

class PaginationShowcase extends StatefulWidget {
  const PaginationShowcase({super.key});

  @override
  State<PaginationShowcase> createState() => _PaginationShowcaseState();
}

class _PaginationShowcaseState extends State<PaginationShowcase> {
  int _page1 = 0;
  int _page2 = 0;
  int _page3 = 0;
  int _page4 = 0;
  int _page5 = 0;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // ── Page (default) ──
        WidgetExample(
          title: 'Page — Circle Numbers',
          preview: Pagination(
            rowsPerPage: 10,
            rowCount: 100,
            selectedPage: _page1,
            numberShape: NumberShape.circle,
            paginationType: PaginationType.page,
            onPageChanged: (p) => setState(() => _page1 = p),
          ),
          code: '''Pagination(
  rowsPerPage: 10,
  rowCount: 100,
  selectedPage: selectedPage,
  numberShape: NumberShape.circle,
  paginationType: PaginationType.page,
  onPageChanged: (p) => setState(() => selectedPage = p),
)''',
        ),

        WidgetExample(
          title: 'Page — Square Numbers',
          preview: Pagination(
            rowsPerPage: 10,
            rowCount: 100,
            selectedPage: _page2,
            numberShape: NumberShape.square,
            paginationType: PaginationType.page,
            onPageChanged: (p) => setState(() => _page2 = p),
          ),
          code: '''Pagination(
  numberShape: NumberShape.square,
  paginationType: PaginationType.page,
  ...
)''',
        ),

        // ── Page Minimal ──
        WidgetExample(
          title: 'Page Minimal',
          preview: Pagination(
            rowsPerPage: 10,
            rowCount: 100,
            selectedPage: _page3,
            paginationType: PaginationType.pageMinimal,
            onPageChanged: (p) => setState(() => _page3 = p),
          ),
          code: '''Pagination(
  rowsPerPage: 10,
  rowCount: 100,
  selectedPage: selectedPage,
  paginationType: PaginationType.pageMinimal,
  onPageChanged: (p) => setState(() => selectedPage = p),
)''',
        ),

        // ── Card ──
        WidgetExample(
          title: 'Card Pagination',
          preview: Pagination(
            rowsPerPage: 10,
            rowCount: 100,
            selectedPage: _page4,
            paginationType: PaginationType.card,
            onPageChanged: (p) => setState(() => _page4 = p),
          ),
          code: '''Pagination(
  paginationType: PaginationType.card,
  ...
)''',
        ),

        // ── Button Group ──
        WidgetExample(
          title: 'Button Group Pagination',
          preview: Pagination(
            rowsPerPage: 10,
            rowCount: 100,
            selectedPage: _page5,
            paginationType: PaginationType.buttonGroup,
            onPageChanged: (p) => setState(() => _page5 = p),
          ),
          code: '''Pagination(
  paginationType: PaginationType.buttonGroup,
  ...
)''',
        ),

        // ── Alignment Variants ──
        const SubSectionTitle('Alignment Variants'),
        WidgetExample(
          title: 'Left Aligned',
          preview: Pagination(
            rowsPerPage: 10,
            rowCount: 50,
            selectedPage: 0,
            paginationAlignment: PaginationAlignment.left,
            onPageChanged: (_) {},
          ),
          code: '''Pagination(
  paginationAlignment: PaginationAlignment.left,
  ...
)''',
        ),
        WidgetExample(
          title: 'Right Aligned',
          preview: Pagination(
            rowsPerPage: 10,
            rowCount: 50,
            selectedPage: 0,
            paginationAlignment: PaginationAlignment.right,
            onPageChanged: (_) {},
          ),
          code: '''Pagination(
  paginationAlignment: PaginationAlignment.right,
  ...
)''',
        ),
      ],
    );
  }
}
