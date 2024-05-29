part of 'input_images_part.dart';

class InputImagesWidget extends StatefulWidget {
  const InputImagesWidget({
    super.key,
    required this.newPhoto_,
    required this.popularPhoto,
  });

  final bool newPhoto_;
  final bool popularPhoto;

  @override
  State<InputImagesWidget> createState() => _NewScreenState();
}

class _NewScreenState extends State<InputImagesWidget> {
  final scrollController = ScrollController();

  NewScreenBloc getBloc() {
    return BlocProvider.of<NewScreenBloc>(context);
  }

  @override
  void initState() {
    super.initState();
    scrollController.addListener(_onScroll);
    getBloc().add(
      NewScreenEvent.loadNewImages(
        newPhoto: widget.newPhoto_,
        popularPhoto: widget.popularPhoto,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return RefreshIndicator(
      onRefresh: () async {
        context.read<NewScreenBloc>().add(
              const NewScreenEvent.loadNewImages(
                refresh: true,
              ),
            );
      },
      color: AppColors.gray,
      strokeWidth: 1.5,
      child: SingleChildScrollView(
        controller: scrollController,
        child: BlocBuilder<NewScreenBloc, InputImagesWidgetState>(builder: (context, state) {
          return Column(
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
          );
        }),
      ),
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
      getBloc().add(
        NewScreenEvent.loadNewImages(
          newPhoto: widget.newPhoto_,
          popularPhoto: widget.popularPhoto,
        ),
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
