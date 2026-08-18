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
    required this.legalEntity,
    required this.branchCode,
    required this.branchName,
    required this.branchType,
    this.branchManagerId,
    this.regionCode,
    this.zoneCode,
    required this.isHeadOffice,
    required this.isBankBranch,
    required this.isActive,
    
  });

  final int legalEntity;

  final String branchCode;
  final String branchName;
  final String branchType;

  final String? branchManagerId;

  final String? regionCode;
  final String? zoneCode;

  final bool isHeadOffice;
  final bool isBankBranch;
  final bool isActive;

  Map<String, dynamic> toJson() {
    return {
      'legal_entity': legalEntity,
      'branch_code': branchCode,
      'branch_name': branchName,
      'branch_type': branchType,
      'branch_manager_id': branchManagerId,
      'region_code': regionCode,
      'zone_code': zoneCode,
      'is_head_office': isHeadOffice,
      'is_bank_branch': isBankBranch,
      'is_active': isActive,
    };
  }
}