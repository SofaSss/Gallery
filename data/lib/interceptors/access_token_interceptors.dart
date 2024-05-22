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
      if (accessToken != null) {
        options.headers['Authorization'] = 'Bearer $accessToken';
      }

      final prefs = await SharedPreferences.getInstance();
      final token = prefs.getString('auth_token');
      if (token != null) {
        options.headers['Authorization'] = 'Bearer $token';
      }
    } else {
     return handler.reject(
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
    if (err.response?.statusCode == 401) {
      final options = RequestOptions();
      try {
        final TokenDto? newTokens = await tokenUseCase.refreshToken();
        options.headers['Authorization'] = 'Bearer ${newTokens!.accessToken}';
      } catch (e) {
        return handler.reject(
          TokenException(requestOptions: options),
        );
      }
    }
  }
}
