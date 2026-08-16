/*
===============================================================================
 BizSoft Frontend Framework
===============================================================================

 File Name    : department_list_page.dart
 Purpose      : Department list page linked from Common Setup menu.
 Company      : BizSoft Systems
 Created By   : BizSoft Frontend Framework Team

 Notes        :
 - This is a common framework widget or source file.
 - Do not add FAR, HR, Partner, or module-specific business logic here unless this file is inside a module folder.
 - Use Theme.of(context) to support future theme changes where UI styling is needed.
 - Business screens should use BizSoft reusable widgets instead of raw Flutter widgets.

===============================================================================
*/
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:pluto_grid/pluto_grid.dart';

import '../../../../../shared/buttons/bs_new_button.dart';
import '../../../../../shared/buttons/bs_refresh_button.dart';
import '../../../../../shared/feedback/bs_error_state.dart';
import '../../../../../shared/feedback/bs_loading_overlay.dart';
import '../../../../../shared/grid/bs_pluto_grid.dart';
import '../../../../../shared/layout/bs_page.dart';
import '../../../../../shared/layout/bs_page_header.dart';
import '../../../../../shared/navigation/bs_breadcrumb.dart';
import '../../../../../shared/navigation/bs_breadcrumb_item.dart';
import '../../../../../shared/status/bs_status_badge.dart';
import '../controller/department_list_controller.dart';

class DepartmentListPage extends ConsumerWidget {
  const DepartmentListPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final departments = ref.watch(departmentListControllerProvider);

    return BsPage(
      title: 'Departments',
      breadcrumb: const BsBreadcrumb(
        items: [
          BsBreadcrumbItem(label: 'Home', routePath: '/'),
          BsBreadcrumbItem(label: 'Common Setup'),
          BsBreadcrumbItem(label: 'Department'),
        ],
      ),
      header: BsPageHeader(
        title: 'Department Master',
        actions: [
          BsNewButton(onPressed: () => context.go('/common/departments/new')),
          BsRefreshButton(
            onPressed: () => ref.invalidate(departmentListControllerProvider),
          ),
        ],
      ),
      body: departments.when(
        loading: () =>
            const BsLoadingOverlay(isLoading: true, child: SizedBox.expand()),
        error: (error, _) => BsErrorState(
          message: error.toString(),
          onRetry: () => ref.invalidate(departmentListControllerProvider),
        ),
        data: (items) {
          final columns = [
            PlutoColumn(
              title: 'ID',
              field: 'id',
              type: PlutoColumnType.number(),
              width: 80,
            ),
            PlutoColumn(
              title: 'Code',
              field: 'code',
              type: PlutoColumnType.text(),
              width: 120,
            ),
            PlutoColumn(
              title: 'Name',
              field: 'name',
              type: PlutoColumnType.text(),
              width: 260,
            ),
            PlutoColumn(
              title: 'Branch',
              field: 'branchCode',
              type: PlutoColumnType.text(),
              width: 120,
            ),
            PlutoColumn(
              title: 'Status',
              field: 'status',
              type: PlutoColumnType.text(),
              width: 120,
            ),
          ];
          final rows = [
            for (final item in items)
              PlutoRow(
                cells: {
                  'id': PlutoCell(value: item.id),
                  'code': PlutoCell(value: item.code),
                  'name': PlutoCell(value: item.name),
                  'branchCode': PlutoCell(value: item.branchCode),
                  'status': PlutoCell(
                    value: item.isActive ? 'Active' : 'Inactive',
                  ),
                },
              ),
          ];

          return Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Wrap(
                spacing: 8,
                children: [
                  BsStatusBadge(
                    text: '${items.length} Records',
                    type: BsStatusType.info,
                  ),
                ],
              ),
              const SizedBox(height: 12),
              Expanded(
                child: BsPlutoGrid(
                  columns: columns,
                  rows: rows,
                  mode: PlutoGridMode.selectWithOneTap,
                  onSelected: (event) {
                    final id = event.row?.cells['id']?.value;
                    if (id != null) {
                      context.go('/common/departments/$id');
                    }
                  },
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
