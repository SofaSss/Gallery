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
    return null;
  }

  Future<String?> getAccessToken() async {
    await storage.read(
      key: 'accessToken',
    );
    return null;
  }

  Future<String?> getRefreshToken() async {
    await storage.read(
      key: 'refreshToken',
    );
    return null;
  }
}
