part of 'extensions_part.dart';

extension DateTimeExtension on DateTime {
  String format({String format = 'dd-MM-yyyy'}) {
    return DateFormat(format).format(this);
  }
}
