part of '../output_images_part.dart';

enum OutputImagesStatus {
  loading,
  loaded,
  failure,
  isFetching,
}

@freezed
class OutputImagesState with _$OutputImagesState {
  const factory OutputImagesState({
    @Default(OutputImagesStatus.loaded) OutputImagesStatus status,
    @Default([]) List<PhotoModel> images,
    @Default(false) stopPagination,
    @Default(false) bool hasReachedEnd,
    @Default(false) bool? newPhotos,
    @Default(false) bool? popularPhotos,
    String? search,
    int? page,
  }) = _OutputImages;
}
