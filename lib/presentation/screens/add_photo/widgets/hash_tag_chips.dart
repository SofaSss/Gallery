part of '../add_photo_part.dart';

Widget hashTagChip({
  required String tag,
  required List<String> hashTags,
  required BuildContext context,
}) {
  return BlocProvider(
    create: (context) => AddPhotoBloc(
      photoUseCase: injection(),
    ),
    child: ActionChip(
      label: Text('#$tag'),
      labelStyle: context.textTheme.labelMedium,
      avatar: const Icon(Icons.cancel, color: AppColors.gray),
      backgroundColor: AppColors.grayLight,
      onPressed: () => context.read<AddPhotoBloc>().add(
            AddPhotoEvent.removeHashTag(
              tag: tag,
              hashTags: hashTags
                  // .toList(),
            ),
          ),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(30.0),
        side: const BorderSide(
          color: Colors.transparent,
          width: 0,
        ),
      ),
    ),
  );
}
