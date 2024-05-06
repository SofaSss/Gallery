part of 'bottom_navigation_part.dart';

@RoutePage()
class BottomNavigationScreen extends StatefulWidget {
  const BottomNavigationScreen({super.key});

  @override
  State<BottomNavigationScreen> createState() => _BottomNavigationScreenState();
}

class _BottomNavigationScreenState extends State<BottomNavigationScreen> {
  @override
  Widget build(BuildContext context) {
    return AutoTabsRouter(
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
              tabsRouter.setActiveIndex(
                index,
              );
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
