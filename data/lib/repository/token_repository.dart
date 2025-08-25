part of '../data.dart';

class TokenRepositoryImpl implements TokenRepository {
  final TokenService service;
  final UserSignInApi signInService;

  TokenRepositoryImpl(this.service, this.signInService);

  @override
  Future<TokenModel> saveTokens({
    required String accessToken,
    required String refreshToken,
  }) async {
    final response = TokenDto(
      refreshToken: refreshToken,
      accessToken: accessToken,
    );
    await service.saveTokens(
      response,
    );
    return TokenModel(
      accessToken: response.accessToken,
      refreshToken: response.accessToken,
    );
  }

  @override
  Future<String?> getAccessToken() async {
    return await service.getAccessToken();
  }

  @override
  Future<String?> getRefreshToken() async {
    return await service.getRefreshToken();
  }

  @override
  Future<TokenModel?> refreshTokens({
    required String refreshToken,
  }) async {
    final response = await signInService.refresh(
      refreshToken: refreshToken,
    );
    return TokenModel(
      accessToken: response.accessToken,
      refreshToken: response.refreshToken,
    );
  }

  @override
  Future<void> deleteAccessToken() async {
    await service.deleteAccessToken();
  }

  @override
  Future<bool> isFirstRun() async {
    return await service.isFirstRun();
  }

  @override
  Future<void> setIsFirstRun({
    required bool isFirstRun,
  }) async {
    await service.setIsFirstRun(
      isFirstRun: isFirstRun,
    );
  }

  @override
  Future<void> deleteRefreshToken() async{
  await service.deleteRefreshToken();
  }
}
