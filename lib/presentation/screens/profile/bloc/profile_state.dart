part of '../profile_part.dart';

@freezed
class ProfileState with _$ProfileState {
  const factory ProfileState({
    @Default(Status.loaded) Status status,
    @Default(AppConstants.empty) String? userName,
    @Default(AppConstants.empty) String? birthday,
    @Default([]) List<PhotoModel> images,
    @Default(false) hasReachedEnd,
    int? page,
  }) = _ProfileState;
}
