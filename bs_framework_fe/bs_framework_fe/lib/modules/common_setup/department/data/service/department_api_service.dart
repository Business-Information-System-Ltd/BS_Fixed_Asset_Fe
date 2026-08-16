/*
===============================================================================
 BizSoft Frontend Framework
===============================================================================

 File Name    : department_api_service.dart
 Purpose      : Department API service template.
 Company      : BizSoft Systems
 Created By   : BizSoft Frontend Framework Team

 Notes        :
 - This is a common framework widget or source file.
 - Do not add FAR, HR, Partner, or module-specific business logic here unless this file is inside a module folder.
 - Use Theme.of(context) to support future theme changes where UI styling is needed.
 - Business screens should use BizSoft reusable widgets instead of raw Flutter widgets.

===============================================================================
*/
import '../dto/department_dto.dart';

class DepartmentApiService {
  DepartmentApiService();

  final List<DepartmentDto> _items = <DepartmentDto>[
    const DepartmentDto(
      id: 1,
      code: 'FIN',
      name: 'Finance',
      branchCode: 'YGN',
      isActive: true,
    ),
    const DepartmentDto(
      id: 2,
      code: 'HR',
      name: 'Human Resources',
      branchCode: 'MDY',
      isActive: true,
    ),
  ];

  Future<List<DepartmentDto>> getDepartments() async {
    return List<DepartmentDto>.from(_items);
  }

  Future<DepartmentDto?> getDepartmentById(int id) async {
    for (final item in _items) {
      if (item.id == id) {
        return item;
      }
    }
    return null;
  }

  Future<DepartmentDto> saveDepartment(DepartmentDto dto) async {
    final nextId = dto.id == 0 ? _nextId() : dto.id;
    final saved = DepartmentDto(
      id: nextId,
      code: dto.code,
      name: dto.name,
      branchCode: dto.branchCode,
      isActive: dto.isActive,
    );
    final index = _items.indexWhere((item) => item.id == saved.id);
    if (index >= 0) {
      _items[index] = saved;
    } else {
      _items.add(saved);
    }
    return saved;
  }

  int _nextId() {
    if (_items.isEmpty) {
      return 1;
    }
    return _items.map((item) => item.id).reduce((a, b) => a > b ? a : b) + 1;
  }
}
