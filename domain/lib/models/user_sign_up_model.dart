part of '../domain.dart';

@freezed
class UserSignUpModel with _$UserSignUpModel{
  const factory UserSignUpModel({
    required String email,
    required String phone,
    required String fullName,
    required String password,
    required String username,
    required DateTime birthday,
    required List<String> roles,
  }) = _UserSignUpModel;

}