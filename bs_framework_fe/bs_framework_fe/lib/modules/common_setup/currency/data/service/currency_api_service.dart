/*
===============================================================================
 BizSoft Frontend Framework
===============================================================================

 File Name    : currency_api_service.dart
 Purpose      : Currency API service template.
 Company      : BizSoft Systems
 Created By   : BizSoft Frontend Framework Team

 Notes        :
 - This is a common framework widget or source file.
 - Do not add FAR, HR, Partner, or module-specific business logic here unless this file is inside a module folder.
 - Use Theme.of(context) to support future theme changes where UI styling is needed.
 - Business screens should use BizSoft reusable widgets instead of raw Flutter widgets.

===============================================================================
*/
import '../dto/currency_dto.dart';

class CurrencyApiService {
  Future<List<CurrencyDto>> getCurrencies() async {
    return const [
      CurrencyDto(id: 1, code: 'MMK', name: 'Myanmar Kyat', decimalPlaces: 0),
      CurrencyDto(id: 2, code: 'USD', name: 'US Dollar', decimalPlaces: 2),
    ];
  }
}
