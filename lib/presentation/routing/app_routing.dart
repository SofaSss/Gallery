import 'package:auto_route/auto_route.dart';
import '../screens/add_photo/add_photo_part.dart';
import '../screens/auth/on_boarding/on_boarding_part.dart';
import '../screens/auth/signin/signin_part.dart';
import '../screens/auth/signup/signup_part.dart';
import '../screens/bottom_navigation/bottom_navigation_part.dart';
import '../screens/general_page/general_page_part.dart';
import '../screens/profile/profile_part.dart';

part 'app_routing.gr.dart';

@AutoRouterConfig()
class AppRouting extends _$AppRouting {
  @override
  List<AutoRoute> get routes => [
        AutoRoute(
          page: OnBoardingRoute.page,
          initial: true,
          path: '/',
        ),
        AutoRoute(page: SignInRoute.page),
        AutoRoute(page: SignUpRoute.page),
        AutoRoute(
          page: BottomNavigationRoute.page,
          //initial: true,
          path: '/',
          children: [
            AutoRoute(page: GeneralRoute.page),
            AutoRoute(page: AddPhotoRoute.page),
            AutoRoute(page: ProfileRoute.page),
          ],
        ),
      ];
}
