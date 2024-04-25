part of 'widgets_part.dart';

class SearchAppBar extends StatefulWidget implements PreferredSizeWidget {
  SearchAppBar({super.key, this.isFocused = false});

  bool isFocused;

  @override
  State<SearchAppBar> createState() => _SearchAppBarState();

  @override
  Size get preferredSize =>
      const Size.fromHeight(94); //для размера плэйсхолдера kToolbarHeight
}

class _SearchAppBarState extends State<SearchAppBar> {
  late FocusNode myFocusNode;
  late TextEditingController _controller;

  @override
  void initState() {
    super.initState();
    myFocusNode = FocusNode();
    _controller = TextEditingController();
  }

  @override
  void dispose() {
    myFocusNode.dispose();
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      child: CupertinoNavigationBar(
        border: const Border(
          top: BorderSide.none,
          right: BorderSide.none,
          bottom: BorderSide.none,
          left: BorderSide.none,
        ),
        backgroundColor: Colors.transparent,
        trailing: widget.isFocused
            ? TextButton(
                child: const Text(
                    'Cancel',
                  style:  TextStyle(
                    color: AppColors.blue,
                    fontWeight: FontWeight.w400,
                    fontSize: 17,
                    fontFamily: 'Roboto',
                  ),
                ),
                onPressed: () {
                  setState(() {
                    widget.isFocused = false;
                    _controller.clear(); // Очистка текста в поле поиска
                  });
                  myFocusNode.unfocus();
                },
              )
            : null,
        middle: CupertinoSearchTextField(
          controller: _controller,
          focusNode: myFocusNode,
          prefixIcon: AppIcons.search,
          prefixInsets: const EdgeInsets.only(top: 10, bottom: 10, left: 10),
          placeholder: 'Search',
          placeholderStyle: const TextStyle(
            color: AppColors.gray,
            fontWeight: FontWeight.w400,
            fontSize: 17,
            fontFamily: 'Roboto',
          ),
          onChanged: (String value) {
            setState(() {
              widget.isFocused = true;
            });
          },

          onSubmitted: (String value) {
            // Обработка подтверждения поиска
          },
        ),
      ),
    );
  }
}
