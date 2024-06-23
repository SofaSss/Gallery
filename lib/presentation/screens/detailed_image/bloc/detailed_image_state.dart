part of '../detailed_image_part.dart';

@freezed
class DetailedImageState with _$DetailedImageState {
  const factory DetailedImageState({
    @Default(Status.loading) Status status,
    String? imagePath,
    String? imageName,
    String? userName,
    String? date,
    String? description,
    String? hashTags,
  }) = _DetailedImageState;
}
