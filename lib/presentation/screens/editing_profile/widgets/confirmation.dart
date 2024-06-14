part of '../editing_profile_part.dart';

void _showExitDialog({required BuildContext context, UpdateProfileEvent? event}) {
  showCupertinoDialog(
    context: context,
    builder: (BuildContext context) {
      return BlocProvider(
        create: (_) => UpdateProfileBloc(
          userUseCase: injection(),
          tokenUseCases: injection(),
        ),
        child: BlocBuilder<UpdateProfileBloc, UpdateProfileState>(
          builder: (context, state) {
            return CupertinoAlertDialog(
              title: Text(
                context.localization.confirmation,
              ),
              content: const Column(
                children: [
                  Text('Are you sure you want to exit? '),
                  Text('The entered data will be lost'),
                ],
              ),
              actions: <Widget>[
                TextButton(
                  onPressed: () {
                    context.router.maybePop();
                  },
                  child: Text(context.localization.cancel),
                ),
                TextButton(
                  onPressed: () {
                    if (event != null) {
                      context.read<UpdateProfileBloc>().add(
                            event,
                          );
                      context.router.replaceAll(
                        [
                          const OnBoardingRoute(),
                        ],
                      );
                    } else {
                      context.router.push(
                        const HomeRoute(),
                      );
                    }
                  },
                  child: Text(context.localization.exit),
                ),
              ],
            );
          },
        ),
      );
    },
  );
}
