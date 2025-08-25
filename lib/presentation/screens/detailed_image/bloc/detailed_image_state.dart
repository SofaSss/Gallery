part of '../detailed_image_part.dart';

@freezed
class DetailedImageState with _$DetailedImageState {
  const factory DetailedImageState({
    @Default(Status.loading) Status status,
    PhotoModel? photoModel,
  }) = _DetailedImageState;
}
