part of '../data.dart';

//модель для регистрации
@freezed
class UserDto with _$UserDto {
  const factory UserDto({
    @JsonKey(name: 'id')
    required int? userId,
    required String? email,
    required String? phone,
    required String? fullName,
    required String? password,
    required String username,
    required DateTime? birthday,
    required List<String>? roles,
  }) = _UserDto;

  factory UserDto.fromJson(Map<String, Object?> json) => _$UserDtoFromJson(json);

  const UserDto._();

  UserModel toModel() => UserModel(
        username: username,
        birthday: birthday,
        phone: phone,
        email: email,
        password: password,
        id: userId,
      );
}
