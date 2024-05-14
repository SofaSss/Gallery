part of '../data.dart';

@freezed
class UserSignUpDto with _$UserSignUpDto {
  const factory UserSignUpDto({
    required String email,
    required String phone,
    required String fullName,
    required String password,
    required String username,
    required DateTime birthday,
    required List<String> roles,
  }) = _UserSignUpDto;

  factory UserSignUpDto.fromJson(Map<String, Object?> json) =>
      _$UserSignUpDtoFromJson(json);
}
