part of 'di_part.dart';

final injection = GetIt.instance;
final dio = Dio(
  BaseOptions(
    baseUrl: ApiConstants.baseUrl,
  ),
);

final signInDio = Dio(
  BaseOptions(
    baseUrl: ApiConstants.signInBaseUrl,
  ),
);

final repository = UserSignUpImpl(
  signInService: UserSignInApi(
    signInDio,
  ),
  service: UserSignUpApi(
    dio,
  ),
);

Future<void> setupDependencies() async {
  injection.registerLazySingleton<UserSignUpApi>(
        () => UserSignUpApi(
      dio,
    ),
  );
  injection.registerLazySingleton<UserSignInApi>(
        () => UserSignInApi(
      signInDio,
    ),
  );
  injection.registerLazySingleton<UserUseCase>(
        () => UserUseCase(
      repository: repository,
    ),
  );
}

