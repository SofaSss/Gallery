part of '../update_profile_part.dart';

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
              content: Column(
                children: [
                  Text(
                    context.localization.YouSureToExit,
                  ),
                  Text(
                    context.localization.dataWillBeLost,
                  ),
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
                      context.router.replaceAll(
                        [
                          const HomeRoute(),
                        ],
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
