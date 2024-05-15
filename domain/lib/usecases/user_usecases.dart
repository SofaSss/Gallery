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

  Future<void> signIn({
    required email,
    required password,
}) async{
    await repository.signIn(
      email,
      password,
    );
  }
}
