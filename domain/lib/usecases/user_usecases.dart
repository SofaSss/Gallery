part of 'usecases_part.dart';

class UserUseCase {
  final AuthRepository authRepository;
  final TokenRepository tokenRepository;
  final UserRepository userRepository;

  UserUseCase({
    required this.authRepository,
    required this.tokenRepository,
    required this.userRepository,
  });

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

  Future<UserModel> getUserById({required String id}) async {
    return await userRepository.getUserById(
      id: id,
    );
  }

  Future<UserModel> getCurrentUser() async {
    return await userRepository.getCurrentUser();
  }

  Future<UserModel> updateUser({
    required String id,
    String? email,
    String? phone,
    String? fullName,
    String? username,
    DateTime? birthday,
  }) async {
    UserModel response = await userRepository.updateUser(
      id: id,
      email: email,
      phone: phone,
      username: username,
      fullName: fullName,
      birthday: birthday,
    );
    return response;
  }

  Future<UserModel> updatePassword({
    required String id,
    String? oldPassword,
    String? newPassword,
  }) async {
    return await userRepository.updatePassword(
      id: id,
      newPassword: newPassword,
      oldPassword: oldPassword,
    );
  }

  Future<void> deleteUser({
    required String id,
  }) async {
    await userRepository.deleteUser(
      id: id,
    );
  }

  Future<UserModel> getCurrentUser() async {
    return await userRepository.getCurrentUser();
  }
}
