part of 'themes.dart';

class AppButtonStyles {
  static final elevatedButtonTheme = ElevatedButtonThemeData(
    style: ButtonStyle(
        shape: MaterialStateProperty.all( // свойство, которое позволяет определить форму (геометрию) виджета,
          RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
          ),
        ),

        textStyle: MaterialStateProperty.all(
          const TextStyle(
            fontWeight: FontWeight.w500,
            fontSize: 16,
            //height: 22,
            fontFamily: 'Roboto',
          ),
        ),

        backgroundColor: MaterialStateProperty.resolveWith(
            // метод, который используется для определения значения свойства на основе состояния виджет
            (states) {
          if (states.contains(MaterialState.disabled)) {
            return AppColors.grayLight;
          } else if (states.contains(MaterialState.pressed)) {
            return AppColors.main;
          }
          return AppColors.black;
        }),

        foregroundColor: MaterialStateProperty.resolveWith((states) =>
            states.contains(MaterialState.disabled)
                ? AppColors.gray
                : AppColors.white),

        padding: MaterialStateProperty.all(const EdgeInsets.symmetric(vertical: 10, horizontal: 44)),

  ),
  );

  static final outlinedButtonTheme = OutlinedButtonThemeData(
    style: ButtonStyle(
      shape: MaterialStateProperty.all( // свойство, которое позволяет определить форму (геометрию) виджета,
        RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(10),
        ),
      ),

      textStyle: MaterialStateProperty.all(
        const TextStyle(
          fontWeight: FontWeight.w500,
          fontSize: 16,
          //height: 22,
          fontFamily: 'Roboto',
        ),
      ),

      side: MaterialStateProperty.resolveWith(
        // метод, который используется для определения значения свойства на основе состояния виджет
              (states) {
            if (states.contains(MaterialState.disabled)) {
              return const BorderSide(color: AppColors.grayLight);
            } else if (states.contains(MaterialState.pressed)) {
              return const BorderSide(color: AppColors.main);
            }
            return const BorderSide(color: AppColors.black);
          }),

      foregroundColor: MaterialStateProperty.resolveWith((states){
        if (states.contains(MaterialState.disabled)) {
          return AppColors.grayLight;
        } else if (states.contains(MaterialState.pressed)) {
          return  AppColors.main;
        }
        return  AppColors.black;
      }),

      padding: MaterialStateProperty.all(const EdgeInsets.symmetric(vertical: 10, horizontal: 44)),
    ),
  );

  static final textButtonTheme = TextButtonThemeData(
    style: ButtonStyle(

      textStyle: MaterialStateProperty.all(
        const TextStyle(
          fontWeight: FontWeight.w500,
          fontSize: 16,
          //height: 22,
          fontFamily: 'Roboto',
        ),
      ),

      foregroundColor: MaterialStateProperty.resolveWith((states){
        if (states.contains(MaterialState.disabled)) {
          return AppColors.grayLight;
        } else if (states.contains(MaterialState.pressed)) {
          return  AppColors.main;
        }
        return  AppColors.black;
      }),

      padding: MaterialStateProperty.all(const EdgeInsets.symmetric(vertical: 10, horizontal: 44)),
    ),
  );

}

