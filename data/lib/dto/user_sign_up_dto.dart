part of '../data.dart';

//модель для регистрации
@freezed
class UserSignUpDto with _$UserSignUpDto {
  const factory UserSignUpDto({
    required String email,
    required String phone,
    required String fullName,
    required String password,
    required String username,
    required DateTime? birthday,
    required List<String> roles,
  }) = _UserSignUpDto;

  factory UserSignUpDto.fromJson(
    Map<String, Object?> json,
  ) =>
      _$UserSignUpDtoFromJson(
        json,
      );

  const UserSignUpDto._();

  UserSignUpModel toModel() => UserSignUpModel(
        username: username,
        birthday: birthday,
        phone: phone,
        email: email,
        password: password,
      );
}
