/*
===============================================================================
 BizSoft Frontend Framework
===============================================================================

 File Name    : branch_form_section.dart
 Purpose      : Branch form section widget.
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

import '../../../../../shared/inputs/bs_checkbox_field.dart';
import '../../../../../shared/inputs/bs_text_field.dart';
import '../../../../../shared/layout/bs_form_row.dart';
import '../../../../../shared/layout/bs_section_card.dart';

class BranchFormSection extends StatelessWidget {
  const BranchFormSection({
    super.key,
    required this.codeController,
    required this.nameController,
    required this.isActive,
    required this.onActiveChanged,
  });

  final TextEditingController codeController;
  final TextEditingController nameController;
  final bool isActive;
  final ValueChanged<bool> onActiveChanged;

  @override
  Widget build(BuildContext context) {
    return BsSectionCard(
      title: 'Branch Information',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          BsFormRow(
            children: [
              BsTextField(label: 'Branch Code', controller: codeController, requiredField: true, maxLength: 20),
              BsTextField(label: 'Branch Name', controller: nameController, requiredField: true, maxLength: 100),
            ],
          ),
          const SizedBox(height: 12),
          SizedBox(
            width: 240,
            child: BsCheckboxField(label: 'Active', value: isActive, onChanged: onActiveChanged),
          ),
        ],
      ),
    );
  }
}
