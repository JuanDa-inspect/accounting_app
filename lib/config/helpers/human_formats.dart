import 'package:intl/date_symbol_data_local.dart';
import 'package:intl/intl.dart';

class HumanFormats {
  static Future<void> initialize() async {
    await initializeDateFormatting('es_ES', null);
  }

  static String money(String value) {
    final number = double.tryParse(value) ?? 0.0;

    final formatterMoney =
        NumberFormat.currency(symbol: '\$', decimalDigits: 0, locale: 'en_US')
            .format(number);

    return formatterMoney;
  }
}
