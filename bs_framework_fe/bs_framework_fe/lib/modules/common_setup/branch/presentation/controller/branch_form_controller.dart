/*
===============================================================================
 BizSoft Frontend Framework
===============================================================================

 File Name    : branch_form_controller.dart
 Purpose      : Branch form controller.

===============================================================================
*/

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';

import '../../../../../core/legal_entity/bs_current_legal_entity_provider.dart';

import '../../data/repository/branch_repository.dart';
import '../../domain/model/branch.dart';

import 'branch_list_controller.dart';

final branchFormRepositoryProvider =
    Provider<BranchRepository>((ref) {
  return ref.watch(
    branchRepositoryProvider,
  );
});

final branchFormControllerProvider =
    StateNotifierProvider.family<
      BranchFormController,
      BranchFormState,
      int?
    >(
      (
        ref,
        branchId,
      ) {
        final currentLegalEntity =
            ref.watch(
              bsCurrentLegalEntityProvider,
            );

        return BranchFormController(
          repository:
              ref.watch(
                branchFormRepositoryProvider,
              ),
          branchId: branchId,
          currentLegalEntityId:
              currentLegalEntity?.id,
        );
      },
    );

class BranchFormState {
  const BranchFormState({
    this.branch,
    this.branchId,
    this.legalEntityId,

    this.branchCode = '',
    this.branchName = '',
    this.branchType,

    this.branchManagerId,
    this.regionCode,
    this.zoneCode,

    this.isHeadOffice = false,
    this.isBankBranch = false,

    this.isCostCenter = false,
    this.isProfitCenter = false,
    this.isInventoryStorable = false,
    this.isAssetAssignable = false,

    this.isActive = true,

    this.effectiveFrom,
    this.effectiveTo,

    this.loading = false,
    this.saving = false,
    this.isDirty = false,

    this.error,

    this.loadVersion = 0,
  });

  final Branch? branch;

  final int? branchId;
  final int? legalEntityId;

  final String branchCode;
  final String branchName;

  final String? branchType;

  final String? branchManagerId;

  final String? regionCode;
  final String? zoneCode;

  final bool isHeadOffice;
  final bool isBankBranch;

  final bool isCostCenter;
  final bool isProfitCenter;
  final bool isInventoryStorable;
  final bool isAssetAssignable;

  final bool isActive;

  final DateTime? effectiveFrom;
  final DateTime? effectiveTo;

  final bool loading;
  final bool saving;
  final bool isDirty;

  final String? error;

  final int loadVersion;

  static const Object _unset =
      Object();

  BranchFormState copyWith({
    Branch? branch,
    int? branchId,
    int? legalEntityId,

    String? branchCode,
    String? branchName,
    String? branchType,

    Object? branchManagerId = _unset,
    Object? regionCode = _unset,
    Object? zoneCode = _unset,

    bool? isHeadOffice,
    bool? isBankBranch,

    bool? isCostCenter,
    bool? isProfitCenter,
    bool? isInventoryStorable,
    bool? isAssetAssignable,

    bool? isActive,

    Object? effectiveFrom = _unset,
    Object? effectiveTo = _unset,

    bool? loading,
    bool? saving,
    bool? isDirty,

    String? error,

    bool clearError = false,

    int? loadVersion,
  }) {
    return BranchFormState(
      branch:
          branch ?? this.branch,

      branchId:
          branchId ?? this.branchId,

      legalEntityId:
          legalEntityId ?? this.legalEntityId,

      branchCode:
          branchCode ?? this.branchCode,

      branchName:
          branchName ?? this.branchName,

      branchType:
          branchType ?? this.branchType,

      branchManagerId:
          branchManagerId == _unset
              ? this.branchManagerId
              : branchManagerId as String?,

      regionCode:
          regionCode == _unset
              ? this.regionCode
              : regionCode as String?,

      zoneCode:
          zoneCode == _unset
              ? this.zoneCode
              : zoneCode as String?,

      isHeadOffice:
          isHeadOffice ??
          this.isHeadOffice,

      isBankBranch:
          isBankBranch ??
          this.isBankBranch,

      isCostCenter:
          isCostCenter ??
          this.isCostCenter,

      isProfitCenter:
          isProfitCenter ??
          this.isProfitCenter,

      isInventoryStorable:
          isInventoryStorable ??
          this.isInventoryStorable,

      isAssetAssignable:
          isAssetAssignable ??
          this.isAssetAssignable,

      isActive:
          isActive ??
          this.isActive,

      effectiveFrom:
          effectiveFrom == _unset
              ? this.effectiveFrom
              : effectiveFrom as DateTime?,

      effectiveTo:
          effectiveTo == _unset
              ? this.effectiveTo
              : effectiveTo as DateTime?,

      loading:
          loading ?? this.loading,

      saving:
          saving ?? this.saving,

      isDirty:
          isDirty ?? this.isDirty,

      error:
          clearError
              ? null
              : error ?? this.error,

      loadVersion:
          loadVersion ??
          this.loadVersion,
    );
  }
}

