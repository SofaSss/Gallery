import 'package:data/data.dart';
import 'package:flutter/material.dart';
import 'package:gallery/presentation/resources/themes/themes_part.dart';
import 'package:gallery/presentation/routing/app_routing.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'generated/l10n.dart';
import 'package:core/di/di_part.dart';

void main() async {
  await setupDependencies();
  WidgetsFlutterBinding.ensureInitialized();

  final token = await TokenHelper.getToken();

  runApp(Gallery(isLoggedIn: token != null));
}

class Gallery extends StatefulWidget {
  final bool? isLoggedIn;
  const Gallery({
    super.key,
    this.isLoggedIn ,
  });

  @override
  State<Gallery> createState() => _GalleryState();
}

class _GalleryState extends State<Gallery> {
  late final AppRouting _appRouter;

  @override
  void initState() {
    super.initState();
    _appRouter = AppRouting(isLoggedIn: widget.isLoggedIn!);
  }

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


