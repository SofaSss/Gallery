part of '../profile_part.dart';

@freezed
class ProfileEvent with _$ProfileEvent {
  const factory ProfileEvent.getCurrentUser({
    @Default(false) bool refresh,
  }) = _GetCurrenUser;
}
