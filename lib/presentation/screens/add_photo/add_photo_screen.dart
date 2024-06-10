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
  File? _image;
  final nameController = TextEditingController();
  final descriptionController = TextEditingController();
  final ImagePicker picker = ImagePicker();

  Future getImage() async {
    final pickedFile = await picker.pickImage(source: ImageSource.gallery);
    setState(
      () {
        if (pickedFile != null) {
          _image = File(pickedFile.path);
        }
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => AddPhotoBloc(
        photoUseCase: injection(),
      ),
      child: BlocListener<AddPhotoBloc, AddPhotoState>(
        listener: (context, state) {
          if (state.status == Status.success) {
            // Clear the fields and image
            nameController.clear();
            descriptionController.clear();
            setState(() {
              _image = null;
            });

            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: SizedBox(
                  width: context.screenSize.width - 20,
                  height: 25,
                  child: Row(
                    children: [
                      const Padding(
                        padding: EdgeInsets.only(right: 8.0),
                        child: Icon(
                          Icons.info,
                          color: AppColors.white,
                        ),
                      ),
                      Text(context.localization.photoUploadedSuccessfully),
                    ],
                  ),
                ),
                duration: const Duration(seconds: 2),
                behavior: SnackBarBehavior.floating,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20.0),
                ),
                backgroundColor: AppColors.gray,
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
                              file: _image!,
                              name: nameController.text,
                              dateTime: DateTime.now(),
                              description: descriptionController.text,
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
                      onTap: getImage,
                      child: Container(
                        height: context.screenSize.height / 2 - 70,
                        width: context.screenSize.width,
                        color: AppColors.grayLight,
                        child: _image == null
                            ? Center(
                                child: Column(
                                  children: [
                                    Padding(
                                      padding: const EdgeInsets.only(
                                        top: 100,
                                        bottom: 10,
                                      ),
                                      child: SvgPicture.asset(
                                        AppIcons.failureLogo,
                                        colorFilter: const ColorFilter.mode(
                                          AppColors.gray,
                                          BlendMode.srcIn,
                                        ),
                                      ),
                                    ),
                                    Text(
                                      context.localization.noImageSelected,
                                    ),
                                    Text(
                                      context.localization.tapToChooseImage,
                                    ),
                                  ],
                                ),
                              )
                            : Image.file(_image!),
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
