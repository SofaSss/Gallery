import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gallery/presentation/resources/theme_resources/app_constants.dart';
import 'package:gallery/presentation/resources/theme_resources/theme_resources_part.dart';
import 'package:gallery/presentation/routing/app_routing.dart';

@RoutePage()
class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadNavigation();
  }

  Future<void> _loadNavigation() async {
    await Future.delayed(const Duration(seconds: 2));
    setState(() {
      _isLoading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return
      // _isLoading
      //   ? Container(
      //       color: AppColors.white,
      //       child: const Center(
      //         child: CircularProgressIndicator(),
      //       ),
      //     )
      //   :
    AutoTabsRouter(
            routes: const [
              GeneralRoute(),
              AddPhotoRoute(),
              ProfileRoute(),
            ],
            transitionBuilder: (context, child, animation) => FadeTransition(
              opacity: animation,
              child: child,
            ),
            builder: (context, child) {
              final tabsRouter = AutoTabsRouter.of(context);
              return Scaffold(
                body: child,
                bottomNavigationBar: BottomNavigationBar(
                  selectedIconTheme: const IconThemeData(
                    color: AppColors.main,
                  ),
                  unselectedIconTheme: const IconThemeData(
                    color: AppColors.blue,
                  ),
                  currentIndex: tabsRouter.activeIndex,
                  onTap: (index) {
                    tabsRouter.setActiveIndex(index);
                  },
                  items: [
                    BottomNavigationBarItem(
                      icon: SvgPicture.asset(AppIcons.home),
                      label: AppConstants.empty,
                    ),
                    BottomNavigationBarItem(
                      icon: SvgPicture.asset(AppIcons.camera),
                      label: AppConstants.empty,
                    ),
                    BottomNavigationBarItem(
                      icon: SvgPicture.asset(AppIcons.profile),
                      label: AppConstants.empty,
                    ),
                  ],
                ),
              );
            },
          );
  }
}
