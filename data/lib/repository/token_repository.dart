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
  return  await service.getRefreshToken();
  }

  @override
  Future<TokenModel?> refreshToken({required String refreshToken}) async {
    await signInService.refresh(
      refreshToken: refreshToken,
    );
  }
}
