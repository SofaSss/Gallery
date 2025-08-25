part of '../output_images_part.dart';

@freezed
class OutputImagesEvent with _$OutputImagesEvent {
  const factory OutputImagesEvent.loadNewImages({
    @Default(1) int page,
    @Default(false) bool refresh,
    bool? newPhoto,
    bool? popularPhoto,
    String? search,
  }) = _LoadNewImages;
}
