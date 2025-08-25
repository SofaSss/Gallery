part of '../data.dart';

@freezed
class UpdateUserDto with _$UpdateUserDto {
  const factory UpdateUserDto({
    String? email,
    String? phone,
    String? fullName,
    String? username,
    DateTime? birthday,
    required List<String> roles,
  }) = _UpdateUserDto;

  factory UpdateUserDto.fromJson(Map<String, Object?> json) => _$UpdateUserDtoFromJson(json);
}
