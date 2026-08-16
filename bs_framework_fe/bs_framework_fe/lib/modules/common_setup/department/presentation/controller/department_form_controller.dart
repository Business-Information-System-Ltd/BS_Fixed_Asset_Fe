/*
===============================================================================
 BizSoft Frontend Framework
===============================================================================

 File Name    : department_form_controller.dart
 Purpose      : Department form Riverpod controller and state.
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
import 'package:flutter_riverpod/legacy.dart';

import '../../data/repository/department_repository.dart';
import '../../data/service/department_api_service.dart';
import '../../domain/model/department.dart';

final departmentFormRepositoryProvider = Provider<DepartmentRepository>((ref) {
  return DepartmentRepository(DepartmentApiService());
});

final departmentFormControllerProvider =
    StateNotifierProvider.family<
      DepartmentFormController,
      DepartmentFormState,
      String?
    >((ref, id) {
      return DepartmentFormController(
        repository: ref.watch(departmentFormRepositoryProvider),
        recordId: id,
      );
    });

class DepartmentFormState {
  const DepartmentFormState({
    this.department,
    this.recordId,
    this.code = '',
    this.name = '',
    this.branchCode = 'YGN',
    this.isActive = true,
    this.loading = false,
    this.saving = false,
    this.isDirty = false,
    this.error,
    this.loadVersion = 0,
  });

  final Department? department;
  final String? recordId;
  final String code;
  final String name;
  final String branchCode;
  final bool isActive;
  final bool loading;
  final bool saving;
  final bool isDirty;
  final String? error;
  final int loadVersion;

  DepartmentFormState copyWith({
    Department? department,
    bool clearDepartment = false,
    String? recordId,
    String? code,
    String? name,
    String? branchCode,
    bool? isActive,
    bool? loading,
    bool? saving,
    bool? isDirty,
    String? error,
    bool clearError = false,
    int? loadVersion,
  }) {
    return DepartmentFormState(
      department: clearDepartment ? null : department ?? this.department,
      recordId: recordId ?? this.recordId,
      code: code ?? this.code,
      name: name ?? this.name,
      branchCode: branchCode ?? this.branchCode,
      isActive: isActive ?? this.isActive,
      loading: loading ?? this.loading,
      saving: saving ?? this.saving,
      isDirty: isDirty ?? this.isDirty,
      error: clearError ? null : error ?? this.error,
      loadVersion: loadVersion ?? this.loadVersion,
    );
  }
}

class DepartmentFormController extends StateNotifier<DepartmentFormState> {
  DepartmentFormController({
    required DepartmentRepository repository,
    required String? recordId,
  }) : _repository = repository,
       super(
         DepartmentFormState(recordId: recordId, loading: recordId != null),
       ) {
    if (recordId != null) {
      _load(recordId);
    }
  }

  final DepartmentRepository _repository;

  Future<void> _load(String recordId) async {
    final id = int.tryParse(recordId);
    if (id == null) {
      state = state.copyWith(loading: false, error: 'Invalid department id.');
      return;
    }

    try {
      final department = await _repository.getDepartmentById(id);
      if (department == null) {
        state = state.copyWith(loading: false, error: 'Department not found.');
        return;
      }
      state = state.copyWith(
        department: department,
        code: department.code,
        name: department.name,
        branchCode: department.branchCode,
        isActive: department.isActive,
        loading: false,
        isDirty: false,
        clearError: true,
        loadVersion: state.loadVersion + 1,
      );
    } catch (error) {
      state = state.copyWith(loading: false, error: error.toString());
    }
  }

  void updateCode(String value) {
    state = state.copyWith(code: value, isDirty: true, clearError: true);
  }

  void updateName(String value) {
    state = state.copyWith(name: value, isDirty: true, clearError: true);
  }

  void updateBranchCode(String? value) {
    if (value == null) {
      return;
    }
    state = state.copyWith(branchCode: value, isDirty: true, clearError: true);
  }

  void updateIsActive(bool? value) {
    if (value == null) {
      return;
    }
    state = state.copyWith(isActive: value, isDirty: true, clearError: true);
  }

  Future<Department?> save() async {
    if (state.code.trim().isEmpty || state.name.trim().isEmpty) {
      state = state.copyWith(error: 'Department code and name are required.');
      return null;
    }

    state = state.copyWith(saving: true, clearError: true);
    try {
      final saved = await _repository.saveDepartment(
        id: state.department?.id,
        code: state.code.trim().toUpperCase(),
        name: state.name.trim(),
        branchCode: state.branchCode,
        isActive: state.isActive,
      );
      state = state.copyWith(
        department: saved,
        recordId: saved.id.toString(),
        code: saved.code,
        name: saved.name,
        branchCode: saved.branchCode,
        isActive: saved.isActive,
        saving: false,
        isDirty: false,
        clearError: true,
        loadVersion: state.loadVersion + 1,
      );
      return saved;
    } catch (error) {
      state = state.copyWith(saving: false, error: error.toString());
      return null;
    }
  }
}
