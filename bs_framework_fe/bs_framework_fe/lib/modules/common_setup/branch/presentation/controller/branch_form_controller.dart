// /*
// ===============================================================================
//  BizSoft Frontend Framework
// ===============================================================================

//  File Name    : branch_form_controller.dart
//  Purpose      : Branch form controller.
//  Company      : BizSoft Systems
//  Created By   : BizSoft Frontend Framework Team

//  Notes        :
//  - This is a module controller for the Branch golden example.
//  - Handles load, create, update, and delete operations.
//  - Uses Riverpod legacy StateNotifier API exposed by flutter_riverpod/legacy.dart.

// ===============================================================================
// */
// import 'package:flutter_riverpod/flutter_riverpod.dart';
// import 'package:flutter_riverpod/legacy.dart';

// import '../../domain/model/branch.dart';
// import 'branch_list_controller.dart';

// class BranchFormState {
//   const BranchFormState({
//     this.branch,
//     this.loading = false,
//     this.saving = false,
//     this.error,
//   });

//   final Branch? branch;
//   final bool loading;
//   final bool saving;
//   final String? error;

//   BranchFormState copyWith({
//     Branch? branch,
//     bool? loading,
//     bool? saving,
//     String? error,
//     bool clearError = false,
//   }) {
//     return BranchFormState(
//       branch: branch ?? this.branch,
//       loading: loading ?? this.loading,
//       saving: saving ?? this.saving,
//       error: clearError ? null : error ?? this.error,
//     );
//   }
// }

// class BranchFormController extends StateNotifier<BranchFormState> {
//   BranchFormController(this._ref, this._branchId) : super(const BranchFormState()) {
//     if (_branchId != null) {
//       load(_branchId);
//     }
//   }

//   final Ref _ref;
//   final int? _branchId;

//   Future<void> load(int? id) async {
//     if (id == null) {
//       return;
//     }
//     state = state.copyWith(loading: true, clearError: true);
//     try {
//       final branch = await _ref.read(branchRepositoryProvider).getBranchById(id);
//       state = state.copyWith(branch: branch, loading: false);
//     } catch (error) {
//       state = state.copyWith(loading: false, error: error.toString());
//     }
//   }

//   Future<Branch?> save({
//     required String code,
//     required String name,
//     required bool isActive,
//   }) async {
//     state = state.copyWith(saving: true, clearError: true);
//     try {
//       final repository = _ref.read(branchRepositoryProvider);
//       final saved = _branchId == null
//           ? await repository.createBranch(code: code, name: name, isActive: isActive)
//           : await repository.updateBranch(id: _branchId, code: code, name: name, isActive: isActive);
//       _ref.invalidate(branchListControllerProvider);
//       state = state.copyWith(branch: saved, saving: false);
//       return saved;
//     } catch (error) {
//       state = state.copyWith(saving: false, error: error.toString());
//       return null;
//     }
//   }

//   Future<void> delete() async {
//     final id = _branchId;
//     if (id == null) {
//       return;
//     }
//     state = state.copyWith(saving: true, clearError: true);
//     try {
//       await _ref.read(branchRepositoryProvider).deleteBranch(id);
//       _ref.invalidate(branchListControllerProvider);
//       state = state.copyWith(saving: false);
//     } catch (error) {
//       state = state.copyWith(saving: false, error: error.toString());
//     }
//   }
// }

// final branchFormControllerProvider = StateNotifierProvider.autoDispose
//     .family<BranchFormController, BranchFormState, int?>((ref, branchId) {
//   return BranchFormController(ref, branchId);
// });