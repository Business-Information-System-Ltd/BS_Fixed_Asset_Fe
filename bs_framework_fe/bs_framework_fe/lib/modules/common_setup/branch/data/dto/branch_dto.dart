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

      organizationUnit:
          json['organization_unit'] is int
              ? json['organization_unit'] as int
              : int.tryParse(
                    '${json['organization_unit']}',
                  ) ??
                  0,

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