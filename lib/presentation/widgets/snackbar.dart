part of 'base_widgets_part.dart';

SnackBar customSnackBar({
  required BuildContext context,
  required String message,
  Color? iconColor,
}) {
  return SnackBar(
    content: SizedBox(
      width: context.screenSize.width - 20,
      height: 45,
      child: Row(
        children: [
          Padding(
            padding: const EdgeInsets.only(right: 3.0),
            child: Icon(
              Icons.info,
              color: iconColor ?? Colors.white,
            ),
          ),
          Flexible(
            child: Text(
              message,
            ),
          ),
        ],
      ),
    ),
    duration: const Duration(seconds: 5),
    behavior: SnackBarBehavior.floating,
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(20.0),
    ),
    backgroundColor: AppColors.gray,
  );
}