class BranchFormController
    extends StateNotifier<BranchFormState> {

  BranchFormController({
    required BranchRepository repository,
    required int? branchId,
    required int? currentLegalEntityId,
  }) : _repository = repository,
       _branchId = branchId,
       super(
         BranchFormState(
           branchId: branchId,
           legalEntityId:
               currentLegalEntityId,
           loading:
               branchId != null,
         ),
       ) {
    if (branchId != null) {
      _load(branchId);
    }
  }

  final BranchRepository _repository;

  final int? _branchId;

  Future<void> _load(
    int id,
  ) async {
    try {
      final branch =
          await _repository
              .getBranchById(id);

      state = state.copyWith(
        branch: branch,

        branchId:
            branch.id,

        legalEntityId:
            branch.legalEntity,

        branchCode:
            branch.branchCode,

        branchName:
            branch.branchName,

        branchType:
            branch.branchType.trim().isEmpty
                ? null
                : branch.branchType,

        branchManagerId:
            branch.branchManagerId,

        regionCode:
            branch.regionCode,

        zoneCode:
            branch.zoneCode,

        isHeadOffice:
            branch.isHeadOffice,

        isBankBranch:
            branch.isBankBranch,

        isCostCenter:
            branch.isCostCenter,

        isProfitCenter:
            branch.isProfitCenter,

        isInventoryStorable:
            branch.isInventoryStorable,

        isAssetAssignable:
            branch.isAssetAssignable,

        isActive:
            branch.isActive,

        effectiveFrom:
            branch.effectiveFrom,

        effectiveTo:
            branch.effectiveTo,

        loading: false,

        isDirty: false,

        clearError: true,

        loadVersion:
            state.loadVersion + 1,
      );
    } catch (error) {
      state = state.copyWith(
        loading: false,
        error: error.toString(),
      );
    }
  }

  void updateBranchCode(
    String value,
  ) {
    state = state.copyWith(
      branchCode: value,
      isDirty: true,
      clearError: true,
    );
  }

  void updateBranchName(
    String value,
  ) {
    state = state.copyWith(
      branchName: value,
      isDirty: true,
      clearError: true,
    );
  }

  void updateBranchType(
    String? value,
  ) {
    state = state.copyWith(
      branchType: value,
      isDirty: true,
      clearError: true,
    );
  }

  void updateRegion(
    String? value,
  ) {
    state = state.copyWith(
      regionCode: value,
      isDirty: true,
      clearError: true,
    );
  }

  void updateZone(
    String? value,
  ) {
    state = state.copyWith(
      zoneCode: value,
      isDirty: true,
      clearError: true,
    );
  }

  void updateBranchManagerId(
    String value,
  ) {
    state = state.copyWith(
      branchManagerId:
          value.trim().isEmpty
              ? null
              : value.trim(),

      isDirty: true,
      clearError: true,
    );
  }

  void updateIsHeadOffice(
    bool value,
  ) {
    state = state.copyWith(
      isHeadOffice: value,
      isDirty: true,
      clearError: true,
    );
  }

  void updateIsBankBranch(
    bool value,
  ) {
    state = state.copyWith(
      isBankBranch: value,
      isDirty: true,
      clearError: true,
    );
  }

  void updateIsCostCenter(
    bool value,
  ) {
    state = state.copyWith(
      isCostCenter: value,
      isDirty: true,
      clearError: true,
    );
  }

  void updateIsProfitCenter(
    bool value,
  ) {
    state = state.copyWith(
      isProfitCenter: value,
      isDirty: true,
      clearError: true,
    );
  }

  void updateIsInventoryStorable(
    bool value,
  ) {
    state = state.copyWith(
      isInventoryStorable: value,
      isDirty: true,
      clearError: true,
    );
  }

  void updateIsAssetAssignable(
    bool value,
  ) {
    state = state.copyWith(
      isAssetAssignable: value,
      isDirty: true,
      clearError: true,
    );
  }

  void updateIsActive(
    bool value,
  ) {
    state = state.copyWith(
      isActive: value,
      isDirty: true,
      clearError: true,
    );
  }

  void updateEffectiveFrom(
    DateTime? value,
  ) {
    state = state.copyWith(
      effectiveFrom: value,
      isDirty: true,
      clearError: true,
    );
  }

  void updateEffectiveTo(
    DateTime? value,
  ) {
    state = state.copyWith(
      effectiveTo: value,
      isDirty: true,
      clearError: true,
    );
  }

  bool validate() {
    if (state.legalEntityId == null) {
      state = state.copyWith(
        error:
            'Legal Entity is required.',
      );

      return false;
    }

    if (state.branchCode.trim().isEmpty) {
      state = state.copyWith(
        error:
            'Branch Code is required.',
      );

      return false;
    }

    if (state.branchName.trim().isEmpty) {
      state = state.copyWith(
        error:
            'Branch Name is required.',
      );

      return false;
    }

    if (state.branchType == null ||
        state.branchType!.trim().isEmpty) {
      state = state.copyWith(
        error:
            'Branch Type is required.',
      );

      return false;
    }

    if (state.regionCode == null ||
        state.regionCode!.trim().isEmpty) {
      state = state.copyWith(
        error: 'Region is required.',
      );

      return false;
    }

    if (state.zoneCode == null ||
        state.zoneCode!.trim().isEmpty) {
      state = state.copyWith(
        error: 'Zone is required.',
      );

      return false;
    }

    if (state.effectiveFrom != null &&
        state.effectiveTo != null &&
        state.effectiveTo!
            .isBefore(
              state.effectiveFrom!,
            )) {
      state = state.copyWith(
        error:
            'Effective To cannot be before Effective From.',
      );

      return false;
    }

    return true;
  }

  Future<Branch?> save() async {
    if (!validate()) {
      return null;
    }

    state = state.copyWith(
      saving: true,
      clearError: true,
    );

    try {
      final Branch saved;

      if (_branchId == null) {
      
        saved =
            await _repository.createBranch(
          legalEntity:
              state.legalEntityId!,

          branchCode:
              state.branchCode
                  .trim()
                  .toUpperCase(),

          branchName:
              state.branchName.trim(),

          branchType:
              state.branchType!.trim(),

          branchManagerId:
              state.branchManagerId,

          regionCode:
              state.regionCode,

          zoneCode:
              state.zoneCode,

          isHeadOffice:
              state.isHeadOffice,

          isBankBranch:
              state.isBankBranch,

          
          isCostCenter:
              state.isCostCenter,

          isProfitCenter:
              state.isProfitCenter,

          isInventoryStorable:
              state.isInventoryStorable,

          isAssetAssignable:
              state.isAssetAssignable,

          isActive:
              state.isActive,

          effectiveFrom:
              state.effectiveFrom,

          effectiveTo:
              state.effectiveTo,
        );
      } else {
       
        saved =
            await _repository.updateBranch(
          id: _branchId,

          legalEntity:
              state.legalEntityId!,

          branchCode:
              state.branchCode
                  .trim()
                  .toUpperCase(),

          branchName:
              state.branchName.trim(),

          branchType:
              state.branchType!.trim(),

          branchManagerId:
              state.branchManagerId,

          regionCode:
              state.regionCode,

          zoneCode:
              state.zoneCode,

          isHeadOffice:
              state.isHeadOffice,

          isBankBranch:
              state.isBankBranch,

          isCostCenter:
              state.isCostCenter,

          isProfitCenter:
              state.isProfitCenter,

          isInventoryStorable:
              state.isInventoryStorable,

          isAssetAssignable:
              state.isAssetAssignable,

          isActive:
              state.isActive,

          effectiveFrom:
              state.effectiveFrom,

          effectiveTo:
              state.effectiveTo,
        );
      }

      state = state.copyWith(
        branch: saved,

        branchId:
            saved.id,

        legalEntityId:
            saved.legalEntity,

        branchCode:
            saved.branchCode,

        branchName:
            saved.branchName,

        branchType:
            saved.branchType,

        branchManagerId:
            saved.branchManagerId,

        regionCode:
            saved.regionCode,

        zoneCode:
            saved.zoneCode,

        isHeadOffice:
            saved.isHeadOffice,

        isBankBranch:
            saved.isBankBranch,

        isCostCenter:
            saved.isCostCenter,

        isProfitCenter:
            saved.isProfitCenter,

        isInventoryStorable:
            saved.isInventoryStorable,

        isAssetAssignable:
            saved.isAssetAssignable,

        isActive:
            saved.isActive,

        effectiveFrom:
            saved.effectiveFrom,

        effectiveTo:
            saved.effectiveTo,

        saving: false,

        isDirty: false,

        clearError: true,

        loadVersion:
            state.loadVersion + 1,
      );

      return saved;
    } catch (error) {
      state = state.copyWith(
        saving: false,
        error: error.toString(),
      );

      return null;
    }
  }
}