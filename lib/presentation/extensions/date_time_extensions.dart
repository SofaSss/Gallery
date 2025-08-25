part of 'extensions_part.dart';

extension DateTimeExtension on DateTime {
  String format() {
    return DateFormat('dd.MM.yyyy').format(this);
  }
}
