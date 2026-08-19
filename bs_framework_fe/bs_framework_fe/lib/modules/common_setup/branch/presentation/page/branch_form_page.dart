/*
===============================================================================
 BizSoft Frontend Framework
===============================================================================

 File Name    : branch_form_page.dart
 Purpose      : Branch create/edit master entry page.
 Company      : BizSoft Systems
 Created By   : BizSoft Frontend Framework Team

===============================================================================
*/

import 'package:bizsoft_frontend_framework/shared/inputs/bs_date_field.dart';
import 'package:bizsoft_frontend_framework/shared/inputs/bs_text_field.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../../core/footer/bs_footer_message_provider.dart';
import '../../../../../core/legal_entity/bs_current_legal_entity_provider.dart';

import '../../../../../shared/buttons/bs_action_button.dart';
import '../../../../../shared/buttons/bs_cancel_button.dart';
import '../../../../../shared/buttons/bs_new_button.dart';
import '../../../../../shared/buttons/bs_save_button.dart';

import '../../../../../shared/inputs/bs_checkbox_field.dart';
/// import '../../../../../shared/inputs/bs_text_field.dart';

import '../../../../../shared/layout/bs_detail_area.dart';
import '../../../../../shared/layout/bs_form_action_bar.dart';
import '../../../../../shared/layout/bs_form_row.dart';
import '../../../../../shared/layout/bs_master_entry_page.dart';

import '../../../../../shared/navigation/bs_breadcrumb.dart';
import '../../../../../shared/navigation/bs_breadcrumb_item.dart';

import '../controller/branch_form_controller.dart';
import '../widget/branch_form_section.dart';

class BranchFormPage extends ConsumerStatefulWidget {
  const BranchFormPage({super.key, this.branchId});

  final int? branchId;

  @override
  ConsumerState<BranchFormPage> createState() => _BranchFormPageState();
}

class _BranchFormPageState extends ConsumerState<BranchFormPage> {
  final _formKey = GlobalKey<FormState>();

  final _branchCodeController = TextEditingController();

  final _branchNameController = TextEditingController();

  final _branchManagerController = TextEditingController();
  final _regionController = TextEditingController();

  final _zoneController = TextEditingController();

  int _loadedVersion = -1;

  static const List<String> _branchTypeOptions = [
    'Head Office',
    'Bank Branch',
    'Service Office',
  ];

