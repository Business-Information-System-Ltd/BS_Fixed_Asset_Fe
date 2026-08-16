/*
===============================================================================
 BizSoft Frontend Framework
===============================================================================

 File Name    : department_form_page.dart
 Purpose      : Department master entry page using BsMasterEntryPage.
 Company      : BizSoft Systems
 Created By   : BizSoft Frontend Framework Team

 Notes        :
 - This is a common framework widget or source file.
 - Do not add FAR, HR, Partner, or module-specific business logic here unless this file is inside a module folder.
 - Use Theme.of(context) to support future theme changes where UI styling is needed.
 - Business screens should use BizSoft reusable widgets instead of raw Flutter widgets.

===============================================================================
*/
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../../core/footer/bs_footer_message_provider.dart';
import '../../../../../shared/buttons/bs_cancel_button.dart';
import '../../../../../shared/buttons/bs_new_button.dart';
import '../../../../../shared/buttons/bs_save_button.dart';
import '../../../../../shared/layout/bs_detail_area.dart';
import '../../../../../shared/layout/bs_form_action_bar.dart';
import '../../../../../shared/layout/bs_master_entry_page.dart';
import '../../../../../shared/navigation/bs_breadcrumb.dart';
import '../../../../../shared/navigation/bs_breadcrumb_item.dart';
import '../controller/department_form_controller.dart';
import '../widget/department_basic_info_section.dart';

class DepartmentFormPage extends ConsumerStatefulWidget {
  const DepartmentFormPage({super.key, this.id});

  final String? id;

  @override
  ConsumerState<DepartmentFormPage> createState() => _DepartmentFormPageState();
}

class _DepartmentFormPageState extends ConsumerState<DepartmentFormPage> {
  final _formKey = GlobalKey<FormState>();
  final _codeController = TextEditingController();
  final _nameController = TextEditingController();

  @override
  void dispose() {
    _codeController.dispose();
    _nameController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final provider = departmentFormControllerProvider(widget.id);
    final state = ref.watch(provider);
    final notifier = ref.read(provider.notifier);
    final isNew = widget.id == null;

    ref.listen<DepartmentFormState>(provider, (previous, next) {
      if (previous?.loadVersion != next.loadVersion) {
        _codeController.text = next.code;
        _nameController.text = next.name;
      }
      if (next.error != null && previous?.error != next.error) {
        ref.read(bsFooterMessageProvider.notifier).showError(next.error!);
      }
    });

    return Form(
      key: _formKey,
      child: BsMasterEntryPage(
        routeMeta: BsMasterEntryRouteMeta(
          title: isNew ? 'New Department' : 'Edit Department',
          subtitle: 'Required identity fields stay visible above detail tabs.',
          moduleCode: 'COMMON',
          screenCode: 'DEPARTMENT',
          recordId: widget.id,
          breadcrumb: BsBreadcrumb(
            items: [
              const BsBreadcrumbItem(label: 'Home', routePath: '/'),
              const BsBreadcrumbItem(label: 'Common Setup'),
              const BsBreadcrumbItem(
                label: 'Department',
                routePath: '/common/departments',
              ),
              BsBreadcrumbItem(label: isNew ? 'New' : 'Edit'),
            ],
          ),
        ),
        pageActions: [
          BsNewButton(onPressed: () => _openNew(context, state.isDirty)),
        ],
        basicInfo: DepartmentBasicInfoSection(
          codeController: _codeController,
          nameController: _nameController,
          branchCode: state.branchCode,
          isActive: state.isActive,
          enabled: !state.loading && !state.saving,
          onCodeChanged: notifier.updateCode,
          onNameChanged: notifier.updateName,
          onBranchChanged: notifier.updateBranchCode,
          onStatusChanged: notifier.updateIsActive,
        ),
        basicInfoStatus: state.isActive ? 'Active' : 'Inactive',
        detailContent: const BsTabbedDetailArea(
          tabs: [
            BsDetailTab(
              title: 'General',
              icon: Icons.info_outline,
              child: _DepartmentGeneralTab(),
            ),
            BsDetailTab(
              title: 'Responsibility',
              icon: Icons.assignment_ind_outlined,
              child: _DepartmentResponsibilityTab(),
            ),
            BsDetailTab(
              title: 'Related Accounts',
              icon: Icons.account_balance_outlined,
              child: _DepartmentRelatedAccountsTab(),
            ),
            BsDetailTab(
              title: 'Attachments',
              icon: Icons.attach_file_outlined,
              child: _DepartmentAttachmentsTab(),
            ),
          ],
        ),
        formActions: BsFormActionBar(
          isLoading: state.saving,
          cancelButton: BsCancelButton(
            onPressed: () => _cancel(context, state.isDirty),
          ),
          saveButton: BsSaveButton(
            onPressed: state.saving ? null : () => _save(context, notifier),
          ),
        ),
        isLoading: state.loading || state.saving,
        isDirty: state.isDirty,
        onSaveShortcut: state.saving ? null : () => _save(context, notifier),
        onCancelShortcut: () => _cancel(context, state.isDirty),
      ),
    );
  }

