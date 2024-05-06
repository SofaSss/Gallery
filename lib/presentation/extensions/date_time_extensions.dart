part of 'extensions_part.dart';

extension DateTimeExtension on DateTime {
  String format(String format) {
    return DateFormat(format).format(this);
  }
}
