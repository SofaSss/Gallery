part of 'input_images_part.dart';

class InputImagesWidget extends StatefulWidget {
  const InputImagesWidget({
    super.key,
    required this.bloc, required this.searchController,
  });

  final InputImagesBloc bloc;
  final TextEditingController searchController;


  @override
  State<InputImagesWidget> createState() => _NewScreenState();
}

class _NewScreenState extends State<InputImagesWidget> {
  final scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    scrollController.addListener(_onScroll);
    widget.bloc;
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<InputImagesBloc, InputImagesState>(
      bloc: widget.bloc,
      builder: (context, state) {
        return RefreshIndicator(
          onRefresh: () async {
            widget.searchController.clear();
            widget.bloc.add(
              const InputImagesEvent.loadNewImages(
                refresh: true,
                search: null,
              ),
            );
          },
          color: AppColors.gray,
          strokeWidth: 1.5,
          child: SingleChildScrollView(
            controller: scrollController,
            physics: const AlwaysScrollableScrollPhysics(),
            child: Column(
              children: [
                if (state.status == NewScreenStatus.loaded || state.status == NewScreenStatus.isFetching) ...[
                  GridView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: state.images.length,
                    gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      crossAxisSpacing: 10,
                      mainAxisSpacing: 10,
                      childAspectRatio: 1,
                    ),
                    itemBuilder: (context, index) {
                      return Column(
                        children: [
                          Padding(
                            padding: const EdgeInsets.all(3.0),
                            child: Card(
                              photoModel: state.images[index],
                            ),
                          ),
                        ],
                      );
                    },
                  ),
                  if (!state.hasReachedEnd) ...[
                    const BaseCircularProgressIndicator(),
                  ],
                ],
                if (state.status == NewScreenStatus.failure) ...[
                  const FailureWidget(),
                ],
                if (state.status == NewScreenStatus.loading) ...[
                  Column(
                    children: [
                      const Center(
                        child: SizedBox(
                          height: 24,
                          width: 24,
                          child: BaseCircularProgressIndicator(),
                        ),
                      ),
                      Text(
                        context.localization.loading,
                        style: Theme.of(context).textTheme.bodyMedium,
                      )
                    ],
                  ),
                ],
              ],
            ),
          ),
        );
      },
    );
  }

  @override
  void dispose() {
    scrollController
      ..removeListener(_onScroll)
      ..dispose();
    super.dispose();
  }

  void _onScroll() {
    if (_isBottom) {
      widget.bloc.add(
        const InputImagesEvent.loadNewImages(),
      );
    }
  }

  bool get _isBottom {
    if (!scrollController.hasClients) return false;
    final maxScroll = scrollController.position.maxScrollExtent;
    final currentScroll = scrollController.offset;
    return currentScroll >= maxScroll;
  }
}
