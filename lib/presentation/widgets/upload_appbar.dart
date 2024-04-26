 part of 'widgets_part.dart';


//пысы пока этот виджет не нужен, в будущем будем обрабатывать с помощью пакета image_picker
class UploadAppBar extends StatefulWidget implements PreferredSizeWidget {
  const UploadAppBar(
      {super.key,
      required this.title,
      this.leftButtonAction,
      this.rightButtonAction});

  final String title;
  final Function()? leftButtonAction;
  final Function()? rightButtonAction;

  @override
  State<UploadAppBar> createState() => _UploadAppBarState();

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}

class _UploadAppBarState extends State<UploadAppBar> {
  @override
  Widget build(BuildContext context) {
    return AppBar(
      title: Text(
        widget.title,
        style: Theme.of(context).textTheme.headlineMedium,
      ),
      centerTitle: true,
      leading: TextButton(
        child: const Text('Cancel'),
        onPressed: () {},
      ),
      actions: <Widget>[
        Padding(
          padding: const EdgeInsets.only(right: 0),
          child: TextButton(
            child: const Text(
              'Next',
              style: TextStyle(
                color: AppColors.blue,
                fontWeight: FontWeight.w400,
                fontSize: 17,
                fontFamily: 'Roboto',

              ),
            ),
            onPressed: () {},
          ),
        ),
      ],
    );
  }
}
