/*
===============================================================================
 BizSoft Frontend Framework
===============================================================================

 File Name    : far_asset_register_report_page.dart
 Purpose      : FAR asset register report placeholder.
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

import '../../../shared/buttons/bs_search_button.dart';
import '../../../shared/filters/bs_filter_panel.dart';
import '../../../shared/filters/bs_report_date_filter.dart';
import '../../../shared/filters/bs_report_date_models.dart';
import '../../../shared/layout/bs_page.dart';
import '../../../shared/layout/bs_toolbar.dart';

class FarAssetRegisterReportPage extends StatefulWidget {
  const FarAssetRegisterReportPage({super.key});

  @override
  State<FarAssetRegisterReportPage> createState() => _FarAssetRegisterReportPageState();
}

class _FarAssetRegisterReportPageState extends State<FarAssetRegisterReportPage> {
  BsDateRangeFilterResult? _dateRange;

  @override
  Widget build(BuildContext context) {
    return BsPage(
      title: 'Asset Register Report',
      toolbar: BsToolbar(children: [BsSearchButton(onPressed: () {})]),
      filterPanel: BsFilterPanel(
        child: BsReportDateFilter(onChanged: (value) => setState(() => _dateRange = value)),
      ),
      body: Center(
        child: Text(
          _dateRange == null
              ? 'Choose report filters.'
              : 'Report from ${_dateRange!.fromDate} to ${_dateRange!.toDate}',
        ),
      ),
    );
  }
}
