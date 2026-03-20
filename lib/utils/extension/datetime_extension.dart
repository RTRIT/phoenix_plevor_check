import 'package:intl/intl.dart';

extension DateTimeExtension on DateTime {
  String toFormatString({String format = 'yyyy-MM-dd'}) {
    return DateFormat(format).format(this);
  }
}