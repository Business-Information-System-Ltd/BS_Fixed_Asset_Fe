/*
===============================================================================
 BizSoft Frontend Framework
===============================================================================

 File Name    : far_movement_report_page.dart
 Purpose      : FAR movement report placeholder.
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

import '../../../shared/layout/bs_page.dart';

class FarMovementReportPage extends StatelessWidget {
  const FarMovementReportPage({super.key});

  @override
  Widget build(BuildContext context) {
    return const BsPage(title: 'Movement Report', body: Center(child: Text('Movement report')));
  }
}
