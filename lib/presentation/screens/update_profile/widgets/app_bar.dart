part of '../update_profile_part.dart';

class CustomAppBar extends StatelessWidget implements PreferredSizeWidget {
  final VoidCallback onCancel;
  final VoidCallback onSave;

  const CustomAppBar({
    super.key,
    required this.onCancel,
    required this.onSave,
  });

  @override
  Widget build(BuildContext context) {
    return AppBar(
      leadingWidth: 100,
      toolbarHeight: 44,
      leading: GestureDetector(
        onTap: onCancel,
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
              context.localization.cancel,
              style: context.textTheme.labelMedium,
            ),
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: onSave,
          child: Padding(
            padding: const EdgeInsets.only(
              right: 5,
            ),
            child: Text(
              context.localization.save,
              style: const TextStyle(
                color: AppColors.main,
              ),
            ),
          ),
        ),
      ],
      bottom: PreferredSize(
        preferredSize: const Size.fromHeight(1.0),
        child: Container(
          color: AppColors.grayLight,
          height: 1.0,
        ),
      ),
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(44.0);
}
