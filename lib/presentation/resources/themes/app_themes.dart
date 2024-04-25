part of 'themes_part.dart';

class AppThemes {
  static ThemeData lightTheme = ThemeData(
    bottomNavigationBarTheme: BottomNavigationBarStyle.bottomNavigationBar,
    tabBarTheme: AppTabBarStyles.tabBarTheme,
    textTheme: AppTextStyles.appTextStyles,
    inputDecorationTheme: AppInputStyles.inputDecoration,
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: AppButtonStyles.elevatedButtonTheme.style,
    ),
    outlinedButtonTheme: OutlinedButtonThemeData(
      style: AppButtonStyles.outlinedButtonTheme.style,
    ),
    textButtonTheme: TextButtonThemeData(
      style: AppButtonStyles.textButtonTheme.style,
    ),
  );
}
