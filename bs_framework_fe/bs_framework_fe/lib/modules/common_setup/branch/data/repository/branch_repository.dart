/*
===============================================================================
 BizSoft Frontend Framework
===============================================================================

 File Name    : branch_repository.dart
 Purpose      : Branch use-case level data access.
 Company      : BizSoft Systems
 Created By   : BizSoft Frontend Framework Team

 Notes        :
 - This is a common framework widget or source file.
 - Do not add FAR, HR, Partner, or module-specific business logic here unless this file is inside a module folder.
 - Use Theme.of(context) to support future theme changes where UI styling is needed.
 - Business screens should use BizSoft reusable widgets instead of raw Flutter widgets.

===============================================================================
*/
import '../../domain/model/branch.dart';
import '../mapper/branch_mapper.dart';
import '../service/branch_api_service.dart';

class BranchRepository {
  const BranchRepository(this._apiService);

  final BranchApiService _apiService;

  Future<List<Branch>> getBranches({
    String? status,
    String? branchType,
    String? search,
  }) async {
    final dtos = await _apiService.getBranches(
      status: status,
      branchType: branchType,
      search: search,
    );
    return dtos.map(BranchMapper.fromDto).toList();
  }

  Future<Branch> getBranchById(int id) async {
    final dto = await _apiService.getBranchById(id);
    return BranchMapper.fromDto(dto);
  }
// Future<Branch> updateBranchStatus({
//   required int id,
//   required bool isActive,
// }) async {
//   final dto = await _apiService.updateBranchStatus(
//     id: id,
//     isActive: isActive,
//   );

//   return BranchMapper.fromDto(dto);
// }
  
}
