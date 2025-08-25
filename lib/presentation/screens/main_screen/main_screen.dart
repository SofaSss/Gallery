import 'package:auto_route/auto_route.dart';
import 'package:core/di/di_part.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gallery/presentation/resources/theme_resources/app_constants.dart';
import 'package:gallery/presentation/resources/theme_resources/theme_resources_part.dart';
import 'package:gallery/presentation/routing/app_routing.dart';
import 'package:gallery/presentation/screens/detailed_image/detailed_image_part.dart';
import 'package:gallery/presentation/screens/output_images_widget/output_images_part.dart';

@RoutePage()
class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  @override
  Widget build(BuildContext context) {
    return AutoTabsRouter(
      routes: const [
        HomeRoute(),
        AddPhotoRoute(),
        ProfileRoute(),
      ],
      transitionBuilder: (context, child, animation) => FadeTransition(
        opacity: animation,
        child: child,
      ),
      builder: (context, child) {
        final tabsRouter = AutoTabsRouter.of(context);

        return MultiBlocProvider(
          providers: [
            BlocProvider<OutputImagesBloc>(
                create: (_) => OutputImagesBloc(
                      injection(),
                    )),
            BlocProvider<DetailedImageBloc>(
              create: (_) => DetailedImageBloc(
                photoUseCase: injection(),
                userUseCase: injection(),
              ),
            ),
          ],
          child: Scaffold(
            body: child,
            bottomNavigationBar: BottomNavigationBar(
              currentIndex: tabsRouter.activeIndex,
              onTap: (index) {
                tabsRouter.setActiveIndex(index);
              },
              items: [
                BottomNavigationBarItem(
                  icon: SvgPicture.asset(
                    AppIcons.home,
                    colorFilter: ColorFilter.mode(
                      tabsRouter.activeIndex == 0 ? AppColors.main : AppColors.gray,
                      BlendMode.srcATop,
                    ),
                  ),
                  label: AppConstants.empty,
                ),
                BottomNavigationBarItem(
                  icon: SvgPicture.asset(
                    AppIcons.camera,
                    colorFilter: ColorFilter.mode(
                      tabsRouter.activeIndex == 1 ? AppColors.main : AppColors.gray,
                      BlendMode.srcATop,
                    ),
                  ),
                  label: AppConstants.empty,
                ),
                BottomNavigationBarItem(
                  icon: SvgPicture.asset(
                    AppIcons.profile,
                    colorFilter: ColorFilter.mode(
                      tabsRouter.activeIndex == 2 ? AppColors.main : AppColors.gray,
                      BlendMode.srcATop,
                    ),
                  ),
                  label: AppConstants.empty,
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
