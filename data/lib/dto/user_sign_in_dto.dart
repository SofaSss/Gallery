part of '../data.dart';

@freezed
class UserSignInDto with _$UserSignInDto {
  const factory UserSignInDto({
    required String userName,
    required String password,
  }) = _UserSignInDto;

  factory UserSignInDto.fromJson(
    Map<String, Object?> json,
  ) =>
      _$UserSignInDtoFromJson(
        json,
      );

  const UserSignInDto._();

  UserSignInModel toModel() => UserSignInModel(
        email: userName,
        password: password,
      );
}
