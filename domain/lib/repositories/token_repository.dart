part of '../domain.dart';

abstract class TokenRepository {
  Future<TokenModel> saveTokens({
    required String accessToken,
    required String refreshToken,
  });

  Future<String?> getAccessToken();

  Future<String?> getRefreshToken();

  Future<void> deleteAccessToken();

  Future<void> deleteRefreshToken();

  Future<TokenModel?> refreshTokens({
    required String refreshToken,
  });

  Future<bool> isFirstRun();

  Future<void> setIsFirstRun({required bool isFirstRun});
}
