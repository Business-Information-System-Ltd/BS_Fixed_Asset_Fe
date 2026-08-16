/*
===============================================================================
 BizSoft Frontend Framework
===============================================================================

 File Name    : currency_list_controller.dart
 Purpose      : Currency list controller template.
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

import '../../data/repository/currency_repository.dart';
import '../../data/service/currency_api_service.dart';
import '../../domain/model/currency.dart';

final currencyRepositoryProvider = Provider<CurrencyRepository>((ref) {
  return CurrencyRepository(CurrencyApiService());
});

final currencyListControllerProvider = FutureProvider<List<Currency>>((ref) {
  return ref.watch(currencyRepositoryProvider).getCurrencies();
});
