import 'package:flutter/material.dart';
import 'package:gallery/presentation/resources/themes/themes_part.dart';
import 'package:gallery/presentation/routing/app_routing.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'generated/l10n.dart';
import 'package:core/di/di_part.dart';

void main() async{
  await setupDependencies();
  runApp(Gallery());
}

class Gallery extends StatelessWidget {
  Gallery({super.key});

  final _appRouter = AppRouting();

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      localizationsDelegates: const [
        S.delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      supportedLocales: S.delegate.supportedLocales,
      title: 'Flutter Demo',

      theme: AppThemes.lightTheme,
      routerConfig: _appRouter.config(),
    );

  }
}
