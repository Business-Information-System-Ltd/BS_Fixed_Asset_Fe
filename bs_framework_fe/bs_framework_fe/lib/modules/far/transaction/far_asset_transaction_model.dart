/*
===============================================================================
 BizSoft Frontend Framework
===============================================================================

 File Name    : far_asset_transaction_model.dart
 Purpose      : FAR asset transaction placeholder model.
 Company      : BizSoft Systems
 Created By   : BizSoft Frontend Framework Team

 Notes        :
 - This is a common framework widget or source file.
 - Do not add FAR, HR, Partner, or module-specific business logic here unless this file is inside a module folder.
 - Use Theme.of(context) to support future theme changes where UI styling is needed.
 - Business screens should use BizSoft reusable widgets instead of raw Flutter widgets.

===============================================================================
*/
class FarAssetTransactionModel {
  const FarAssetTransactionModel({
    required this.id,
    required this.transactionNo,
    required this.transactionType,
  });

  final int id;
  final String transactionNo;
  final String transactionType;
}
