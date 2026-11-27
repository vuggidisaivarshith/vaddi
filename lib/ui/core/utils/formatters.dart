import 'package:decimal/decimal.dart';
import 'package:intl/intl.dart';

/// Shared Indian currency and date formatters.
class AppFormatters {
  AppFormatters._();

  static final NumberFormat _inr = NumberFormat.currency(
    locale: 'en_IN',
    symbol: '₹',
    decimalDigits: 2,
  );

  static final DateFormat _date = DateFormat('dd MMM yyyy');
  static final DateFormat _dateTime = DateFormat('dd MMM yyyy, hh:mm a');

  static String currency(Decimal value) =>
      _inr.format(double.parse(value.toString()));

  static String date(DateTime value) => _date.format(value);

  static String dateTime(DateTime value) => _dateTime.format(value);
}
