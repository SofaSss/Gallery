part of 'extensions_part.dart';

extension ContextExtension on BuildContext{
Size get screenSize => MediaQuery.of(this).size;
TextTheme get textTheme => Theme.of(this).textTheme;
}