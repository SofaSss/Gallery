part of '../data.dart';

class AccessTokenInterceptors extends Interceptor {
  final TokenUseCases tokenUseCase;

  AccessTokenInterceptors(
    this.tokenUseCase,
  );

  @override
  Future<void> onRequest(
    RequestOptions options,
    RequestInterceptorHandler handler,
  ) async {
    if (await hasNetwork()) {
      final accessToken = await tokenUseCase.getAccessToken();
      if (accessToken != null) {
        options.headers['Authorization'] = 'Bearer $accessToken';
      }
      return super.onRequest(
        options,
        handler,
      );
    } else {
      handler.reject(
        // reject отклоняет запрос с возвращением результата - ошибки
        ConnectionException(
          requestOptions: options,
        ),
      );
    }
    super.onRequest(
      options,
      handler,
    );
  }

  @override
  Future onError(
    DioException err,
    ErrorInterceptorHandler handler,
  ) async {
    print('ERROR[${err.response?.statusCode}] => PATH: ${err.requestOptions.path}');

    if (err.response?.statusCode == 401) {
      final options = RequestOptions();
      try {
        final TokenDto? newTokens = await tokenUseCase.refreshToken();
        options.headers['Authorization'] = 'Bearer ${newTokens!.accessToken}';
      } catch (e) {
        print(e);
      }
    }
  }
}
