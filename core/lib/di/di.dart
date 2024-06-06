part of 'di_part.dart';

final injection = GetIt.instance;

Future<void> setupDependencies() async {
  final dio = Dio(
    BaseOptions(
      baseUrl: ApiConstants.baseUrl,
    ),
  );

  injection
    ..registerLazySingleton<Dio>(
      () => Dio(
        BaseOptions(
          baseUrl: ApiConstants.baseUrl,
        ),
      ),
    )
    ..registerLazySingleton<UserUseCase>(
      () => UserUseCase(
        authRepository: injection(),
        tokenRepository: injection(),
        userRepository: injection(),
      ),
    )
    ..registerLazySingleton<PhotoUseCase>(
      () => PhotoUseCase(
        photoRepository: injection(),
        authRepository: injection(),
        userRepository: injection(),
      ),
    )
    ..registerLazySingleton<PhotoUseCase>(
      () => PhotoUseCase(
        photoRepository: injection(),
      ),
    )
    ..registerLazySingleton<TokenRepository>(
      () => TokenRepositoryImpl(
        TokenService(
          storage: injection(),
        ),
        UserSignInApi(
          dio,
        ),
      ),
    )
    ..registerLazySingleton<AuthRepository>(
      () => UserSignUpImpl(
        signInService: UserSignInApi(
          dio,
        ),
        signUpService: UserSignUpApi(
          dio,
        ),
      ),
    )
    ..registerLazySingleton<PhotoRepository>(
      () => PhotoRepositoryImpl(
        photosApi: injection(),
      ),
    )
    ..registerLazySingleton<UserRepository>(
      () => UserRepositoryImpl(
        userApi: injection(),
      ),
    )
    ..registerLazySingleton<UserSignUpApi>(
      () => UserSignUpApi(
        injection(),
      ),
    )
    ..registerLazySingleton<UserSignInApi>(
      () => UserSignInApi(
        injection(),
      ),
    )
    ..registerLazySingleton<PhotosApi>(
      () => PhotosApi(
        injection(),
      ),
    )
    ..registerLazySingleton<UserApi>(
      () => UserApi(
        injection(),
      ),
    )
    ..registerLazySingleton<TokenUseCases>(
      () => TokenUseCases(
        tokenRepository: injection(),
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
