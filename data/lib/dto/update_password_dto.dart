part of '../data.dart';

@freezed
class UpdatePasswordDto with _$UpdatePasswordDto {
  const factory UpdatePasswordDto({
    String? oldPassword,
    String? newPassword,
  }) = _UpdatePasswordDto;

  factory UpdatePasswordDto.fromJson(Map<String, Object?> json) => _$UpdatePasswordDtoFromJson(json);
}
