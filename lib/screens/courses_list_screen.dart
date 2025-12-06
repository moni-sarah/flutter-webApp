import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import 'create_course_wizard.dart';

class CoursesListScreen extends StatelessWidget {
  const CoursesListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: AppTheme.backgroundLight,
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Gestion des Cours',
                    style: Theme.of(context).textTheme.headlineLarge?.copyWith(
                          fontWeight: FontWeight.bold,
                          color: AppTheme.textDark,
                        ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Créez et gérez vos cours de langue',
                    style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                          color: Colors.grey.shade600,
                        ),
                  ),
                ],
              ),
              FilledButton.icon(
                onPressed: () {
                  Navigator.of(context).push(
                    MaterialPageRoute(
                      builder: (_) => const CreateCourseWizard(),
                    ),
                  );
                },
                icon: const Icon(Icons.add),
                label: const Text('Nouveau cours'),
              ),
            ],
          ),
          const SizedBox(height: 24),
          
          // Courses Table
          Expanded(
            child: Card(
              child: _CoursesTable(),
            ),
          ),
        ],
      ),
    );
  }
}

class _CoursesTable extends StatefulWidget {
  @override
  State<_CoursesTable> createState() => _CoursesTableState();
}

class _CoursesTableState extends State<_CoursesTable> {
  int _rowsPerPage = 10;
  int _sortColumnIndex = 0;
  bool _sortAscending = true;

  // Mock data
  final List<Map<String, dynamic>> _courses = [
    {
      'name': 'Lingala-French Débutant',
      'languages': 'Lingala → Français',
      'levels': 6,
      'status': 'Publié',
      'statusColor': AppTheme.primaryOrange,
    },
    {
      'name': 'Kikongo-French Intermédiaire',
      'languages': 'Kikongo → Français',
      'levels': 4,
      'status': 'Brouillon',
      'statusColor': AppTheme.secondaryOrange,
    },
    {
      'name': 'Lingala-French Avancé',
      'languages': 'Lingala → Français',
      'levels': 6,
      'status': 'Publié',
      'statusColor': AppTheme.primaryOrange,
    },
  ];

  @override
  Widget build(BuildContext context) {
    return PaginatedDataTable(
      header: const Text('Liste des cours'),
      rowsPerPage: _rowsPerPage,
      onRowsPerPageChanged: (value) {
        setState(() => _rowsPerPage = value ?? 10);
      },
      sortColumnIndex: _sortColumnIndex,
      sortAscending: _sortAscending,
      columns: [
        DataColumn(
          label: const Text('Nom'),
          onSort: (columnIndex, ascending) {
            setState(() {
              _sortColumnIndex = columnIndex;
              _sortAscending = ascending;
            });
          },
        ),
        const DataColumn(label: Text('Langues')),
        const DataColumn(label: Text('Niveaux')),
        const DataColumn(label: Text('Statut')),
        const DataColumn(label: Text('Actions')),
      ],
      source: _CoursesDataSource(_courses, context),
    );
  }
}

class _CoursesDataSource extends DataTableSource {
  final List<Map<String, dynamic>> _courses;
  final BuildContext context;

  _CoursesDataSource(this._courses, this.context);

  @override
  DataRow getRow(int index) {
    final course = _courses[index % _courses.length];
    return DataRow(
      cells: [
        DataCell(Text(course['name'])),
        DataCell(Text(course['languages'])),
        DataCell(Text('${course['levels']}')),
        DataCell(
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(
              color: (course['statusColor'] as Color).withOpacity(0.1),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Text(
              course['status'],
              style: TextStyle(
                color: course['statusColor'],
                fontWeight: FontWeight.w600,
                fontSize: 12,
              ),
            ),
          ),
        ),
        DataCell(
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              IconButton(
                icon: const Icon(Icons.edit_outlined, size: 20),
                onPressed: () {},
                tooltip: 'Modifier',
              ),
              IconButton(
                icon: const Icon(Icons.delete_outline, size: 20),
                onPressed: () {},
                tooltip: 'Supprimer',
                color: Colors.red,
              ),
            ],
          ),
        ),
      ],
    );
  }

  @override
  bool get isRowCountApproximate => false;

  @override
  int get rowCount => _courses.length * 3; // Mock more rows

  @override
  int get selectedRowCount => 0;
}

