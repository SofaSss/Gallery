part of 'add_photo_part.dart';

@RoutePage()
class AddPhotoScreen extends StatefulWidget {
  const AddPhotoScreen({super.key});

  @override
  State<AddPhotoScreen> createState() => _AddPhotoScreenState();
}

@override
Size get preferredSize => const Size.fromHeight(kToolbarHeight + 10);

class _AddPhotoScreenState extends State<AddPhotoScreen> {
  final nameController = TextEditingController();
  final descriptionController = TextEditingController();
  final hashTagsController = TextEditingController();
  List<String> hashTags = [];

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => AddPhotoBloc(
        photoUseCase: injection(),
      ),
      child: BlocListener<AddPhotoBloc, AddPhotoState>(
        listener: (context, state) {
          if (state.status == Status.success && state.image == null) {
            nameController.clear();
            descriptionController.clear();
            hashTags = [];
            ScaffoldMessenger.of(context).showSnackBar(
              baseSnackBar(
                context,
                context.localization.photoUploadedSuccessfully,
              ),
            );
            context.router.replaceAll(
              [
                const HomeRoute(),
              ],
            );
          }
        },
        child: BlocBuilder<AddPhotoBloc, AddPhotoState>(
          builder: (context, state) {
            if (state.status == Status.loading) {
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
                      _showExitDialog(context);
                    },
                  ),
                  actions: [
                    TextButton(
                      onPressed: () {},
                      child: Text(
                        context.localization.add,
                        style: const TextStyle(
                          color: AppColors.main,
                        ),
                      ),
                    ),
                  ],
                ),
                body: const Center(
                  child: BaseCircularProgressIndicator(),
                ),
              );
            }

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
                      _showExitDialog(context);
                    }),
                actions: [
                  TextButton(
                    onPressed: () {
                      context.read<AddPhotoBloc>().add(
                            AddPhotoEvent.postPhoto(
                              file: state.image!,
                              name: nameController.text,
                              dateTime: DateTime.now(),
                              description: descriptionController.text,
                              hashtags: state.hashtags,
                            ),
                          );
                    },
                    child: Text(
                      context.localization.add,
                      style: const TextStyle(
                        color: AppColors.main,
                      ),
                    ),
                  ),
                ],
              ),
              body: SingleChildScrollView(
                child: Column(
                  children: [
                    GestureDetector(
                      onTap: () {
                        context.read<AddPhotoBloc>().add(
                              const AddPhotoEvent.pickImage(),
                            );
                      },
                      child: Container(
                        height: context.screenSize.height / 2 - 70,
                        width: context.screenSize.width,
                        color: AppColors.grayLight,
                        child: state.image == null ? const ChooseImageWidget() : Image.file(state.image!),
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.only(
                        right: 10,
                        left: 10,
                        bottom: 3,
                        top: 18,
                      ),
                      child: BaseTextField(
                        tint: context.localization.name,
                        setIcon: false,
                        controller: nameController,
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.only(
                        right: 10,
                        left: 10,
                      ),
                      child: BaseTextField(
                        tint: context.localization.inputHashtag,
                        setIcon: false,
                        controller: hashTagsController,
                        onSubmitted: (_) {
                          context.read<AddPhotoBloc>().add(
                                AddPhotoEvent.addHashTag(
                                  hashTags: hashTags,
                                  tag: hashTagsController.text,
                                ),
                              );
                          hashTagsController.clear();
                        },
                      ),
                    ),
                    Wrap(
                      spacing: 8.0,
                      children: state.hashtags
                          .map(
                            (tag) => hashTagChip(
                              tag: tag,
                              hashTags: state.hashtags,
                              context: context,
                            ),
                          )
                          .toList(),
                    ),
                    Padding(
                      padding: const EdgeInsets.only(
                        left: 10,
                        right: 10,
                      ),
                      child: BaseTextField(
                        controller: descriptionController,
                        tint: context.localization.description,
                        setIcon: false,
                        isBigText: true,
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
