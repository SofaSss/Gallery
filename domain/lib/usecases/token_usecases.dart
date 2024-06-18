part of 'usecases_part.dart';

class TokenUseCases {
  final TokenRepository tokenRepository;

  TokenUseCases({
    required this.tokenRepository,
  });

  Future<TokenDto?> refreshAccessToken({
    required String refreshToken,
  }) async {
    final request = await tokenRepository.refreshTokens(
      refreshToken: refreshToken,
    );
    return TokenDto(
      refreshToken: request!.refreshToken,
      accessToken: request.accessToken,
    );
  }

  Future<String?> getAccessToken() async {
    return await tokenRepository.getAccessToken();
  }

  Future<String?> getRefreshToken() async {
    return await tokenRepository.getRefreshToken();
  }

  Future<void> deleteAccessToken() async {
    await tokenRepository.deleteAccessToken();
  }

  Future<void> deleteRefreshToken() async {
    await tokenRepository.deleteRefreshToken();
  }

  Future<void> saveTokens(
    String accessToken,
    String refreshToken,
  ) async {
    await tokenRepository.saveTokens(
      accessToken: accessToken,
      refreshToken: refreshToken,
    );
  }

  Future<TokenDto?> refreshTokens() async {
    //проверить есть ли рефреш токен если да то отправить запрос на получение токенов
    //проверить пришел ли ответ из запроса, если да то достать оттуда аксес токен и закинуть сюда options.headers['Authorization'] = 'Bear ${userUseCase.getAccessToken()}';
    final String? refreshToken = await getRefreshToken();
    if (refreshToken != null) {
      final response = await refreshAccessToken(
        refreshToken: refreshToken,
      );
      if (response != null) {
        await saveTokens(response.accessToken, response.refreshToken);
        final String? refreshToken = await getRefreshToken();
        final String? accessToken = await getAccessToken();
        return TokenDto(
          refreshToken: refreshToken!,
          accessToken: accessToken!,
        );
      }
    }
    return null;
  }

  Future<bool> isFirstRun() async {
    return await tokenRepository.isFirstRun();
  }

  Future<void> setIsFirstRun({required bool isFirstRun}) async {
    if (isFirstRun) {
      await tokenRepository.deleteAccessToken();
      await tokenRepository.deleteRefreshToken();
      await tokenRepository.setIsFirstRun(
        isFirstRun: false,
      );
    }
  }
}
