part of 'themes.dart';

class AppInputStyles {
  static InputDecorationTheme inputDecoration = InputDecorationTheme(
    border: OutlineInputBorder(
      // Определяем внешний вид границы
      borderRadius: BorderRadius.circular(10.0), // Скругление углов
      borderSide: BorderSide(color: AppColors.gray), // Цвет и толщина границы
    ),
  );
}
