/*
===============================================================================
 BizSoft ERP - Common Setup - Branch
===============================================================================

 File Name    : branch_view_page.dart
 Purpose      : Read-only Branch detail page.
 Company      : BizSoft Systems
 Created By   : BizSoft Systems

===============================================================================
*/

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../../shared/buttons/bs_action_button.dart';
import '../../../../../shared/feedback/bs_error_state.dart';
import '../../../../../shared/feedback/bs_loading_overlay.dart';
import '../../../../../shared/inputs/bs_readonly_field.dart';
import '../../../../../shared/layout/bs_detail_area.dart';
import '../../../../../shared/layout/bs_page.dart';
import '../../../../../shared/layout/bs_page_header.dart';
import '../../../../../shared/navigation/bs_breadcrumb.dart';
import '../../../../../shared/navigation/bs_breadcrumb_item.dart';
import '../controller/branch_view_controller.dart';

class BranchViewPage extends ConsumerWidget {
  const BranchViewPage({
    super.key,
    required this.branchId,
  });

  final int branchId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(
      branchViewControllerProvider(branchId),
    );

    return BsPage(
      title: 'View Branch',
      breadcrumb: BsBreadcrumb(
        items: [
          const BsBreadcrumbItem(
            label: 'Home',
            routePath: '/',
          ),
          const BsBreadcrumbItem(
            label: 'Common Setup',
          ),
          const BsBreadcrumbItem(
            label: 'Branch',
            routePath: '/common/branches',
          ),
          const BsBreadcrumbItem(
            label: 'View',
          ),
        ],
      ),
      header: BsPageHeader(
        title: 'Branch Details',
        actions: [
          BsActionButton(
            label: 'Edit',
            icon: Icons.edit_outlined,
            onPressed: () {
              context.go(
                '/common/branches/$branchId/edit',
              );
            },
          ),
        ],
      ),
      body: state.when(
        loading: () => const BsLoadingOverlay(
          isLoading: true,
          child: SizedBox.expand(),
        ),
        error: (error, stackTrace) => BsErrorState(
          message: error.toString(),
          onRetry: () => ref
              .read(
                branchViewControllerProvider(branchId).notifier,
              )
              .refresh(),
        ),
        data: (branch) {
          return ListView(
            children: [
              BsDetailSection(
                title: 'Basic Information',
                icon: Icons.account_tree_outlined,
                child: Wrap(
                  spacing: 12,
                  runSpacing: 12,
                  children: [
                    SizedBox(
                      width: 300,
                      child: BsReadonlyField(
                        label: 'Branch Code',
                        value: branch.branchCode,
                      ),
                    ),
                    SizedBox(
                      width: 300,
                      child: BsReadonlyField(
                        label: 'Branch Name',
                        value: branch.branchName,
                      ),
                    ),
                    SizedBox(
                      width: 300,
                      child: BsReadonlyField(
                        label: 'Branch Type',
                        value: branch.branchType,
                      ),
                    ),
                    SizedBox(
                      width: 300,
                      child: BsReadonlyField(
                        label: 'Organization Unit',
                        value: branch.organizationUnit.toString(),
                      ),
                    ),
                    SizedBox(
                      width: 300,
                      child: BsReadonlyField(
                        label: 'Legal Entity',
                        value: branch.legalEntity.toString(),
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 12),

              BsDetailSection(
                title: 'Branch Location',
                icon: Icons.location_on_outlined,
                child: Wrap(
                  spacing: 12,
                  runSpacing: 12,
                  children: [
                    SizedBox(
                      width: 300,
                      child: BsReadonlyField(
                        label: 'Region',
                        value: branch.regionCode,
                      ),
                    ),
                    SizedBox(
                      width: 300,
                      child: BsReadonlyField(
                        label: 'Zone',
                        value: branch.zoneCode,
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 12),

              BsDetailSection(
                title: 'Branch Management',
                icon: Icons.manage_accounts_outlined,
                child: Wrap(
                  spacing: 12,
                  runSpacing: 12,
                  children: [
                    SizedBox(
                      width: 300,
                      child: BsReadonlyField(
                        label: 'Branch Manager',
                        value: branch.branchManagerId,
                      ),
                    ),
                    SizedBox(
                      width: 300,
                      child: BsReadonlyField(
                        label: 'Head Office',
                        value: branch.isHeadOffice ? 'Yes' : 'No',
                      ),
                    ),
                    SizedBox(
                      width: 300,
                      child: BsReadonlyField(
                        label: 'Bank Branch',
                        value: branch.isBankBranch ? 'Yes' : 'No',
                      ),
                    ),
                    SizedBox(
                      width: 300,
                      child: InputDecorator(
                        decoration: const InputDecoration(
                          labelText: 'Active',
                        ),
                        child: BsReadonlyField(
                          value: branch.isActive ? 'Yes' : 'No', label: 'Active',
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 12),

              BsDetailSection(
                title: 'Audit Information',
                icon: Icons.history_outlined,
                child: Wrap(
                  spacing: 12,
                  runSpacing: 12,
                  children: [
                    SizedBox(
                      width: 300,
                      child: BsReadonlyField(
                        label: 'ID',
                        value: branch.id.toString(),
                      ),
                    ),
                    SizedBox(
                      width: 300,
                      child: BsReadonlyField(
                        label: 'Created At',
                        value: _formatDate(branch.createdAt),
                      ),
                    ),
                    SizedBox(
                      width: 300,
                      child: BsReadonlyField(
                        label: 'Updated At',
                        value: _formatDate(branch.updatedAt),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          );
        },
      ),
    );
  }

  String _formatDate(DateTime? value) {
    if (value == null) {
      return '-';
    }

    return value.toLocal().toString();
  }
}