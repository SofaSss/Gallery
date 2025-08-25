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
    final user = await userApi.getUserById(id: id);
    return user.toModel();
  }

  @override
  Future<UserModel> getCurrentUser() async {
    final user = await userApi.getCurrentUser();
    return user.toModel();
  }
}
