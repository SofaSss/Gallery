part of '../domain.dart';

abstract class TokenRepository {
  Future<TokenModel> saveTokens({
    required String accessToken,
    required String refreshToken,
  });

  Future<String?> getAccessToken();

  Future<String?> getRefreshToken();

  Future<TokenModel?> refreshToken({
    required String refreshToken,
});
}
