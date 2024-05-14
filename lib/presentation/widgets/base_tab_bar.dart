part of 'base_widgets_part.dart';

class BaseTabBar extends StatefulWidget implements PreferredSizeWidget {
  const BaseTabBar(
      {super.key, required this.newWidget, required this.popularWidget});

  final Widget newWidget;
  final Widget popularWidget;

  @override
  State<BaseTabBar> createState() => _BaseTabBarState();

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}

class _BaseTabBarState extends State<BaseTabBar> {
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
                  context.localization.new_,
                  style: Theme.of(context).textTheme.titleSmall,
                ),
              ),
              Tab(
                child: Text(
                  context.localization.popular,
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
