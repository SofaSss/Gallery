part of 'home_screen_part.dart';

@RoutePage()
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  late TextEditingController searchController;
  @override
  void initState() {
    super.initState();
    searchController = TextEditingController();
  }
  @override
  void dispose() {
    searchController.dispose();
    super.dispose();
  }
  @override
  Widget build(BuildContext context) {
    return  Scaffold(
      appBar:  PreferredSize(
        preferredSize: const Size.fromHeight(kToolbarHeight),
        child: SearchAppBar(
          searchController: searchController,
        ),
      ),
      body: const BaseTabBar(
        newWidget: InputImagesWidget(
          newPhoto_: true,
          popularPhoto: false,
        ),
        popularWidget: InputImagesWidget(
          newPhoto_: false,
          popularPhoto: true,
        ),
      ),
    );
  }
}
