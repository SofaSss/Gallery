part of 'themes_part.dart';

class AppThemes {
  static ThemeData lightTheme = ThemeData(
    bottomNavigationBarTheme: const BottomNavigationBarThemeData(
      showSelectedLabels: false,
      showUnselectedLabels: false,
      selectedIconTheme: IconThemeData(
        color: AppColors.main,
      ),
      unselectedIconTheme: IconThemeData(
        color: AppColors.main,
      ),
    ),
    tabBarTheme: TabBarTheme(
      indicatorColor: AppColors.main,
      unselectedLabelColor: AppColors.gray,
      labelColor: MaterialStateColor.resolveWith(
        (states) {
          if (states.contains(MaterialState.selected)) {
            return AppColors.black;
          } else if (states.contains(MaterialState.pressed)) {
            return AppColors.main;
          }
          return AppColors.grayLight;
        },
      ),
    ),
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
    appBarTheme: const AppBarTheme(
      systemOverlayStyle: SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: Brightness.dark,
        statusBarBrightness: Brightness.light,
      ),
    ),
  );
}
