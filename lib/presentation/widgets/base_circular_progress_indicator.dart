part of 'base_widgets_part.dart';

class BaseCircularProgressIndicator extends StatelessWidget {
  const BaseCircularProgressIndicator({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const SizedBox(
          height: 300,
        ),
        const Center(
          child: SizedBox(
            height: 40,
            width: 40,
            child: CircularProgressIndicator(
              strokeWidth: 1.5,
              color: AppColors.gray,
            ),
          ),
        ),
        Text(
          context.localization.loading,
          style: Theme.of(context).textTheme.bodyMedium,
        )
      ],
    );
  }
}
