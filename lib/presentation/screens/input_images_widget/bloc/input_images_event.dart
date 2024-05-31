part of '../input_images_part.dart';

@freezed
class InputImagesEvent with _$InputImagesEvent {
  const factory InputImagesEvent.loadNewImages({
    @Default(1) int page,
    @Default(false) bool refresh,
    bool? newPhoto,
    bool? popularPhoto,
    String? search,
  }) = _LoadNewImages;
}
