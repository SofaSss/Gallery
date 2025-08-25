part of 'home_screen_part.dart';

@RoutePage()
class HomeScreen extends StatefulWidget {
  const HomeScreen({
    super.key,
  });


  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> with SingleTickerProviderStateMixin {
  final TextEditingController searchController = TextEditingController();
  late int index;
  late TabController tabController;

  final OutputImagesBloc newBloc = OutputImagesBloc(
    injection(),
  )..add(
      const OutputImagesEvent.loadNewImages(
        newPhoto: true,
      ),
    );

  final OutputImagesBloc popularBloc = OutputImagesBloc(
    injection(),
  )..add(
      const OutputImagesEvent.loadNewImages(
        popularPhoto: true,
      ),
    );

  @override
  void initState() {
    super.initState();
    tabController = TabController(length: 2, vsync: this);
    tabController.addListener(_handleTabSelection);
  }

  void _handleTabSelection() {
    setState(
      () {
        searchController.clear();
        FocusScope.of(context).unfocus();
      },
    );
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
    return DefaultTabController(
      initialIndex: 0,
      length: 2,
      child: Builder(
        builder: (context) {
          return GestureDetector(
            onTap: () {
              FocusScope.of(context).unfocus();
            },
            child: Scaffold(
              appBar: PreferredSize(
                preferredSize: const Size.fromHeight(kToolbarHeight),
                child: SearchAppBar(
                  searchController: searchController,
                  bloc: getTabIndex() == 0 ? newBloc : popularBloc,
                ),
              ),
              body: BaseTabBar(
                tabController: tabController,
                newWidget: OutputImagesWidget(
                  searchController: searchController,
                  bloc: newBloc,
                ),
                popularWidget: OutputImagesWidget(
                  searchController: searchController,
                  bloc: popularBloc,
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
