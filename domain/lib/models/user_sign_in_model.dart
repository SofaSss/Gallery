part of '../domain.dart';

@freezed
class UserSignInModel with _$UserSignInModel{
  const factory UserSignInModel({
    required String email,
    required String password,
}) = _UserSignInModel;
}