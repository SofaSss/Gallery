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
    return tokenDto;
  }

  Future<String?> getAccessToken() async {
    return await storage.read(
      key: 'accessToken',
    );
  }

  Future<String?> getRefreshToken() async {
   return await  storage.read(
      key: 'refreshToken',
    );
  }
}
