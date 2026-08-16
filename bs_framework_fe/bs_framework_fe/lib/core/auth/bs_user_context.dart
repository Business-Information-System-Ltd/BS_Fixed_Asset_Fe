/*
===============================================================================
 BizSoft Frontend Framework
===============================================================================

 File Name    : bs_user_context.dart
 Purpose      : Current user context model for shell permissions and allowed companies.
 Company      : BizSoft Systems
 Created By   : BizSoft Frontend Framework Team

 Notes        :
 - This is a common framework widget or source file.
 - Do not add FAR, HR, Partner, or module-specific business logic here unless this file is inside a module folder.
 - Use Theme.of(context) to support future theme changes where UI styling is needed.
 - Business screens should use BizSoft reusable widgets instead of raw Flutter widgets.

===============================================================================
*/
class BsUserContext {
  const BsUserContext({
    required this.userId,
    required this.displayName,
    required this.email,
    this.roles = const <String>[],
    this.permissions = const <String>{},
    this.allowedCompanyIds = const <String>[],
  });

  final String userId;
  final String displayName;
  final String email;
  final List<String> roles;
  final Set<String> permissions;
  final List<String> allowedCompanyIds;

  String get primaryRole => roles.isEmpty ? 'User' : roles.first;
}