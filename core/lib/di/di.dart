part of 'di_part.dart';

final injection = GetIt.instance;
final dio = Dio(
  BaseOptions(baseUrl: 'https://gallery.prod1.webant.ru/api'),
);

final repository = UserSignUpImpl(signInService: UserSignInApi(dio) ,service: UserSignUpApi(dio),);

Future<void> setupDependencies() async {
  injection.registerLazySingleton<UserSignUpApi>(
    () => UserSignUpApi(
      dio,
    ),
  );
  injection.registerLazySingleton<UserUseCase>(
    () => UserUseCase(
      repository: repository,
    ),
  );
}
