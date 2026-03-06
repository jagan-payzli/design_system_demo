import 'package:flutter/material.dart';
import 'package:design_system/design_system.dart';
import 'showcase_helper.dart';

class TableShowcase extends StatefulWidget {
  const TableShowcase({super.key});

  @override
  State<TableShowcase> createState() => _TableShowcaseState();
}

class _TableShowcaseState extends State<TableShowcase> {
  int _selectedPage = 0;

  final List<String> _columns = const ['Name', 'Role', 'Email', 'Status'];
  final List<List<String>> _rows = const [
    ['Alice Johnson', 'Admin', 'alice@example.com', 'Active'],
    ['Bob Smith', 'Editor', 'bob@example.com', 'Active'],
    ['Carol White', 'Viewer', 'carol@example.com', 'Inactive'],
    ['Dave Brown', 'Editor', 'dave@example.com', 'Active'],
    ['Eve Davis', 'Admin', 'eve@example.com', 'Active'],
  ];

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // ── Basic Table with Builder ──
        WidgetExample(
          title: 'Basic TableX (builder)',
          preview: SizedBox(
            height: 400,
            child: TableX(
              columnCount: _columns.length,
              rowCount: _rows.length,
              header: (context, column) => TableXCell.header(
                child: Text(_columns[column]),
              ),
              cellBuilder: (context, vicinity) {
                final row = vicinity.row;
                final col = vicinity.column;
                return TableXCell(child: Text(_rows[row][col]));
              },
              columnSpanExtent: (col) => const FractionalTableSpanExtent(1 / 4),
            ),
          ),
          code: '''TableX(
  columnCount: columns.length,
  rowCount: rows.length,
  header: (context, column) => TableXCell.header(
    child: Text(columns[column]),
  ),
  cellBuilder: (context, vicinity) => TableXCell(
    child: Text(rows[vicinity.row][vicinity.column]),
  ),
  columnSpanExtent: (col) => FractionalTableSpanExtent(1 / 4),
)''',
        ),

        // ── Table with Pagination ──
        WidgetExample(
          title: 'TableX with Pagination',
          preview: SizedBox(
            height: 460,
            child: TableX(
              columnCount: _columns.length,
              rowCount: _rows.length,
              totalRowCount: 50,
              selectedPage: _selectedPage,
              rowsPerPage: 5,
              onPageChanged: (p) => setState(() => _selectedPage = p),
              header: (context, column) => TableXCell.header(
                child: Text(_columns[column]),
              ),
              cellBuilder: (context, vicinity) {
                final row = vicinity.row;
                final col = vicinity.column;
                return TableXCell(child: Text(_rows[row][col]));
              },
              columnSpanExtent: (col) => const FractionalTableSpanExtent(1 / 4),
            ),
          ),
          code: '''TableX(
  columnCount: columns.length,
  rowCount: rows.length,
  totalRowCount: 50,
  selectedPage: selectedPage,
  rowsPerPage: 5,
  onPageChanged: (p) => setState(() => selectedPage = p),
  header: (context, col) => TableXCell.header(child: Text(columns[col])),
  cellBuilder: (ctx, v) => TableXCell(child: Text(rows[v.row][v.column])),
)''',
        ),

        // ── TableX.list ──
        WidgetExample(
          title: 'TableX.list (explicit rows)',
          preview: SizedBox(
            height: 350,
            child: TableX.list(
              header: _columns.map(
                (h) => TableXCell.header(child: Text(h)),
              ),
              children: _rows.map(
                (row) => [
                  ...row.map((cell) => TableXCell(child: Text(cell))),
                  const TableXCell(child: SizedBox.shrink()), // dummy cell removed by TableX.list internally
                ],
              ),
            ),
          ),
          code: '''TableX.list(
  header: columns.map(
    (h) => TableXCell.header(child: Text(h)),
  ),
  children: rows.map(
    (row) => row.map(
      (cell) => TableXCell(child: Text(cell)),
    ),
  ),
)''',
        ),

