/*
===============================================================================
 BizSoft Frontend Framework
===============================================================================

 File Name    : department_dto.dart
 Purpose      : Department API DTO.
 Company      : BizSoft Systems
 Created By   : BizSoft Frontend Framework Team

 Notes        :
 - This is a common framework widget or source file.
 - Do not add FAR, HR, Partner, or module-specific business logic here unless this file is inside a module folder.
 - Use Theme.of(context) to support future theme changes where UI styling is needed.
 - Business screens should use BizSoft reusable widgets instead of raw Flutter widgets.

===============================================================================
*/
class DepartmentDto {
  const DepartmentDto({
    required this.id,
    required this.code,
    required this.name,
    this.branchCode = 'YGN',
    this.isActive = true,
  });

  final int id;
  final String code;
  final String name;
  final String branchCode;
  final bool isActive;

  factory DepartmentDto.fromJson(Map<String, dynamic> json) {
    return DepartmentDto(
      id: json['id'] as int? ?? 0,
      code: json['code']?.toString() ?? '',
      name: json['name']?.toString() ?? '',
      branchCode: json['branchCode']?.toString() ?? 'YGN',
      isActive: json['isActive'] as bool? ?? true,
    );
  }

  Map<String, dynamic> toJson() => {
    'id': id,
    'code': code,
    'name': name,
    'branchCode': branchCode,
    'isActive': isActive,
  };
}
