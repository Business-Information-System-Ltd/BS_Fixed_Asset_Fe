/*
===============================================================================
 BizSoft ERP - Common Setup - Branch
===============================================================================

 File Name    : branch_view_controller.dart
 Purpose      : Loads a single Branch for read-only viewing.
 Company      : BizSoft Systems

===============================================================================
*/

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';

import '../../data/repository/branch_repository.dart';
import '../../domain/model/branch.dart';
import 'branch_list_controller.dart';

class BranchViewController extends StateNotifier<AsyncValue<Branch>> {
  BranchViewController(
    this._repository,
    this._branchId,
  ) : super(const AsyncValue.loading()) {
    load();
  }

  final BranchRepository _repository;
  final int _branchId;

  Future<void> load() async {
    state = const AsyncValue.loading();

    state = await AsyncValue.guard(
      () => _repository.getBranchById(_branchId),
    );
  }

  Future<void> refresh() async {
    await load();
  }
}

final branchViewControllerProvider = StateNotifierProvider.autoDispose
    .family<BranchViewController, AsyncValue<Branch>, int>(
  (ref, branchId) {
    return BranchViewController(
      ref.watch(branchRepositoryProvider),
      branchId,
    );
  },
);