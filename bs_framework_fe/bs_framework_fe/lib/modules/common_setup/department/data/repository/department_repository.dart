/*
===============================================================================
 BizSoft Frontend Framework
===============================================================================

 File Name    : department_repository.dart
 Purpose      : Department repository template.
 Company      : BizSoft Systems
 Created By   : BizSoft Frontend Framework Team

 Notes        :
 - This is a common framework widget or source file.
 - Do not add FAR, HR, Partner, or module-specific business logic here unless this file is inside a module folder.
 - Use Theme.of(context) to support future theme changes where UI styling is needed.
 - Business screens should use BizSoft reusable widgets instead of raw Flutter widgets.

===============================================================================
*/
import '../../domain/model/department.dart';
import '../dto/department_dto.dart';
import '../mapper/department_mapper.dart';
import '../service/department_api_service.dart';

class DepartmentRepository {
  const DepartmentRepository(this._service);

  final DepartmentApiService _service;

  Future<List<Department>> getDepartments() async {
    final dtos = await _service.getDepartments();
    return dtos.map(DepartmentMapper.fromDto).toList();
  }

  Future<Department?> getDepartmentById(int id) async {
    final dto = await _service.getDepartmentById(id);
    if (dto == null) {
      return null;
    }
    return DepartmentMapper.fromDto(dto);
  }

  Future<Department> saveDepartment({
    int? id,
    required String code,
    required String name,
    required String branchCode,
    required bool isActive,
  }) async {
    final dto = DepartmentDto(
      id: id ?? 0,
      code: code,
      name: name,
      branchCode: branchCode,
      isActive: isActive,
    );
    final saved = await _service.saveDepartment(dto);
    return DepartmentMapper.fromDto(saved);
  }
}
