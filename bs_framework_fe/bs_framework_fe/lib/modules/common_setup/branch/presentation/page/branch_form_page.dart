// /*
// ===============================================================================
//  BizSoft Frontend Framework
// ===============================================================================

//  File Name    : branch_form_page.dart
//  Purpose      : Branch create/edit form golden example.
//  Company      : BizSoft Systems
//  Created By   : BizSoft Frontend Framework Team

//  Notes        :
//  - This is a common framework widget or source file.
//  - Do not add FAR, HR, Partner, or module-specific business logic here unless this file is inside a module folder.
//  - Use Theme.of(context) to support future theme changes where UI styling is needed.
//  - Business screens should use BizSoft reusable widgets instead of raw Flutter widgets.

// ===============================================================================
// */
// import 'package:flutter/material.dart';
// import 'package:flutter_riverpod/flutter_riverpod.dart';
// import 'package:go_router/go_router.dart';

// import '../../../../../core/footer/bs_footer_message_provider.dart';
// import '../../../../../shared/buttons/bs_cancel_button.dart';
// import '../../../../../shared/buttons/bs_delete_button.dart';
// import '../../../../../shared/buttons/bs_new_button.dart';
// import '../../../../../shared/buttons/bs_save_button.dart';
// import '../../../../../shared/dialogs/bs_confirm_dialog.dart';
// import '../../../../../shared/feedback/bs_loading_overlay.dart';
// import '../../../../../shared/layout/bs_form_action_bar.dart';
// import '../../../../../shared/layout/bs_page.dart';
// import '../../../../../shared/layout/bs_page_header.dart';
// import '../../../../../shared/navigation/bs_breadcrumb.dart';
// import '../../../../../shared/navigation/bs_breadcrumb_item.dart';
// import '../controller/branch_form_controller.dart';
// import '../widget/branch_form_section.dart';

// class BranchFormPage extends ConsumerStatefulWidget {
//   const BranchFormPage({super.key, this.branchId});

//   final int? branchId;

//   @override
//   ConsumerState<BranchFormPage> createState() => _BranchFormPageState();
// }

// class _BranchFormPageState extends ConsumerState<BranchFormPage> {
//   final _formKey = GlobalKey<FormState>();
//   final _codeController = TextEditingController();
//   final _nameController = TextEditingController();
//   bool _isActive = true;
//   int? _loadedBranchId;

//   @override
//   void dispose() {
//     _codeController.dispose();
//     _nameController.dispose();
//     super.dispose();
//   }

//   @override
//   Widget build(BuildContext context) {
//     final provider = branchFormControllerProvider(widget.branchId);
//     final state = ref.watch(provider);
//     final branch = state.branch;
//     final isNew = widget.branchId == null;

//     if (branch != null && _loadedBranchId != branch.id) {
//       _loadedBranchId = branch.id;
//       _codeController.text = branch.code;
//       _nameController.text = branch.name;
//       _isActive = branch.isActive;
//     }

//     return BsPage(
//       title: isNew ? 'New Branch' : 'Edit Branch',
//       breadcrumb: BsBreadcrumb(
//         items: [
//           const BsBreadcrumbItem(label: 'Home', routePath: '/'),
//           const BsBreadcrumbItem(label: 'Common Setup'),
//           const BsBreadcrumbItem(
//             label: 'Branch',
//             routePath: '/common/branches',
//           ),
//           BsBreadcrumbItem(label: isNew ? 'New' : 'Edit'),
//         ],
//       ),
//       header: BsPageHeader(
//         title: isNew ? 'New Branch' : 'Edit Branch',
//         actions: [
//           BsNewButton(onPressed: () => context.go('/common/branches/new')),
//           if (!isNew)
//             BsDeleteButton(
//               onPressed: state.saving ? null : () => _delete(context, ref),
//             ),
//         ],
//       ),
//       messagePanel: state.error == null
//           ? null
//           : Text(
//               state.error!,
//               style: TextStyle(color: Theme.of(context).colorScheme.error),
//             ),
//       body: BsLoadingOverlay(
//         isLoading: state.loading || state.saving,
//         child: Form(
//           key: _formKey,
//           child: ListView(
//             children: [
//               BranchFormSection(
//                 codeController: _codeController,
//                 nameController: _nameController,
//                 isActive: _isActive,
//                 onActiveChanged: (value) => setState(() => _isActive = value),
//               ),
//             ],
//           ),
//         ),
//       ),
//       footer: BsFormActionBar(
//         isLoading: state.saving,
//         cancelButton: BsCancelButton(
//           onPressed: () => context.go('/common/branches'),
//         ),
//         saveButton: BsSaveButton(
//           onPressed: state.saving ? null : () => _save(context, ref),
//         ),
//       ),
//     );
//   }

//   Future<void> _save(BuildContext context, WidgetRef ref) async {
//     if (!(_formKey.currentState?.validate() ?? false)) {
//       ref
//           .read(bsFooterMessageProvider.notifier)
//           .showValidation('Please correct the highlighted fields.');
//       return;
//     }
//     final saved = await ref
//         .read(branchFormControllerProvider(widget.branchId).notifier)
//         .save(
//           code: _codeController.text.trim().toUpperCase(),
//           name: _nameController.text.trim(),
//           isActive: _isActive,
//         );
//     if (saved != null && context.mounted) {
//       ref.read(bsFooterMessageProvider.notifier).showSuccess('Branch saved.');
//       context.go('/common/branches/${saved.id}');
//     } else if (context.mounted) {
//       ref
//           .read(bsFooterMessageProvider.notifier)
//           .showError('Save failed. Please try again.');
//     }
//   }

//   Future<void> _delete(BuildContext context, WidgetRef ref) async {
//     final ok = await BsConfirmDialog.show(
//       context: context,
//       title: 'Delete Branch',
//       message: 'Do you want to delete this branch?',
//     );
//     if (!ok) {
//       return;
//     }
//     await ref
//         .read(branchFormControllerProvider(widget.branchId).notifier)
//         .delete();
//     if (context.mounted) {
//       ref.read(bsFooterMessageProvider.notifier).showWarning('Branch deleted.');
//       context.go('/common/branches');
//     }
//   }
// }
