/*
===============================================================================
 BizSoft Frontend Framework
===============================================================================

 File Name    : branch_create_request_dto.dart
 Purpose      : Branch create request DTO.
 Company      : BizSoft Systems
 Created By   : BizSoft Frontend Framework Team

 Notes        :
 - This is a common framework widget or source file.
 - Do not add FAR, HR, Partner, or module-specific business logic here unless this file is inside a module folder.
 - Use Theme.of(context) to support future theme changes where UI styling is needed.
 - Business screens should use BizSoft reusable widgets instead of raw Flutter widgets.

===============================================================================
*/
class BranchCreateRequestDto {
  const BranchCreateRequestDto({
    required this.code,
    required this.name,
    required this.isActive,
  });

  final String code;
  final String name;
  final bool isActive;

  Map<String, dynamic> toJson() {
    return {
      'code': code,
      'name': name,
      'is_active': isActive,
    };
  }
}
