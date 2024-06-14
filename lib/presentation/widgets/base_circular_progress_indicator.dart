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
        Center(
          child: SizedBox(
            height: 40,
            width: 40,
            child: CustomCircularProgressIndicator.custom(),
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
