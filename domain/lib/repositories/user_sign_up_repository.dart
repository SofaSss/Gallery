//в domain слое определяем фунции, которые будем реализовывать в дата слое
part of '../domain.dart';

abstract class AuthRepository {
  Future<UserSignUpModel> signUp(
      String username,
      DateTime birthday,
      String phone,
      String email,
      String password,
      );

  Future<UserSignInModel> getUsers(
      String email,
      String password,
      );

  Future<TokenModel> signIn(
    String email,
    String password,
  );

  Future<TokenModel> getToken(
      String accessToken,
      String refreshToken,
      );
}
