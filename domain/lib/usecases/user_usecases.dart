part of 'usecases_part.dart';

class UserUseCase {
  final UserSignUpImpl repository;

  UserUseCase({required this.repository});

  Future<void> signUp({
    required String userName,
    required DateTime? birthday,
    required String phone,
    required String email,
    required String password,
  }) async {
    await repository.signUp(
      userName,
      birthday,
      phone,
      email,
      password,
    );
  }

  Future<void> getUsers({
    required String email,
    required String password,
  }) async {
    await repository.getUsers(
      email,
      password,
    );
  }

  Future<TokenModel> getToken({
    required String accessToken,
    required String refreshModel,
  }) async {
    return await repository.getToken(
      accessToken,
      accessToken,
    );
  }

  Future<TokenModel> signIn({
    required String email,
    required String password,
  }) async {
    return await repository.signIn(
      email,
      password,
    );
  }
}
