part of 'output_images_part.dart';

class OutputImagesWidget extends StatefulWidget {
  const OutputImagesWidget({
    super.key,
    required this.bloc,
    required this.searchController,
  });

  final OutputImagesBloc bloc;
  final TextEditingController searchController;

  @override
  State<OutputImagesWidget> createState() => _NewScreenState();
}

class _NewScreenState extends State<OutputImagesWidget> {
  final scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    scrollController.addListener(_onScroll);
    widget.bloc;
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<OutputImagesBloc, OutputImagesState>(
      bloc: widget.bloc,
      builder: (context, state) {
        return RefreshIndicator(
          onRefresh: () async {
            FocusScope.of(context).unfocus();
            widget.searchController.clear();
            widget.bloc.add(
              const OutputImagesEvent.loadNewImages(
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
                if (state.status == OutputImagesStatus.loaded || state.status == OutputImagesStatus.isFetching) ...[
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
                if (state.status == OutputImagesStatus.failure) ...[
                  const FailureWidget(),
                ],
                if (state.status == OutputImagesStatus.loading) ...[
                  Column(
                    children: [
                      const SizedBox(
                        height: 300,
                      ),
                      const Center(
                        child: SizedBox(
                          height: 40,
                          width: 40,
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
        const OutputImagesEvent.loadNewImages(),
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
