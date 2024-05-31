part of 'home_screen_part.dart';

@RoutePage()
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> with SingleTickerProviderStateMixin {
  late TextEditingController searchController;
  late int index;
  late TabController tabController;

  @override
  void initState() {
    super.initState();
    searchController = TextEditingController();

    tabController = TabController(length: 2, vsync: this);
    tabController.addListener(_handleTabSelection);
  }

  void _handleTabSelection() {
    setState(() {
      searchController.clear();
    }); // обновить состояние для перестроения поиска
  }

  int getTabIndex() {
    if (!tabController.indexIsChanging) {
      return tabController.index;
    }
    return 0;
  }

  @override
  void dispose() {
    searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final InputImagesBloc newBloc = InputImagesBloc(
      injection(),
    )..add(
        const InputImagesEvent.loadNewImages(
          newPhoto: true,
        ),
      );

    final InputImagesBloc popularBloc = InputImagesBloc(
      injection(),
    )..add(
        const InputImagesEvent.loadNewImages(
          popularPhoto: true,
        ),
      );
    return DefaultTabController(
      initialIndex: 0,
      length: 2,
      child: Scaffold(
        appBar: PreferredSize(
          preferredSize: const Size.fromHeight(kToolbarHeight),
          child: Builder(builder: (context) {
            return SearchAppBar(
              searchController: searchController,
              bloc: getTabIndex() == 0 ? newBloc : popularBloc,
            );
          }),
        ),
        body: BaseTabBar(
          tabController: tabController,
          newWidget: InputImagesWidget(
            searchController: searchController,
            bloc: newBloc,
          ),
          popularWidget: InputImagesWidget(
            searchController: searchController,
            bloc: popularBloc,
          ),
        ),
      ),
    );
  }
}
