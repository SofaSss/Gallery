part of 'widgets_part.dart';

class TabBarWidget extends StatefulWidget implements PreferredSizeWidget {
  const TabBarWidget({super.key, required this.newWidget, required this.popularWidget});

  final Widget newWidget;
  final Widget popularWidget;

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
                child: Text(
                  S.of(context).new_,
                  style: Theme.of(context).textTheme.titleSmall,
                ),
              ),
              Tab(
                child: Text(
                  S.of(context).popular,
                  style: Theme.of(context).textTheme.titleSmall,
                ),
              ),
            ],
          ),
        ),
        body: TabBarView(
          children: [
            widget.newWidget,
            widget.popularWidget,
          ],
        ),
      ),
    );
  }
}
