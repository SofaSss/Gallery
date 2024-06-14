part of '../editing_profile_part.dart';

@freezed
class UpdateProfileEvent with _$UpdateProfileEvent {
  const factory UpdateProfileEvent.getCurrentUser() = _GetCurrentUser;

  const factory UpdateProfileEvent.updateProfile({
    String? userName,
    String? birthday,
    String? email,
    String? phone,
  }) = _UpdateProfile;

  const factory UpdateProfileEvent.updatePassword({
    String? oldPassword,
    String? newPassword,
  }) = _UpdatePassword;

  const factory UpdateProfileEvent.deleteUser() = _DeleteUser;

  const factory UpdateProfileEvent.signOut() = _SignOut;
}
