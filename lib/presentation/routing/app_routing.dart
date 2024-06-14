import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:gallery/presentation/screens/detailed_image/detailed_image_part.dart';
import 'package:gallery/presentation/screens/editing_profile/editing_profile_part.dart';
import 'package:gallery/presentation/screens/main_screen/main_screen.dart';
import '../screens/add_photo/add_photo_part.dart';
import '../screens/auth/on_boarding/on_boarding_part.dart';
import '../screens/auth/sign_in/signin_part.dart';
import '../screens/auth/sign_up/signup_part.dart';
import '../screens/home_screen/home_screen_part.dart';
import '../screens/initial/initial_screen.dart';
import '../screens/profile/profile_part.dart';

part 'app_routing.gr.dart';

@AutoRouterConfig()
class AppRouting extends _$AppRouting {
  @override
  List<AutoRoute> get routes => [
        AutoRoute(
          page: InitialRoute.page,
          initial: true,
          path: '/',
        ),
        AutoRoute(
          page: OnBoardingRoute.page,
          path: '/',
        ),
        AutoRoute(page: SignInRoute.page),
        AutoRoute(page: SignUpRoute.page),
        AutoRoute(
          page: MainRoute.page,
          path: '/',
          children: [
            AutoRoute(page: HomeRoute.page),
            AutoRoute(page: AddPhotoRoute.page),
            AutoRoute(page: ProfileRoute.page),
          ],
        ),
        AutoRoute(
          page: DetailedImageRoute.page,
        ),
        AutoRoute(
          page: EditingProfileRoute.page,
        ),
      ];
}
