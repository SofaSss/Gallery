part of 'widgets.dart';

class TabBarWidget extends StatelessWidget {
  TabBarWidget({super.key, required this.widget1, required this.widget2});

  Widget widget1;
  Widget widget2;

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      initialIndex: 0,
      length: 2,
      child: Scaffold(
        appBar: AppBar(
          //toolbarHeight: 100,
          bottom: TabBar.secondary(
            tabs: [
              Tab(
                // text: 'New',
                child: Text(
                  'New',
                  style: Theme.of(context).textTheme.titleSmall,

                  //style: Themes.robotoRegular18,
                ),
              ),
              Tab(
                child: Text(
                  'Popular',
                  style: Theme.of(context).textTheme.titleSmall,
                ),

                // text: 'Popular',
              ),
            ],
          ),
        ),
        body: TabBarView(
          children: [
            widget1,
            widget2,
          ],
        ),
      ),
    );
  }
}
