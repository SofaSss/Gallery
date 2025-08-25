part of '../add_photo_part.dart';

SnackBar baseSnackBar(BuildContext context, String message) {
  return SnackBar(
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
          Text(message),
        ],
      ),
    ),
    duration: const Duration(seconds: 2),
    behavior: SnackBarBehavior.floating,
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(20.0),
    ),
    backgroundColor: AppColors.gray,
  );
}