part of '../domain.dart';

abstract class UserRepository {
  Future<UserModel> getUserById({
    required String id,
  });

  Future<UserModel> getCurrentUser();

  Future<UserModel> updateUser({
    required String id,
    String? email,
    String? phone,
    String? fullName,
     String? username,
    DateTime? birthday,
  });

  Future<UserModel> updatePassword({
    required String id,
    String? newPassword,
    String? oldPassword,
  });

  Future<void> deleteUser({
    required String id,
  });
}
