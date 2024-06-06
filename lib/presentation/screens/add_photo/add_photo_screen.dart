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

  final ImagePicker picker = ImagePicker();

  Future getImage() async {
    final pickedFile = await picker.pickImage(source: ImageSource.gallery);

    setState(
      () {
        if (pickedFile != null) {
          _image = File(pickedFile.path);
        } else {
          print('No image selected.');
        }
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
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
                                color: AppColors.gray,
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
                    : Image.file(
                        _image!,
                      ),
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
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(
                left: 10,
                right: 10,
              ),
              child: BaseTextField(
                tint: context.localization.description,
                setIcon: false,
                isBigText: true,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
