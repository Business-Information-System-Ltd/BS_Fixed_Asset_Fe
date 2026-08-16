/*
===============================================================================
 BizSoft Frontend Framework
===============================================================================

 File Name    : department_list_controller.dart
 Purpose      : Department list controller template.
 Company      : BizSoft Systems
 Created By   : BizSoft Frontend Framework Team

 Notes        :
 - This is a common framework widget or source file.
 - Do not add FAR, HR, Partner, or module-specific business logic here unless this file is inside a module folder.
 - Use Theme.of(context) to support future theme changes where UI styling is needed.
 - Business screens should use BizSoft reusable widgets instead of raw Flutter widgets.

===============================================================================
*/
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../data/repository/department_repository.dart';
import '../../data/service/department_api_service.dart';
import '../../domain/model/department.dart';

final departmentRepositoryProvider = Provider<DepartmentRepository>((ref) {
  return DepartmentRepository(DepartmentApiService());
});

final departmentListControllerProvider = FutureProvider<List<Department>>((ref) {
  return ref.watch(departmentRepositoryProvider).getDepartments();
});
