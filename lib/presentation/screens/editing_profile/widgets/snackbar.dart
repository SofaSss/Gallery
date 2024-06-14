part of '../editing_profile_part.dart';


SnackBar customSnackBar(BuildContext context, String message) {
  return SnackBar(
    content: SizedBox(
      width: MediaQuery.of(context).size.width - 20,
      height: 45,
      child: Row(
        children: [
          const  Padding(
            padding:  EdgeInsets.only(right: 3.0),
            child:  Icon(
              Icons.info,
              color: Colors.white,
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
    duration: const Duration(seconds: 2),
    behavior: SnackBarBehavior.floating,
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(20.0),
    ),
    backgroundColor: AppColors.gray ,
  );
}