        // ── Cell Variants ──
        const SubSectionTitle('TableXCell Variants'),
        WidgetExample(
          title: 'Tag & Avatar Cells',
          preview: SizedBox(
            height: 200,
            child: TableX.list(
              header: const ['Widget', 'Preview']
                  .map((h) => TableXCell.header(child: Text(h))),
              children: [
                [
                  const TableXCell(child: Text('Tag Cell')),
                  TableXCell.tag(tags: const ['Active', 'Beta']),
                  const TableXCell(child: SizedBox.shrink()), // dummy cell removed by TableX.list internally
                ],
                [
                  const TableXCell(child: Text('Avatar Cell')),
                  TableXCell.avatar(value: 'Alice Johnson'),
                  const TableXCell(child: SizedBox.shrink()), // dummy cell removed by TableX.list internally
                ],
              ],
            ),
          ),
          code: '''TableXCell.tag(tags: ['Active', 'Beta'])

TableXCell.avatar(value: 'Alice Johnson')''',
        ),

        // ── Pinned Columns ──
        WidgetExample(
          title: 'Pinned Columns',
          preview: SizedBox(
            height: 300,
            child: TableX(
              columnCount: 6,
              rowCount: 4,
              pinnedColumnCount: 1,
              header: (context, column) => TableXCell.header(
                child: Text('Col $column'),
              ),
              cellBuilder: (context, vicinity) {
                final row = vicinity.row;
                final col = vicinity.column;
                return TableXCell(child: Text('R$row C$col'));
              },
              columnSpanExtent: (col) => const FixedTableSpanExtent(150),
            ),
          ),
          code: '''TableX(
  columnCount: 6,
  rowCount: 4,
  pinnedColumnCount: 1,
  header: (ctx, col) => TableXCell.header(child: Text('Col \$col')),
  cellBuilder: (ctx, v) => TableXCell(
    child: Text('R\${v.row} C\${v.column}'),
  ),
  columnSpanExtent: (col) => FixedTableSpanExtent(150),
)''',
        ),

        // ── Loading State ──
        WidgetExample(
          title: 'Loading State (skeleton)',
          preview: SizedBox(
            height: 300,
            child: TableX(
              columnCount: 3,
              rowCount: 3,
              isLoading: true,
              header: (context, column) =>
                  TableXCell.header(child: Text('Column $column')),
              cellBuilder: (context, vicinity) {
                final row = vicinity.row;
                return TableXCell(child: Text('Data $row'));
              },
              columnSpanExtent: (col) => const FractionalTableSpanExtent(1 / 3),
            ),
          ),
          code: '''TableX(
  columnCount: 3,
  rowCount: 3,
  isLoading: true,
  ...
)''',
        ),

        // ── ShrinkWrap ──
        WidgetExample(
          title: 'ShrinkWrap Table',
          preview: TableX(
            columnCount: 3,
            rowCount: 2,
            shrinkWrap: true,
            showPagination: false,
            header: (context, column) =>
                TableXCell.header(child: Text(['Name', 'Age', 'City'][column])),
            cellBuilder: (context, vicinity) {
              final List<List<String>> data = const [
                ['John', '28', 'NYC'],
                ['Jane', '34', 'LA'],
              ];
              final row = vicinity.row;
              final col = vicinity.column;
              return TableXCell(child: Text(data[row][col]));
            },
            columnSpanExtent: (col) => const FractionalTableSpanExtent(1 / 3),
          ),
          code: '''TableX(
  columnCount: 3,
  rowCount: 2,
  shrinkWrap: true,
  showPagination: false,
  header: (ctx, col) => TableXCell.header(child: Text(headers[col])),
  cellBuilder: (ctx, v) => TableXCell(child: Text(data[v.row][v.column])),
)''',
        ),
      ],
    );
  }
}
