import 'package:flutter/material.dart';
import 'package:gallery/presentation/resources/app_colors/app_colors.dart';

part 'app_text_styles.dart';

part 'app_button_styles.dart';

part 'app_tab_bar_styles.dart';

part 'app_input_styles.dart';

class Themes {
  static ThemeData lightTheme = ThemeData(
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

   // fontFamily: 'Roboto',
  );

}