  @override
  void dispose() {
    _branchCodeController.dispose();
    _branchNameController.dispose();
    _regionController.dispose();
    _zoneController.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final provider = branchFormControllerProvider(widget.branchId);

    final state = ref.watch(provider);

    final notifier = ref.read(provider.notifier);

    final isNew = widget.branchId == null;

    final currentLegalEntity = ref.watch(bsCurrentLegalEntityProvider);

    if (_loadedVersion != state.loadVersion) {
      _loadedVersion = state.loadVersion;

      _branchCodeController.text = state.branchCode;

      _branchNameController.text = state.branchName;

      _branchManagerController.text = state.branchManagerId ?? '';
      _regionController.text = state.regionCode ?? '';

      _zoneController.text = state.zoneCode ?? '';
    }

    final legalEntityName = currentLegalEntity == null
        ? ''
        : currentLegalEntity.legalEntityName;
    final enabled = !state.loading && !state.saving;

    return Form(
      key: _formKey,

      child: BsMasterEntryPage(
        routeMeta: BsMasterEntryRouteMeta(
          title: isNew
              ? 'Branch Basic Information'
              : 'Branch Basic Information',

          subtitle: isNew ? 'Create branch profile' : 'Edit branch profile',

          moduleCode: 'COMMON',

          screenCode: 'BRANCH',

          recordId: widget.branchId?.toString(),

          breadcrumb: BsBreadcrumb(
            items: [
              const BsBreadcrumbItem(label: 'Home', routePath: '/'),

              const BsBreadcrumbItem(label: 'Common Setup'),

              const BsBreadcrumbItem(
                label: 'Branch',
                routePath: '/common/branches',
              ),

              BsBreadcrumbItem(label: isNew ? 'New' : 'Edit'),
            ],
          ),

          status: _buildPageStatus(state),
        ),

        pageActions: [
          BsActionButton(
            label: 'Check Duplicate',
            icon: Icons.manage_search,
            onPressed: enabled ? _checkDuplicate : null,
          ),

          if (!isNew)
            BsNewButton(
              onPressed: state.saving
                  ? null
                  : () => _openNew(context, state.isDirty),
            ),
        ],

        basicInfo: BranchFormSection(
          legalEntityName: legalEntityName,

          branchCodeController: _branchCodeController,

          branchNameController: _branchNameController,

          branchType: state.branchType,

          branchTypeOptions: _branchTypeOptions,

          onBranchCodeChanged: notifier.updateBranchCode,

          onBranchNameChanged: notifier.updateBranchName,

          onBranchTypeChanged: notifier.updateBranchType,

          enabled: !state.loading && !state.saving,
        ),

        basicInfoTitle: 'Basic Information',

        basicInfoStatus: state.isActive ? 'Active' : 'Inactive',

        detailContent: BsTabbedDetailArea(
          tabs: [
            BsDetailTab(
              title: 'Region / Zone',

              icon: Icons.location_on_outlined,

              child: _RegionZoneTab(
                regionController: _regionController,

                zoneController: _zoneController,

                enabled: !state.loading && !state.saving,

                onRegionChanged: notifier.updateRegion,

                onZoneChanged: notifier.updateZone,
              ),
            ),

            BsDetailTab(
              title: 'Responsibility',

              icon: Icons.assignment_ind_outlined,

              child: _ResponsibilityTab(
                isCostCenter: state.isCostCenter,

                isProfitCenter: state.isProfitCenter,
                isInventoryStorable: state.isInventoryStorable,

                isAssetAssignable: state.isAssetAssignable,

                isHeadOffice: state.isHeadOffice,

                isBankBranch: state.isBankBranch,

                enabled: !state.loading && !state.saving,

                onManagerChanged: notifier.updateBranchManagerId,

                onHeadOfficeChanged: notifier.updateIsHeadOffice,

                onBankBranchChanged: notifier.updateIsBankBranch,
                onCostCenterChanged: notifier.updateIsCostCenter,

                onProfitCenterChanged: notifier.updateIsProfitCenter,
                onInventoryStorableChanged: notifier.updateIsInventoryStorable,

                onAssetAssignableChanged: notifier.updateIsAssetAssignable,
              ),
            ),

            BsDetailTab(
              title: 'Status',

              icon: Icons.toggle_on_outlined,

              child: _StatusTab(
                isActive: state.isActive,
                effectiveFrom: state.effectiveFrom,

                effectiveTo: state.effectiveTo,

                onEffectiveFromChanged: notifier.updateEffectiveFrom,

                onEffectiveToChanged: notifier.updateEffectiveTo,

                enabled: !state.loading && !state.saving,

                onChanged: notifier.updateIsActive,
              ),
            ),
          ],
        ),

        formActions: BsFormActionBar(
          isLoading: state.saving,

          cancelButton: BsCancelButton(
            onPressed: () => _cancel(context, state.isDirty),
          ),

          actions: [
            BsActionButton(
              label: 'Save Draft',

              icon: Icons.mail_outline,

              onPressed: state.saving
                  ? null
                  : () => _save(context, notifier, draft: true),
            ),
          ],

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

  Widget? _buildPageStatus(BranchFormState state) {
    if (state.error == null) {
      return null;
    }

    return Text(
      state.error!,
      style: TextStyle(color: Theme.of(context).colorScheme.error),
    );
  }

  void _checkDuplicate() {
    final code = _branchCodeController.text.trim();

    final name = _branchNameController.text.trim();

    if (code.isEmpty && name.isEmpty) {
      ref
          .read(bsFooterMessageProvider.notifier)
          .showValidation(
            'Enter Branch Code or Branch Name before checking duplicate.',
          );

      return;
    }

    ref
        .read(bsFooterMessageProvider.notifier)
        .showInfo('Duplicate check is ready for backend integration.');
  }

  Future<void> _save(
    BuildContext context,
    BranchFormController notifier, {
    bool draft = false,
  }) async {
    if (!(_formKey.currentState?.validate() ?? false)) {
      ref
          .read(bsFooterMessageProvider.notifier)
          .showValidation('Please correct the highlighted fields.');

      return;
    }

    final saved = await notifier.save();

    if (saved != null && context.mounted) {
      ref
          .read(bsFooterMessageProvider.notifier)
          .showSuccess(
            draft
                ? 'Branch draft saved successfully.'
                : 'Branch saved successfully.',
          );

      // context.go('/common/branches/${saved.id}');
      
      context.go('/common/branches/');
    } else if (context.mounted) {
      ref
          .read(bsFooterMessageProvider.notifier)
          .showError('Save failed. Please try again.');
    }
  }

  Future<void> _openNew(BuildContext context, bool isDirty) async {
    final canLeave = await BsFormDirtyGuard.confirmDiscard(
      context,
      isDirty: isDirty,
    );

    if (canLeave && context.mounted) {
      context.go('/common/branches/new');
    }
  }

  Future<void> _cancel(BuildContext context, bool isDirty) async {
    final canLeave = await BsFormDirtyGuard.confirmDiscard(
      context,
      isDirty: isDirty,
    );

    if (canLeave && context.mounted) {
      context.go('/common/branches');
    }
  }
}

class _RegionZoneTab extends StatelessWidget {
  const _RegionZoneTab({
    required this.regionController,
    required this.zoneController,
    required this.enabled,
    required this.onRegionChanged,
    required this.onZoneChanged,
  });

  final TextEditingController regionController;
  final TextEditingController zoneController;

  final bool enabled;

  final ValueChanged<String?> onRegionChanged;

  final ValueChanged<String?> onZoneChanged;

  @override
  Widget build(BuildContext context) {
    return ListView(
      children: [
        BsFormRow(
          fieldWidth: 260,
          maxColumns: 2,
          children: [
            BsTextField(
              label: 'Region',
              controller: regionController,
              requiredField: true,
              enabled: enabled,
              onChanged: onRegionChanged,
            ),

            BsTextField(
              label: 'Zone',
              controller: zoneController,
              requiredField: true,
              enabled: enabled,
              onChanged: onZoneChanged,
            ),
          ],
        ),
      ],
    );
  }
}

class _ResponsibilityTab extends StatelessWidget {
  const _ResponsibilityTab({
    // required this.branchManagerController,
    required this.isHeadOffice,
    required this.isBankBranch,
    required this.enabled,
    required this.onManagerChanged,
    required this.onHeadOfficeChanged,
    required this.onBankBranchChanged,
    required this.isCostCenter,
    required this.isProfitCenter,
    required this.isInventoryStorable,
    required this.isAssetAssignable,
    required this.onCostCenterChanged,
    required this.onProfitCenterChanged,
    required this.onInventoryStorableChanged,
    required this.onAssetAssignableChanged,
  });

  // final TextEditingController
  //     // branchManagerController;

  final bool isHeadOffice;
  final bool isBankBranch;
  final bool isCostCenter;
  final bool isProfitCenter;
  final bool isInventoryStorable;
  final bool isAssetAssignable;

  final bool enabled;

  final ValueChanged<String> onManagerChanged;

  final ValueChanged<bool> onHeadOfficeChanged;

  final ValueChanged<bool> onBankBranchChanged;
  final ValueChanged<bool> onCostCenterChanged;

  final ValueChanged<bool> onProfitCenterChanged;
  final ValueChanged<bool> onInventoryStorableChanged;

  final ValueChanged<bool> onAssetAssignableChanged;

  @override
  Widget build(BuildContext context) {
    return ListView(
      children: [
        BsFormRow(
          fieldWidth: 260,
          maxColumns: 3,
          children: [
            BsCheckboxField(
              label: 'Is_Cost_Center',
              value: isCostCenter,
              onChanged: enabled ? onCostCenterChanged : (_) {},
            ),

            BsCheckboxField(
              label: 'Is_Profit_Center',
              value: isProfitCenter,
              onChanged: enabled ? onProfitCenterChanged : (_) {},
            ),
            BsCheckboxField(
              label: 'Is_Inventory_Storable',
              value: isInventoryStorable,
              onChanged: enabled ? onInventoryStorableChanged : (_) {},
            ),

            BsCheckboxField(
              label: 'Is_Asset_Assignable',
              value: isAssetAssignable,
              onChanged: enabled ? onAssetAssignableChanged : (_) {},
            ),

            BsCheckboxField(
              label: 'Head Office',
              value: isHeadOffice,
              onChanged: enabled ? onHeadOfficeChanged : (_) {},
            ),

            BsCheckboxField(
              label: 'Bank Branch',
              value: isBankBranch,
              onChanged: enabled ? onBankBranchChanged : (_) {},
            ),
          ],
        ),
      ],
    );
  }
}

class _StatusTab extends StatelessWidget {
  const _StatusTab({
    required this.isActive,
    required this.enabled,
    required this.onChanged,
    required this.effectiveFrom,
    required this.effectiveTo,
    required this.onEffectiveFromChanged,
    required this.onEffectiveToChanged,
  });

  final bool isActive;
  final bool enabled;
  final DateTime? effectiveFrom;

  final DateTime? effectiveTo;

  final ValueChanged<bool> onChanged;
  final ValueChanged<DateTime?> onEffectiveFromChanged;

  final ValueChanged<DateTime?> onEffectiveToChanged;

  Future<void> _selectDate(
    BuildContext context, {
    required DateTime? currentDate,
    required ValueChanged<DateTime?> onChanged,
  }) async {
    final now = DateTime.now();

    final selected = await showDatePicker(
      context: context,
      initialDate: currentDate ?? now,
      firstDate: DateTime(2000),
      lastDate: DateTime(2100),
    );

    if (selected != null) {
      onChanged(selected);
    }
  }

  String _formatDate(DateTime? date) {
    if (date == null) {
      return '';
    }

    final month = date.month.toString().padLeft(2, '0');

    final day = date.day.toString().padLeft(2, '0');

    return '${date.year}-$month-$day';
  }

  @override
  Widget build(BuildContext context) {
    return ListView(
      children: [
        BsFormRow(
          fieldWidth: 260,
          maxColumns: 3,
          children: [
            BsCheckboxField(
              label: 'Active',
              value: isActive,
              onChanged: enabled ? onChanged : (_) {},
            ),

             GestureDetector(
              behavior: HitTestBehavior.opaque,
              onTap: enabled
                  ? () => _selectDate(
                      context,
                      currentDate: effectiveFrom,
                      onChanged: onEffectiveFromChanged,
                    )
                  : null,
              child: AbsorbPointer(
                child: BsDateField(
                  label: 'Effective From',
                  controller: TextEditingController(
                    text: _formatDate(effectiveFrom),
                  ),
                ),
              ),
            ),

GestureDetector(
              behavior: HitTestBehavior.opaque,
              onTap: enabled
                  ? () => _selectDate(
                      context,
                      currentDate: effectiveTo,
                      onChanged: onEffectiveToChanged,
                    )
                  : null,
              child: AbsorbPointer(
                child: BsDateField(
                  label: 'Effective To',
                  controller: TextEditingController(
                    text: _formatDate(effectiveTo),
                  ),
                ),
              ),
            ),
          ],
        ),

        const SizedBox(height: 12),

        Text(
          isActive
              ? 'This branch is active and available for use.'
              : 'This branch is inactive and cannot be used for new transactions.',
          style: Theme.of(context).textTheme.bodySmall,
        ),
      ],
    );
  }
}
