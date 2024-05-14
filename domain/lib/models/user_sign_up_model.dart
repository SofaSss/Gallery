part of '../domain.dart';

@freezed
class UserSignUpModel with _$UserSignUpModel {
  const factory UserSignUpModel({
    required String username,
    required DateTime? birthday,
    required String phone,
    required String email,
    required String password,
  }) = _UserSignUpModel;
}
