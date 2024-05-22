import 'package:auto_route/auto_route.dart';
import 'package:gallery/presentation/screens/main_screen/main_screen.dart';
import '../screens/add_photo/add_photo_part.dart';
import '../screens/auth/on_boarding/on_boarding_part.dart';
import '../screens/auth/sign_in/signin_part.dart';
import '../screens/auth/sign_up/signup_part.dart';
import '../screens/general_page/general_page_part.dart';
import '../screens/profile/profile_part.dart';

part 'app_routing.gr.dart';

@AutoRouterConfig()
class AppRouting extends _$AppRouting {
  final bool isLoggedIn;
  AppRouting({required this.isLoggedIn});
  @override
  List<AutoRoute> get routes => [
        AutoRoute(
          page: OnBoardingRoute.page,
          initial: !isLoggedIn,
          path: '/',
        ),
        AutoRoute(page: SignInRoute.page),
        AutoRoute(page: SignUpRoute.page),
        AutoRoute(
          page: MainRoute.page,
          initial: isLoggedIn,
          path: '/',
          children: [
            AutoRoute(page: GeneralRoute.page),
            AutoRoute(page: AddPhotoRoute.page),
            AutoRoute(page: ProfileRoute.page),
          ],
        ),
      ];
}
