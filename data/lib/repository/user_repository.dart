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
}
