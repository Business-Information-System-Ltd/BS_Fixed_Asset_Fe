/*
===============================================================================
 BizSoft Frontend Framework
===============================================================================

 File Name    : department_mapper.dart
 Purpose      : Department DTO to domain mapper.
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

class DepartmentMapper {
  const DepartmentMapper._();

  static Department fromDto(DepartmentDto dto) {
    return Department(
      id: dto.id,
      code: dto.code,
      name: dto.name,
      branchCode: dto.branchCode,
      isActive: dto.isActive,
    );
  }

  static DepartmentDto toDto(Department department) {
    return DepartmentDto(
      id: department.id,
      code: department.code,
      name: department.name,
      branchCode: department.branchCode,
      isActive: department.isActive,
    );
  }
}
