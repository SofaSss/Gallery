import 'package:flutter/material.dart';
import 'package:gallery/presentation/resources/themes/themes_part.dart';
import 'package:gallery/presentation/routing/app_routing.dart';

void main() {
  runApp(Gallery());
}

class Gallery extends StatelessWidget {
  Gallery({super.key});

  final _appRouter = AppRouting();

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'Flutter Demo',
      theme: AppThemes.lightTheme,
      routerConfig: _appRouter.config(),
    );
  }
}

