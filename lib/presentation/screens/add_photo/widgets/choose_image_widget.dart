part of '../add_photo_part.dart';

class ChooseImageWidget extends StatelessWidget {
  const ChooseImageWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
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
    );
  }
}
