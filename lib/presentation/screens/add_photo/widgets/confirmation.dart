part of '../add_photo_part.dart';

void _showExitDialog(BuildContext context) {
  showCupertinoDialog(
    context: context,
    builder: (BuildContext context) {
      return CupertinoAlertDialog(
        title: Text(
          context.localization.confirmation,
        ),
        content: Text(
          context.localization.toExit,
        ),
        actions: <Widget>[
          CupertinoDialogAction(
            isDestructiveAction: true,
            onPressed: () {
              Navigator.pop(context); // Закрыть диалоговое окно
              context.router.replaceAll(
                [
                  const HomeRoute(),
                ],
              );
            },
            child: Text(
              context.localization.exit,
              style: Theme.of(context).textTheme.labelMedium,
            ),
          ),
          CupertinoDialogAction(
            child: Text(
              context.localization.cancel,
              style: Theme.of(context).textTheme.labelLarge,
            ),
            onPressed: () {
              context.router.maybePop();
            },
          ),
        ],
      );
    },
  );
}
