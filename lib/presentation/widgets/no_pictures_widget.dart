part of 'base_widgets_part.dart';

class NoPicturesFailureWidget extends StatelessWidget {
  const NoPicturesFailureWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        children: [
          const SizedBox(
            height: 200,
          ),
          SvgPicture.asset(
            AppIcons.failureLogo,
            width: 74,
            height: 78,
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Text(
              context.localization.sorry,
              style: Theme.of(context).textTheme.bodyMedium,
            ),
          ),
          Text(
            context.localization.thereIsNoPictures,
            style: Theme.of(context).textTheme.bodySmall,
          ),
          Text(
            context.localization.pleaseComeBackLater,
            style: Theme.of(context).textTheme.bodySmall,
          ),
        ],
      ),
    );
  }
}
