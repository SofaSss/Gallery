part of 'detailed_image_part.dart';

@RoutePage()
class DetailedImageScreen extends StatefulWidget implements AutoRouteWrapper {
  const DetailedImageScreen({
    super.key,
    required this.id,
  });

  final int id;

  @override
  State<DetailedImageScreen> createState() => _DetailedImageScreenState();

  @override
  Widget wrappedRoute(BuildContext context) {
    return BlocProvider(
      create: (_) => DetailedImageBloc(
        photoUseCase: injection(),
        userUseCase: injection(),
      )..add(
          DetailedImageEvent.loadImageById(
            id: id.toString(),
          ),
        ),
      child: this,
    );
  }
}

class _DetailedImageScreenState extends State<DetailedImageScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leadingWidth: 100,
        toolbarHeight: 44,
        leading: GestureDetector(
          child: Row(
            children: [
              SvgPicture.asset(
                AppIcons.back,
                colorFilter: const ColorFilter.mode(
                  AppColors.blue,
                  BlendMode.srcIn,
                ),
              ),
              Text(
                context.localization.back,
                style: Theme.of(context).textTheme.labelMedium,
              ),
            ],
          ),
          onTap: () {
            context.router.maybePop();
          },
        ),
      ),
      body: BlocBuilder<DetailedImageBloc, DetailedImageState>(
        builder: (context, state) {
          if (state.status.isSuccess) {
            return RefreshIndicator(
              color: AppColors.gray,
              strokeWidth: 1.5,
              onRefresh: () async {
                context.read<DetailedImageBloc>().add(
                      DetailedImageEvent.loadImageById(
                        id: widget.id.toString(),
                      ),
                    );
              },
              child: SingleChildScrollView(
                physics: const AlwaysScrollableScrollPhysics(),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      constraints: BoxConstraints(
                        maxHeight: MediaQuery.of(context).size.height / 3,
                      ),
                      child: InteractiveViewer(
                        child: Align(
                          alignment: Alignment.topCenter,
                          child: PhotoView(
                            imageProvider: NetworkImage(
                              '${ApiConstants.baseUrl}media/${state.imagePath}',
                            ),
                            basePosition: Alignment.center,
                            backgroundDecoration: const BoxDecoration(
                              color: AppColors.white,
                            ),
                          ),
                        ),
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.all(10),
                      child: Column(
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.start,
                            children: [
                              Text(
                                '${state.imageName}',
                                style: Theme.of(context).textTheme.titleMedium,
                              ),
                            ],
                          ),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                '${state.userName}',
                                style: Theme.of(context).textTheme.bodyMedium,
                              ),
                              Text(
                                '${state.date}',
                                style: Theme.of(context).textTheme.bodySmall,
                              )
                            ],
                          ),
                          Padding(
                            padding: const EdgeInsets.only(top: 15),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.start,
                              children: [
                                Expanded(
                                  child: Text(
                                    '${state.description}',
                                    style: Theme.of(context).textTheme.displayMedium,
                                    softWrap: true,
                                  ),
                                ),
                              ],
                            ),
                          )
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            );
          } else if (state.status.isLoading) {
            return const Center(
              child: BaseCircularProgressIndicator(),
            );
          } else if (state.status.isFailure) {
            return const NoPicturesFailureWidget();
          }
          return const NoPicturesFailureWidget();
        },
      ),
    );
  }
}
