part of 'themes_part.dart';

class AppInputStyles {
  static InputDecorationTheme inputDecoration = InputDecorationTheme(
    enabledBorder: OutlineInputBorder(
      borderSide: const BorderSide(width: 1, color: AppColors.gray),
      borderRadius: BorderRadius.circular(10),
      gapPadding: 12,
    ),
    focusedBorder: OutlineInputBorder(
      borderSide: const BorderSide(width: 1, color: AppColors.gray),
      borderRadius: BorderRadius.circular(10),
    ),
    errorBorder: OutlineInputBorder(
      borderSide: const BorderSide(width: 1, color: AppColors.errorRed),
      borderRadius: BorderRadius.circular(10),
    ),
    focusedErrorBorder: OutlineInputBorder(
      borderSide: const BorderSide(width: 1, color: AppColors.errorRed),
      borderRadius: BorderRadius.circular(10),
    ),
    disabledBorder: OutlineInputBorder(
      borderSide: const BorderSide(width: 1, color: AppColors.grayLight),
      borderRadius: BorderRadius.circular(10),
    ),
    labelStyle: const TextStyle(
      color: AppColors.gray,
      fontWeight: FontWeight.w400,
      fontSize: 16,
      fontFamily: 'Roboto',
    ),
    contentPadding:
        const EdgeInsets.symmetric(vertical: 10.0, horizontal: 11.0),
  );
}
