/*
===============================================================================
 BizSoft Frontend Framework
===============================================================================

 File Name    : bs_permission_provider.dart
 Purpose      : Riverpod providers for mock user context and permission service.
 Company      : BizSoft Systems
 Created By   : BizSoft Frontend Framework Team

 Notes        :
 - This is a common framework widget or source file.
 - Do not add FAR, HR, Partner, or module-specific business logic here unless this file is inside a module folder.
 - Use Theme.of(context) to support future theme changes where UI styling is needed.
 - Business screens should use BizSoft reusable widgets instead of raw Flutter widgets.

===============================================================================
*/
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'bs_permission_service.dart';
import 'bs_user_context.dart';

final bsCurrentUserProvider = Provider<BsUserContext>((ref) {
  return const BsUserContext(
    userId: 'u001',
    displayName: 'Ye Yint Win',
    email: 'yeyint.win@gmail.com',
    roles: ['Admin', 'Consultant'],
    allowedCompanyIds: ['BIZSOFT', 'DEMO'],
    permissions: {
      'DASHBOARD.VIEW',
      'COMMON.BRANCH.VIEW',
      'COMMON.DEPARTMENT.VIEW',
      'COMMON.CURRENCY.VIEW',
      'COMMON.PARTNER.VIEW',
      'COMMON.SUPPLIER.VIEW',
      'FAR.ASSET.VIEW',
      'FAR.TRANSACTION.VIEW',
      'FAR.REPORT.ASSET_REGISTER',
      'SETTINGS.VIEW',
    },
  );
});

final bsPermissionServiceProvider = Provider<BsPermissionService>((ref) {
  return BsPermissionService(ref.watch(bsCurrentUserProvider));
});
