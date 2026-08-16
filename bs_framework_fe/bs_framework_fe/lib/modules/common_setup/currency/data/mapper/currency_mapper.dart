/*
===============================================================================
 BizSoft Frontend Framework
===============================================================================

 File Name    : currency_mapper.dart
 Purpose      : Currency DTO to domain mapper.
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
import '../dto/currency_dto.dart';

class CurrencyMapper {
  const CurrencyMapper._();

  static Currency fromDto(CurrencyDto dto) {
    return Currency(
      id: dto.id,
      code: dto.code,
      name: dto.name,
      decimalPlaces: dto.decimalPlaces,
    );
  }
}
