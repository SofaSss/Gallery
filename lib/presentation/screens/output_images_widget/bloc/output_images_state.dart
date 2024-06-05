part of '../output_images_part.dart';



@freezed
class OutputImagesState with _$OutputImagesState {
  const factory OutputImagesState({
    @Default(Status.loaded) Status status,
    @Default([]) List<PhotoModel> images,
    @Default(false) stopPagination,
    @Default(false) bool hasReachedEnd,
    @Default(false) bool? newPhotos,
    @Default(false) bool? popularPhotos,
    String? search,
    int? page,
  }) = _OutputImages;
}
