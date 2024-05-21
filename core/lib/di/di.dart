part of 'di_part.dart';

final injection = GetIt.instance;

final storage = FlutterSecureStorage();

final userUseCase = UserUseCase(authRepository: authRepository, tokenRepository: tokenRepository);



final dio = Dio(
  BaseOptions(
    baseUrl: ApiConstants.baseUrl,
  ),
);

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
       dio,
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

  injection.registerLazySingleton<AccessTokenInterceptors>(
    () => AccessTokenInterceptors(
      injection<UserUseCase>(),
    ),
  );

  dio.interceptors.add(
    injection<AccessTokenInterceptors>(),
  );
}
