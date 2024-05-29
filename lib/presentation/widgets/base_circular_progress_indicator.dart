part of 'base_widgets_part.dart';

class BaseCircularProgressIndicator extends StatelessWidget {
  const BaseCircularProgressIndicator({super.key});

  @override
  Widget build(BuildContext context) {
    return const CircularProgressIndicator(
      strokeWidth: 1.5,
      color: AppColors.gray,
    );
  }
}
