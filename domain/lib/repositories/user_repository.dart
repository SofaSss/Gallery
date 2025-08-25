part of '../domain.dart';

abstract class UserRepository {
  Future<UserModel> getUserById({
    required String id,
  });

  Future<UserModel> getCurrentUser();
}
