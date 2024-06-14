part of '../domain.dart';

abstract class UserRepository {
  Future<UserModel> getUserById(
      String id,
      );
}
