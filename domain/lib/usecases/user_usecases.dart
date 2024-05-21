part of 'usecases_part.dart';

class UserUseCase {
  final AuthRepository authRepository;
  final TokenRepository tokenRepository;

  UserUseCase({required this.authRepository, required this.tokenRepository});

  Future<void> signUp({
    required String userName,
    required DateTime birthday,
    required String phone,
    required String email,
    required String password,
  }) async {
    await authRepository.signUp(
      userName,
      birthday,
      phone,
      email,
      password,
    );
  }

  Future<void> signIn({
    required String email,
    required String password,
  }) async {
    final tokens = await authRepository.signIn(email, password);
    await tokenRepository.saveTokens(
      accessToken: tokens.accessToken,
      refreshToken: tokens.refreshToken,
    );
  }

  Future<void> getAccessToken() async{
    await tokenRepository.getAccessToken();
  }

  Future<void> getRefreshToken() async{
    await tokenRepository.getRefreshToken();
  }

  Future<void> refreshAccessToken() async {
    final refreshToken = await tokenRepository.getRefreshToken();
    if (refreshToken != null) {
     // final newTokens = await tokenRepository.refreshToken(refreshToken);
     //  await tokenRepository.saveTokens(
     //    accessToken: newTokens.accessToken,
     //    refreshToken: newTokens.refreshToken,
     //  );
    }
  }
}
