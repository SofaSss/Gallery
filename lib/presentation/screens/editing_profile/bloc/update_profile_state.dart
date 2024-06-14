part of '../editing_profile_part.dart';

@freezed
class UpdateProfileState with _$UpdateProfileState {
  const factory UpdateProfileState({
    String? id,
    String? userName,
    String? birthday,
    String? email,
    String? phone,
    String? oldPassword,
    String? newPassword,
    @Default(Status.loaded) Status status,
  }) = _UpdateProfileState;
}
