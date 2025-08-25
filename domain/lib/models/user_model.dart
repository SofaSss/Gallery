part of '../domain.dart';

@freezed
class UserModel with _$UserModel {
  const factory UserModel({
    required String username,
    required DateTime? birthday,
    required String? phone,
    required String? email,
    required String? password,
    required int? id,
  }) = _UserModel;
}
