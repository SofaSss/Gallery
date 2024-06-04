import 'package:auto_route/auto_route.dart';
import 'package:core/di/di_part.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gallery/presentation/resources/theme_resources/theme_resources_part.dart';
import 'package:gallery/presentation/routing/app_routing.dart';
import 'package:gallery/presentation/screens/initial/bloc/initial_bloc.dart';

@RoutePage()
class InitialScreen extends StatelessWidget implements AutoRouteWrapper {
  const InitialScreen({super.key});

  @override
  Widget wrappedRoute(BuildContext context) {
    return BlocProvider(
      create: (_) => InitialBloc(
        injection(),
      )..add(
          const InitialEvent.checkToken(),
        ),
      child: this,
    );
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<InitialBloc, InitialState>(
      listener: (context, state) {
        if (state.status == InitialStateStatus.toMainScreen) {
          context.router.replaceAll(
            [
              const MainRoute(),
            ],
          );
        } else if (state.status == InitialStateStatus.toAuthorizationScreen) {
          context.router.replaceAll(
            [
              const OnBoardingRoute(),
            ],
          );
        }
      },
      child: Scaffold(
        body: Center(
          child: SvgPicture.asset(
            AppIcons.logo,
          ),
        ),
      ),
    );
  }
}
