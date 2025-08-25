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

  Future<void> deleteAccessToken() async {
    return await storage.delete(
      key: 'accessToken',
    );
  }

  Future<void> deleteRefreshToken() async{
    return await  storage.delete(
      key: 'refreshToken',
    );
  }

  Future<String?> getRefreshToken() async {
    return await storage.read(
      key: 'refreshToken',
    );
  }

  Future<bool> isFirstRun() async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    return prefs.getBool('isFirstRun') ?? true;
  }

  Future<void> setIsFirstRun({
    required bool isFirstRun,
  }) async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();

    await prefs.setBool('isFirstRun', isFirstRun);
  }
}
