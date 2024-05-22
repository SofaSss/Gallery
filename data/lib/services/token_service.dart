part of '../data.dart';

class TokenService {
  final fvs.FlutterSecureStorage storage;

  TokenService({
    required this.storage,
  });

  Future<TokenDto?> saveTokens(
    TokenDto tokenDto,
  ) async {
    await storage.write(
      key: 'accessToken',
      value: tokenDto.accessToken,
    );
    await storage.write(
      key: 'refreshToken',
      value: tokenDto.refreshToken,
    );
  }

  Future<String?> getAccessToken() async {
    await storage.read(
      key: 'accessToken',
    );
  }

  Future<String?> getRefreshToken() async {
    await storage.read(
      key: 'refreshToken',
    );
  }
}
