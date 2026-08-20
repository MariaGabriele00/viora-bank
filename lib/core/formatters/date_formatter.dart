import 'package:intl/intl.dart';

abstract final class AppDateFormatter {
  static final DateFormat _short = DateFormat('dd/MM/yyyy');
  static final DateFormat _dateTime = DateFormat('dd/MM/yyyy HH:mm');

  static String short(DateTime date) => _short.format(date);

  static String dateTime(DateTime date) => _dateTime.format(date);
}
