part of '../detailed_image_part.dart';

@freezed
class DetailedImageEvent with _$DetailedImageEvent {
  const factory DetailedImageEvent.loadImageById({
    required String id,
  }) = _LoadImageById;
}
