/*
===============================================================================
 BizSoft Frontend Framework
===============================================================================

 File Name    : currency_repository.dart
 Purpose      : Currency repository template.
 Company      : BizSoft Systems
 Created By   : BizSoft Frontend Framework Team

 Notes        :
 - This is a common framework widget or source file.
 - Do not add FAR, HR, Partner, or module-specific business logic here unless this file is inside a module folder.
 - Use Theme.of(context) to support future theme changes where UI styling is needed.
 - Business screens should use BizSoft reusable widgets instead of raw Flutter widgets.

===============================================================================
*/
import '../../domain/model/currency.dart';
import '../mapper/currency_mapper.dart';
import '../service/currency_api_service.dart';

class CurrencyRepository {
  const CurrencyRepository(this._service);

  final CurrencyApiService _service;

  Future<List<Currency>> getCurrencies() async {
    final dtos = await _service.getCurrencies();
    return dtos.map(CurrencyMapper.fromDto).toList();
  }
}
