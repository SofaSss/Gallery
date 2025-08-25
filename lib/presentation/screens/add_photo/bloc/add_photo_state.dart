part of '../add_photo_part.dart';

@freezed
class AddPhotoState with _$AddPhotoState {
  const factory AddPhotoState({
    @Default(Status.loaded) Status status,
    @Default([]) List<String> hashtags,
    File? image,
    String? errorMessage,
  }) = _AddPhotoState;
}
