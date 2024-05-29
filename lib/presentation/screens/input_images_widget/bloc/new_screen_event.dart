part of '../input_images_part.dart';

@freezed
class NewScreenEvent with _$NewScreenEvent {
  const factory NewScreenEvent.loadNewImages({
    @Default(1) int page,
    bool? newPhoto,
    bool? popularPhoto,
    String? search,
    @Default(false) bool refresh,
  }) = _LoadNewImages;

  const factory NewScreenEvent.updatePage({
    required bool newPhoto,
    required bool popularPhoto,
  }) = _UpdatePage;
}
