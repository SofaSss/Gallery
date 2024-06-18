part of 'profile_part.dart';

@RoutePage()
class ProfileScreen extends StatefulWidget implements AutoRouteWrapper {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();

  @override
  Widget wrappedRoute(BuildContext context) {
    return BlocProvider(
      create: (_) => ProfileBloc(
        userUseCase: injection(),
        photoUseCase: injection(),
      )..add(const ProfileEvent.getCurrentUser()),
      child: this,
    );
  }
}

class _ProfileScreenState extends State<ProfileScreen> {
  final scrollController = ScrollController();

  void _onScroll() {
    if (_isBottom) {
      context.read<ProfileBloc>().add(
            const ProfileEvent.getCurrentUser(),
          );
    }
  }

  @override
  void initState() {
    super.initState();
    scrollController.addListener(_onScroll);
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ProfileBloc, ProfileState>(
      builder: (context, state) {
        return Scaffold(
          appBar: AppBar(
            actions: [
              IconButton(
                onPressed: () {
                  context.router.push(
                    const UpdateProfileRoute(),
                  );
                },
                icon: SvgPicture.asset(
                  AppIcons.settings,
                  colorFilter: const ColorFilter.mode(
                    AppColors.gray,
                    BlendMode.srcIn,
                  ),
                ),
              ),
            ],
            bottom: PreferredSize(
              preferredSize: const Size.fromHeight(1.0),
              child: Container(
                color: AppColors.grayLight,
                height: 1.0,
              ),
            ),
          ),
          body: state.status.isLoading
              ? const BaseCircularProgressIndicator()
              : state.status.isFailure
                  ? const NoPicturesFailureWidget()
                  : RefreshIndicator(
                      onRefresh: () async {
                        context.read<ProfileBloc>().add(
                              const ProfileEvent.getCurrentUser(
                                refresh: true,
                              ),
                            );
                      },
                      child: SingleChildScrollView(
                        controller: scrollController,
                        physics: const AlwaysScrollableScrollPhysics(),
                        child: Column(
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                const SizedBox(height: 150),
                                Padding(
                                  padding: const EdgeInsets.only(right: 20.0),
                                  child: Container(
                                    width: 80,
                                    height: 80,
                                    decoration: BoxDecoration(
                                      shape: BoxShape.circle,
                                      border: Border.all(
                                        color: AppColors.grayLight,
                                        width: 0.8,
                                      ),
                                    ),
                                    child: ClipOval(
                                      child: Padding(
                                        padding: const EdgeInsets.all(8.0),
                                        child: SvgPicture.asset(AppIcons.logo),
                                      ),
                                    ),
                                  ),
                                ),
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      state.userName ?? AppConstants.empty,
                                      style: Theme.of(context).textTheme.titleSmall,
                                    ),
                                    Text(
                                      state.birthday ?? AppConstants.empty,
                                      style: Theme.of(context).textTheme.bodyMedium,
                                    ),
                                  ],
                                ),
                              ],
                            ),
                            const Padding(
                              padding: EdgeInsets.only(
                                top: 4,
                                left: 16,
                                right: 16,
                                bottom: 16,
                              ),
                              child: Divider(
                                color: AppColors.main,
                                height: 10,
                              ),
                            ),
                            if (state.status.isLoaded || state.status.isFetching) ...[
                              GridView.builder(
                                shrinkWrap: true,
                                physics: const NeverScrollableScrollPhysics(),
                                itemCount: state.images.whereImageNotNull().length,
                                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                                  crossAxisCount: 4,
                                ),
                                itemBuilder: (context, index) {
                                  final filteredImages = state.images.whereImageNotNull().toList();
                                  return Padding(
                                    padding: const EdgeInsets.all(4.0),
                                    child: GestureDetector(
                                      onTap: () {
                                        context.router.push(
                                          DetailedImageRoute(
                                            id: state.images[index].id!,
                                          ),
                                        );
                                      },
                                      child: ImageWidget(
                                        photoModel: filteredImages[index],
                                        width: 95,
                                        height: 95,
                                      ),
                                    ),
                                  );
                                },
                              ),
                              if (!state.hasReachedEnd) ...[
                                const CircularProgressIndicator(
                                  strokeWidth: 1.5,
                                  color: AppColors.gray,
                                ),
                              ],
                            ],
                          ],
                        ),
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

  bool get _isBottom {
    if (!scrollController.hasClients) return false;
    final maxScroll = scrollController.position.maxScrollExtent;
    final currentScroll = scrollController.offset;
    return currentScroll >= maxScroll;
  }
}
