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

final storage = FlutterSecureStorage();
final userUseCase = UserUseCase(authRepository: authRepository, tokenRepository: tokenRepository);

final authRepository = UserSignUpImpl(
  signInService: UserSignInApi(
    signInDio,
  ),
  signUpService: UserSignUpApi(
    dio,
  ),
);

final tokenRepository = TokenRepositoryImpl(
  TokenService(
    storage: storage,
  ),
);

Future<void> setupDependencies() async {
  injection.registerLazySingleton<SignInBloc>(
    () => SignInBloc(
      userUseCase,
      storage,
    ),
  );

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
      authRepository: authRepository,
      tokenRepository: tokenRepository,
    ),
  );

  injection.registerLazySingleton<FlutterSecureStorage>(
    () => FlutterSecureStorage(),
  );
}
