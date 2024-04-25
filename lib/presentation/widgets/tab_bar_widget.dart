part of 'widgets_part.dart';

class TabBarWidget extends StatefulWidget implements PreferredSizeWidget {
  TabBarWidget({super.key, required this.widget1, required this.widget2});

  Widget widget1;
  Widget widget2;

  @override
  State<TabBarWidget> createState() => _TabBarWidgetState();

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}

class _TabBarWidgetState extends State<TabBarWidget> {
  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      initialIndex: 0,
      length: 2,
      child: Scaffold(
        appBar: AppBar(
          toolbarHeight: 0,
          bottom: TabBar.secondary(
            tabs: [
              Tab(
                // text: 'New',
                child: Text(
                  'New',
                  style: Theme.of(context).textTheme.titleSmall,
                ),
              ),
              Tab(
                child: Text(
                  'Popular',
                  style: Theme.of(context).textTheme.titleSmall,
                ),
              ),
            ],
          ),
        ),
        body: TabBarView(
          children: [
            widget.widget1,
            widget.widget2,
          ],
        ),
      ),
    );
  }

  }
