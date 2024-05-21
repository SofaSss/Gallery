part of '../data.dart';

class AccessTokenInterceptors extends Interceptor {
  final UserUseCase userUseCase;

  AccessTokenInterceptors(this.userUseCase);
  @override
  Future<void> onRequest(RequestOptions options, RequestInterceptorHandler handler) async {
    options.headers['Authorization'] = 'Bear ${userUseCase.getAccessToken()}';

    // if (await hasNetwork()) {
    //   super.onRequest(options, handler);
    // } else {
    //   handler.reject( // reject отклоняет запрос с возвращением результата - ошибки
    //     ConnectionException(
    //       requestOptions: options,
    //     ),
    //   );
    // }

  super.onRequest(options, handler);

  }

  @override
  void onResponse(Response response, ResponseInterceptorHandler handler) {
    print('RESPONSE[${response.statusCode}] => PATH: ${response.requestOptions.path}');
    switch (response.statusCode) {
      case 200:
        'авторизация прошла успешно';
      case 201:
        'авторизация с ответом';
    }
    super.onResponse(response, handler);
  }

  @override
  Future onError(DioException err, ErrorInterceptorHandler handler) async {
    print('ERROR[${err.response?.statusCode}] => PATH: ${err.requestOptions.path}');
    switch (err.response?.statusCode) {
      case 404:
        'страница не найдена';
      case 401:
        'пользователь уже зарегестрирован';
        super.onError(err, handler);
    }
  }

  Future<bool> hasNetwork() async {
    try {
      final result = await InternetAddress.lookup(ApiConstants.signInBaseUrl);
      return result.isNotEmpty && result[0].rawAddress.isNotEmpty;
    } on SocketException catch (_) {
      return false;
    }
  }
}
