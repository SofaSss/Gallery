part of '../data.dart';

 class TokenService {
  final fvs.FlutterSecureStorage storage;

  TokenService({
    required this.storage,
  });

  Future<TokenDto?> saveTokens(
   TokenDto tokenDto,
  ) async {
    await storage.write(key: 'accessToken', value: tokenDto.accessToken);
    await storage.write(key: 'accessToken', value: tokenDto.refreshToken);
  }
}
