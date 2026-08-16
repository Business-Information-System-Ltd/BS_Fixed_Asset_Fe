/*
===============================================================================
 BizSoft Frontend Framework
===============================================================================

 File Name    : department_basic_info_section.dart
 Purpose      : Department basic identity fields for master entry page example.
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

import '../../../../../shared/inputs/bs_dropdown_field.dart';
import '../../../../../shared/inputs/bs_text_field.dart';
import '../../../../../shared/layout/bs_form_row.dart';

class DepartmentBasicInfoSection extends StatelessWidget {
  const DepartmentBasicInfoSection({
    super.key,
    required this.codeController,
    required this.nameController,
    required this.branchCode,
    required this.isActive,
    required this.onCodeChanged,
    required this.onNameChanged,
    required this.onBranchChanged,
    required this.onStatusChanged,
    this.enabled = true,
  });

  final TextEditingController codeController;
  final TextEditingController nameController;
  final String branchCode;
  final bool isActive;
  final ValueChanged<String> onCodeChanged;
  final ValueChanged<String> onNameChanged;
  final ValueChanged<String?> onBranchChanged;
  final ValueChanged<bool?> onStatusChanged;
  final bool enabled;

  @override
  Widget build(BuildContext context) {
    return BsFormRow(
      children: [
        BsTextField(
          label: 'Code',
          controller: codeController,
          requiredField: true,
          enabled: enabled,
          maxLength: 20,
          onChanged: onCodeChanged,
        ),
        BsTextField(
          label: 'Name',
          controller: nameController,
          requiredField: true,
          enabled: enabled,
          maxLength: 120,
          onChanged: onNameChanged,
        ),
        BsDropdownField<String>(
          label: 'Branch',
          value: branchCode,
          requiredField: true,
          onChanged: enabled ? onBranchChanged : null,
          items: const [
            DropdownMenuItem(value: 'YGN', child: Text('Yangon')),
            DropdownMenuItem(value: 'MDY', child: Text('Mandalay')),
            DropdownMenuItem(value: 'NPT', child: Text('Naypyitaw')),
          ],
        ),
        BsDropdownField<bool>(
          label: 'Status',
          value: isActive,
          requiredField: true,
          onChanged: enabled ? onStatusChanged : null,
          items: const [
            DropdownMenuItem(value: true, child: Text('Active')),
            DropdownMenuItem(value: false, child: Text('Inactive')),
          ],
        ),
      ],
    );
  }
}
