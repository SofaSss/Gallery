part of 'add_photo_part.dart';

@RoutePage()
class AddPhotoScreen extends StatefulWidget {
  const AddPhotoScreen({super.key});

  @override
  State<AddPhotoScreen> createState() => _AddPhotoScreenState();
}

class _AddPhotoScreenState extends State<AddPhotoScreen> {
  @override
  Widget build(BuildContext context) {
    return  Container(
      padding: const EdgeInsets.only(top: 170),
      child: Column(
        children: [
          AppImages.logo,
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Text(
              'Welcome to Gallery',
              style: Theme.of(context).textTheme.titleLarge,
            ),
          ),

        ],
      ),
    );
  }
}
