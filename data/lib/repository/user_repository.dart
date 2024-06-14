part of '../data.dart';

class UserRepositoryImpl implements UserRepository {
  final UserApi userApi;

  UserRepositoryImpl({
    required this.userApi,
  });

  @override
  Future<UserModel> getUserById({
    required String id,
  }) async {
    return await userApi.getUserById(id: id).then(
          (value) => value.toModel(),
        );
  }

  @override
  Future<UserModel> getCurrentUser() async {
    return await userApi.getCurrentUser().then(
          (value) => value.toModel(),
        );
  }

  @override
  Future<UserModel> updateUser({
    required String id,
    String? email,
    String? phone,
    String? fullName,
    String? username,
    DateTime? birthday,
  }) async {
    final updatedUser = await userApi.updateUser(
      id: id,
      updateUserDto: UpdateUserDto(
        email: email,
        phone: phone,
        fullName: fullName,
        username: username,
        birthday: birthday,
        roles: ['/roles/default'],
      ),
    );
    return updatedUser.toModel();
  }

  @override
  Future<UserModel> updatePassword({
    required String id,
    String? newPassword,
    String? oldPassword,
  }) async {
    final updatedUser = await userApi.updatePassword(
      id: id,
      updatePasswordDto: UpdatePasswordDto(
        oldPassword: oldPassword,
        newPassword: newPassword,
      ),
    );
    return updatedUser.toModel();
  }

  @override
  Future<void> deleteUser({
    required String id,
  }) async {
    await userApi.deleteUser(id: id);
  }
}