  Future<void> _openNew(BuildContext context, bool isDirty) async {
    final canLeave = await BsFormDirtyGuard.confirmDiscard(
      context,
      isDirty: isDirty,
    );
    if (canLeave && context.mounted) {
      context.go('/common/departments/new');
    }
  }

  Future<void> _cancel(BuildContext context, bool isDirty) async {
    final canLeave = await BsFormDirtyGuard.confirmDiscard(
      context,
      isDirty: isDirty,
    );
    if (canLeave && context.mounted) {
      context.go('/common/departments');
    }
  }

  Future<void> _save(
    BuildContext context,
    DepartmentFormController notifier,
  ) async {
    if (!(_formKey.currentState?.validate() ?? false)) {
      ref
          .read(bsFooterMessageProvider.notifier)
          .showValidation('Department code and name are required.');
      return;
    }

    final saved = await notifier.save();
    if (saved != null && context.mounted) {
      ref
          .read(bsFooterMessageProvider.notifier)
          .showSuccess('Department saved successfully.');
      context.go('/common/departments/${saved.id}');
    }
  }
}

class _DepartmentGeneralTab extends StatelessWidget {
  const _DepartmentGeneralTab();

  @override
  Widget build(BuildContext context) {
    return ListView(
      children: const [
        BsDetailSection(
          title: 'General Settings',
          icon: Icons.tune_outlined,
          child: Text(
            'Use this tab for department description, reporting rules, and default operational settings.',
          ),
        ),
        SizedBox(height: 8),
        BsDetailSection(
          title: 'Document Numbering',
          icon: Icons.confirmation_number_outlined,
          child: Text(
            'Future setup can define department-specific document series and approval routing.',
          ),
        ),
      ],
    );
  }
}

class _DepartmentResponsibilityTab extends StatelessWidget {
  const _DepartmentResponsibilityTab();

  @override
  Widget build(BuildContext context) {
    return const BsAccordionDetailArea(
      sections: [
        BsAccordionSection(
          title: 'Main Responsibility',
          subtitle: 'Primary business responsibility for this department.',
          icon: Icons.task_alt_outlined,
          initiallyExpanded: true,
          child: Text(
            'Define the department owner, manager, cost responsibility, and approval responsibility here.',
          ),
        ),
        BsAccordionSection(
          title: 'Approval Responsibility',
          subtitle: 'Workflow participation and approval roles.',
          icon: Icons.verified_user_outlined,
          child: Text(
            'Approval levels and user assignments can be attached when workflow setup is added.',
          ),
        ),
      ],
    );
  }
}

class _DepartmentRelatedAccountsTab extends StatelessWidget {
  const _DepartmentRelatedAccountsTab();

  @override
  Widget build(BuildContext context) {
    return BsDetailGridSection(
      title: 'Related Accounts',
      subtitle: 'Compact list or grid content can live inside detail tabs.',
      child: ListView(
        children: const [
          ListTile(
            dense: true,
            leading: Icon(Icons.account_balance_wallet_outlined),
            title: Text('Expense Account'),
            subtitle: Text('6000-000 Department Expenses'),
          ),
          ListTile(
            dense: true,
            leading: Icon(Icons.account_tree_outlined),
            title: Text('Cost Center'),
            subtitle: Text('CC-YGN-ADMIN Yangon Administration'),
          ),
          ListTile(
            dense: true,
            leading: Icon(Icons.receipt_long_outlined),
            title: Text('Accrual Account'),
            subtitle: Text('2100-000 Department Accruals'),
          ),
        ],
      ),
    );
  }
}

class _DepartmentAttachmentsTab extends StatelessWidget {
  const _DepartmentAttachmentsTab();

  @override
  Widget build(BuildContext context) {
    return const BsDetailSection(
      title: 'Attachments',
      icon: Icons.attach_file_outlined,
      child: Text(
        'Attachment uploader and audit trail sections can be plugged into this tab later.',
      ),
    );
  }
}
