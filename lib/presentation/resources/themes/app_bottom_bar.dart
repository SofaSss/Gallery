part of 'themes_part.dart';

class BottomNavigationBarStyle {
  static BottomNavigationBarThemeData bottomNavigationBar =
      const BottomNavigationBarThemeData(
    showSelectedLabels: false,
    showUnselectedLabels: false,
    selectedIconTheme: IconThemeData(
      color: AppColors.main,
    ),
    unselectedIconTheme: IconThemeData(
      color: AppColors.main,
    ),
  );
}
