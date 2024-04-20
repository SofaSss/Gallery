part of 'themes.dart';

class AppTabBarStyles {
  static final tabBarTheme = TabBarTheme(
    indicatorColor: AppColors.main,
    unselectedLabelColor: AppColors.gray,
    labelColor: MaterialStateColor.resolveWith((states) {
      if (states.contains(MaterialState.selected)) {
        return AppColors.black;
      } else if (states.contains(MaterialState.pressed)) {
        return AppColors.main;
      }
      return AppColors.grayLight;
    }
    ),
  );
}

// MaterialStateProperty.resolveWith (
//         (states){
//       if (states.contains(MaterialState.selected)) {
//         return AppColors.black;
//       } else if (states.contains(MaterialState.pressed)) {
//         return  AppColors.main;
//       }
//       return  AppColors.grayLight;
//     }
//     ),
//);
