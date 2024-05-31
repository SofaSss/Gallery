part of '../input_images_part.dart';

enum NewScreenStatus {
  //update,
  loading,
  loaded,
  failure,
  isFetching,
}

@freezed
class InputImagesState with _$InputImagesState {
  const factory InputImagesState({
    @Default(NewScreenStatus.loaded) NewScreenStatus status,
    @Default([]) List<PhotoModel> images,
    @Default(false) stopPagination,
    @Default(false) bool hasReachedEnd,
    @Default(false) bool? newPhotos,
    @Default(false) bool? popularPhotos,
    String? search,
    int? page,
  }) = _InputImages;
}
