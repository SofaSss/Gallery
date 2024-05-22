part of 'di_part.dart';

final injection = GetIt.instance;

Future<void> setupDependencies() async {
  final dio = Dio(
    BaseOptions(
      baseUrl: ApiConstants.baseUrl,
    ),
  );

  final storage = FlutterSecureStorage();

  final authRepository = UserSignUpImpl(
    signInService: UserSignInApi(
      dio,
    ),
    signUpService: UserSignUpApi(
      dio,
    ),
  );

  final tokenRepository = TokenRepositoryImpl(
    TokenService(
      storage: storage,
    ),
    UserSignInApi(
      dio,
    ),
  );

  final userUseCase = UserUseCase(
    authRepository: authRepository,
    tokenRepository: tokenRepository,
  );

  injection
    ..registerLazySingleton<SignInBloc>(
      () => SignInBloc(
        userUseCase,
        storage,
      ),
    )
    ..registerLazySingleton<UserSignUpApi>(
      () => UserSignUpApi(
        dio,
      ),
    )
    ..registerLazySingleton<UserSignInApi>(
      () => UserSignInApi(
        dio,
      ),
    )
    ..registerLazySingleton<UserUseCase>(
      () => UserUseCase(
        authRepository: authRepository,
        tokenRepository: tokenRepository,
      ),
    )
    ..registerLazySingleton<TokenUseCases>(
      () => TokenUseCases(
        tokenRepository: tokenRepository,
      ),
    )
    ..registerLazySingleton<FlutterSecureStorage>(
      () => FlutterSecureStorage(),
    )
    ..registerLazySingleton<AccessTokenInterceptors>(
      () => AccessTokenInterceptors(
        injection<TokenUseCases>(),
      ),
    );

  dio.interceptors.add(
    injection<AccessTokenInterceptors>(),
  );
}
