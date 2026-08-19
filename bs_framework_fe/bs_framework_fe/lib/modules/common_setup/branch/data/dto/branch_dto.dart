// /*
// ===============================================================================
//  BizSoft Frontend Framework
// ===============================================================================

//  File Name    : branch_dto.dart
//  Purpose      : Branch API response DTO.
//  Company      : BizSoft Systems
//  Created By   : BizSoft Frontend Framework Team

//  Notes        :
//  - This is a common framework widget or source file.
//  - Do not add FAR, HR, Partner, or module-specific business logic here unless this file is inside a module folder.
//  - Use Theme.of(context) to support future theme changes where UI styling is needed.
//  - Business screens should use BizSoft reusable widgets instead of raw Flutter widgets.

// ===============================================================================
// */
// class BranchDto {
//   const BranchDto({
//     required this.id,
//     required this.organizationUnit,
//     required this.branchCode,
//     required this.branchName,
//     required this.legalEntity,
//     required this.branchType,
//     this.branchManagerId,
//     this.regionCode,
//     this.zoneCode,
//     required this.isHeadOffice,
//     required this.isBankBranch,
//     required this.isActive,
//     this.createdAt,
//     this.updatedAt,
//   });

//   final int id;
//   final int organizationUnit;

//   final String branchCode;
//   final String branchName;

//   final int legalEntity;

//   final String branchType;
//   final String? branchManagerId;

//   final String? regionCode;
//   final String? zoneCode;

//   final bool isHeadOffice;
//   final bool isBankBranch;
//   final bool isActive;

//   final DateTime? createdAt;
//   final DateTime? updatedAt;

//   factory BranchDto.fromJson(Map<String, dynamic> json) {
//     return BranchDto(
//       id: json['id'] as int? ?? 0,

//       organizationUnit:
//           json['organization_unit'] as int? ?? 0,

//       branchCode:
//           json['branch_code']?.toString() ?? '',

//       branchName:
//           json['branch_name']?.toString() ?? '',

//       legalEntity:
//           json['legal_entity'] as int? ?? 0,

//       branchType:
//           json['branch_type']?.toString() ?? '',

//       branchManagerId:
//           json['branch_manager_id']?.toString(),

//       regionCode:
//           json['region_code']?.toString(),

//       zoneCode:
//           json['zone_code']?.toString(),

//       isHeadOffice:
//           json['is_head_office'] == true,

//       isBankBranch:
//           json['is_bank_branch'] == true,

//       isActive:
//           json['is_active'] == true,

//       createdAt: json['created_at'] != null
//           ? DateTime.tryParse(
//               json['created_at'].toString(),
//             )
//           : null,

//       updatedAt: json['updated_at'] != null
//           ? DateTime.tryParse(
//               json['updated_at'].toString(),
//             )
//           : null,
//     );
//   }
// }

class BranchDto {
  const BranchDto({
    required this.id,
    required this.organizationUnit,
    required this.branchCode,
    required this.branchName,
    required this.legalEntity,
    required this.branchType,
    this.branchManagerId,
    this.regionCode,
    this.zoneCode,
    required this.isHeadOffice,
    required this.isBankBranch,
    required this.isActive,
    required this.isCostCenter,
    required this.isProfitCenter,
    required this.isInventoryStorable,
    required this.isAssetAssignable,
    this.effectiveFrom,
    this.effectiveTo,
    this.createdAt,
    this.updatedAt,
  });

  final int id;
  final int organizationUnit;

  final String branchCode;
  final String branchName;

  final int legalEntity;

  final String branchType;
  final String? branchManagerId;

  final String? regionCode;
  final String? zoneCode;

  final bool isHeadOffice;
  final bool isBankBranch;
  final bool isActive;
  final bool isCostCenter;
  final bool isProfitCenter;
  final bool isInventoryStorable;
  final bool isAssetAssignable;
  final DateTime? effectiveFrom;
  final DateTime? effectiveTo;

  final DateTime? createdAt;
  final DateTime? updatedAt;

  static bool _parseBool(dynamic value) {
    if (value == true) {
      return true;
    }

    if (value == false) {
      return false;
    }

    if (value is num) {
      return value != 0;
    }

    if (value is String) {
      final normalized =
          value.trim().toLowerCase();

      return normalized == 'true' ||
          normalized == '1' ||
          normalized == 'yes';
    }

    return false;
  }
static int _parseInt(dynamic value) {
    if (value is int) {
      return value;
    }

    return int.tryParse(
          value?.toString() ?? '',
        ) ??
        0;
  }

  static DateTime? _parseDate(dynamic value) {
    if (value == null) {
      return null;
    }

    final text = value.toString().trim();

    if (text.isEmpty) {
      return null;
    }

    return DateTime.tryParse(text);
  }
  factory BranchDto.fromJson(
    Map<String, dynamic> json,
  ) {
    return BranchDto(
      id: json['id'] is int
          ? json['id'] as int
          : int.tryParse(
                '${json['id']}',
              ) ??
              0,

      // organizationUnit:
      //     json['organization_unit'] is int
      //         ? json['organization_unit'] as int
      //         : int.tryParse(
      //               '${json['organization_unit']}',
      //             ) ??
      //             0,
      organizationUnit: _parseInt(
        json['organization_unit'],
      ),


      branchCode:
          json['branch_code']?.toString() ?? '',

      branchName:
          json['branch_name']?.toString() ?? '',

      legalEntity:
          json['legal_entity'] is int
              ? json['legal_entity'] as int
              : int.tryParse(
                    '${json['legal_entity']}',
                  ) ??
                  0,

      branchType:
          json['branch_type']?.toString() ?? '',

      branchManagerId:
          json['branch_manager_id']?.toString(),

      regionCode:
          json['region_code']?.toString(),

      zoneCode:
          json['zone_code']?.toString(),

      isHeadOffice: _parseBool(
        json['is_head_office'],
      ),

      isBankBranch: _parseBool(
        json['is_bank_branch'],
      ),

      isActive: _parseBool(
        json['is_active'],
      ),
      isCostCenter: _parseBool(
        json['is_cost_center'],
      ),

      isProfitCenter: _parseBool(
        json['is_profit_center'],
      ),

      isInventoryStorable: _parseBool(
        json['is_inventory_storable'],
      ),

      isAssetAssignable: _parseBool(
        json['is_asset_assignable'],
      ),
      effectiveFrom: _parseDate(
        json['effective_from'],
      ),

      effectiveTo: _parseDate(
        json['effective_to'],
      ),
      createdAt:
          json['created_at'] != null
              ? DateTime.tryParse(
                  json['created_at'].toString(),
                )
              : null,

      updatedAt:
          json['updated_at'] != null
              ? DateTime.tryParse(
                  json['updated_at'].toString(),
                )
              : null,
    );
  }
}