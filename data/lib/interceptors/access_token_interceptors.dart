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
    if (await HasNetworkHelper.hasNetwork()) {
      final accessToken = await tokenUseCase.getAccessToken();
      print(accessToken);
      if (accessToken != null) {
        options.headers['Authorization'] = 'Bearer $accessToken';
      }
      return handler.next(options);
    } else {
      return handler.reject(
        // reject отклоняет запрос с возвращением результата - ошибки
        ConnectionException(
          requestOptions: options,
        ),
      );
    }
  }

  @override
  Future onError(
    DioException err,
    ErrorInterceptorHandler handler,
  ) async {
    if (err.response?.statusCode == 401) {
      final options = RequestOptions();
      try {
        await tokenUseCase.deleteAccessToken();
        final newTokens = await tokenUseCase.refreshTokens();
        options.headers['Authorization'] = 'Bearer ${newTokens!.accessToken}';

        final request = await Dio().fetch(options);

        return handler.resolve(request);
      } catch (e) {
        return handler.reject(
          TokenException(requestOptions: options),
        );
      }
    }

    return handler.next(err);
  }
}
