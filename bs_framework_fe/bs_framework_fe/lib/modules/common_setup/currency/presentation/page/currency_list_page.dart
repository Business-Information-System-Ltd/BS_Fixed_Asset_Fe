/*
===============================================================================
 BizSoft Frontend Framework
===============================================================================

 File Name    : currency_list_page.dart
 Purpose      : Currency list page template.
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
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../../shared/feedback/bs_error_state.dart';
import '../../../../../shared/layout/bs_page.dart';
import '../controller/currency_list_controller.dart';

class CurrencyListPage extends ConsumerWidget {
  const CurrencyListPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final currencies = ref.watch(currencyListControllerProvider);
    return BsPage(
      title: 'Currencies',
      body: currencies.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (error, _) => BsErrorState(message: error.toString()),
        data: (items) => ListView(
          children: [
            for (final item in items)
              ListTile(
                title: Text('${item.code} - ${item.name}'),
                subtitle: Text('Decimal places: ${item.decimalPlaces}'),
              ),
          ],
        ),
      ),
    );
  }
}
