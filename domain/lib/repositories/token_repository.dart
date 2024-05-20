part of '../domain.dart';

abstract class TokenRepository {
  Future<TokenModel> saveTokens({
    required String accessToken,
    required String refreshToken,
  });
}
