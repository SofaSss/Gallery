part of 'base_widgets_part.dart';

class SearchAppBar extends StatefulWidget implements PreferredSizeWidget {
  const SearchAppBar({
    super.key,
    this.isFocused = false,
    required this.searchController,
    required this.bloc,
  });

  final TextEditingController searchController;
  final bool isFocused;
  final InputImagesBloc bloc;


  @override
  State<SearchAppBar> createState() => _SearchAppBarState();

  @override
  Size get preferredSize => const Size.fromHeight(94); //для размера плэйсхолдера kToolbarHeight
}

class _SearchAppBarState extends State<SearchAppBar> {
  late FocusNode focusNode;
  final _debouncer = Debouncer(milliseconds: 500);
  late bool _isFocused = widget.isFocused;

  @override
  void initState() {
    super.initState();
    focusNode = FocusNode()
      ..addListener(
        () {},
      );
  }

  @override
  void dispose() {
    focusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<InputImagesBloc, OutputImagesState>(
      bloc: widget.bloc,
      builder: (context, state) {
        return Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
          child: GestureDetector(
            onTap: (){
              setState(() {
                focusNode.unfocus();
              });
            },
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
                      child: Text(
                        context.localization.cancel,
                        style: const TextStyle(
                          color: AppColors.blue,
                          fontWeight: FontWeight.w400,
                          fontSize: 17,
                        ),
                      ),
                      onPressed: () {
                        setState(() {
                          _isFocused = false;
                          widget.searchController.clear();
                        });
                        focusNode.unfocus();
                      },
                    )
                  : null,
              middle: CupertinoSearchTextField(
                controller: widget.searchController,
                focusNode: focusNode,
                prefixIcon: SvgPicture.asset(AppIcons.search),
                prefixInsets: const EdgeInsets.only(top: 10, bottom: 10, left: 10),
                placeholder: context.localization.search,
                placeholderStyle: const TextStyle(
                  color: AppColors.gray,
                  fontWeight: FontWeight.w400,
                  fontSize: 17,
                ),
                onChanged: (String value) async {
                  await Future.delayed(
                    const Duration(microseconds: 500),
                  );
                  _debouncer.run(() => widget.bloc.add(
                        OutputImagesEvent.loadNewImages(
                          search: value,
                          refresh: true,
                        ),
                      ));
                },
                onSubmitted: (String value) async {
                  await Future.delayed(
                    const Duration(microseconds: 500),
                  );
                  widget.bloc.add(
                    OutputImagesEvent.loadNewImages(
                      search: value,
                      refresh: true,
                    ),
                  );
                   // widget.searchController.clear();
                },

              ),
            ),
          ),
        );
      },
    );
  }
}
