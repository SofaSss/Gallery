part of '../input_images_part.dart';

enum NewScreenStatus {
  //update,
  loading,
  loaded,
  failure,
  isFetching,
}

@freezed
class InputImagesWidgetState with _$NewScreenState {
  const factory InputImagesWidgetState({
    @Default(NewScreenStatus.loaded) NewScreenStatus status,
    @Default([]) List<PhotoModel> images,
    @Default(false) stopPagination,
    @Default('') String search,
    @Default(false) bool hasReachedEnd,
    int? page,
  }) = _NewScreen;
}
