import 'package:intl/intl.dart';

class FormatterTypes {
  static int currencyToInteger(String? value) {
    if (value == "" || value == null) return 0;

    final currencyClear = value.replaceAll(".", "");

    return int.tryParse(currencyClear) ?? 0;
  }

  static String integerToCurrency(int value) {
    final formattedCurrency = NumberFormat.decimalPattern('es_CO');

    return formattedCurrency.format(value);
  }
}
