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
    return const Placeholder(
      child: ColoredBox(color: AppColors.main),
    );
  }
}
