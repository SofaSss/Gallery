part of 'base_widgets_part.dart';

class BaseTabBar extends StatefulWidget implements PreferredSizeWidget {
  const BaseTabBar({
    super.key,
    required this.newWidget,
    required this.popularWidget,
    required this.tabController,
  });

  final Widget newWidget;
  final Widget popularWidget;
  final TabController tabController;

  @override
  State<BaseTabBar> createState() => _BaseTabBarState();

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}

class _BaseTabBarState extends State<BaseTabBar> with SingleTickerProviderStateMixin {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        toolbarHeight: 0,
        bottom: TabBar.secondary(
          controller: widget.tabController,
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
        controller: widget.tabController,
        children: [
          widget.newWidget,
          widget.popularWidget,
        ],
      ),
      // ),
    );
  }
}
