/*
===============================================================================
 BizSoft Frontend Framework
===============================================================================

 File Name    : currency_form_page.dart
 Purpose      : Currency form page template.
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

import '../../../../../shared/layout/bs_page.dart';
import '../../../../../shared/layout/bs_section_card.dart';

class CurrencyFormPage extends StatelessWidget {
  const CurrencyFormPage({super.key});

  @override
  Widget build(BuildContext context) {
    return const BsPage(
      title: 'New Currency',
      body: BsSectionCard(
        title: 'Currency Information',
        child: Text('Use BranchFormPage as the implementation pattern.'),
      ),
    );
  }
}
