import 'package:intl/intl.dart';

extension DateTimeExtension on DateTime {
  String get formattedDateTime {
    return DateFormat.MMMd().add_Hm().format(toLocal());
  }
}
