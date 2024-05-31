part of '../input_images_part.dart';

class InputImagesBloc extends Bloc<InputImagesEvent, InputImagesState> {
  InputImagesBloc(this.photoUseCase) : super(const InputImagesState()) {
    on<_LoadNewImages>(_loadNewImages);
  }

  final PhotoUseCase photoUseCase;

  Future<void> _loadNewImages(
    _LoadNewImages event,
    Emitter<InputImagesState> emit,
  ) async {
    try {
      if (state.hasReachedEnd && !event.refresh) return;

      int page = state.images.length ~/ InputImagesConstants.limit + 1;

      if (event.refresh) {
        page = 1;
      }

      final newImages = await photoUseCase.getPhotos(
        newPhotos: event.newPhoto ?? state.newPhotos,
        popularPhotos: event.popularPhoto ?? state.popularPhotos,
        page: page,
        limit: InputImagesConstants.limit,
        name: event.search,
      );
      emit(
        state.copyWith(
          status: NewScreenStatus.loaded,
          images: event.refresh
              ? newImages
              : [
                  ...state.images,
                  ...newImages,
                ],
          hasReachedEnd: newImages.length < InputImagesConstants.limit,
          popularPhotos: event.popularPhoto ?? state.popularPhotos,
          newPhotos: event.newPhoto ?? state.newPhotos,
          search: null,
        ),
      );
      emit(
        state.copyWith(
          status: NewScreenStatus.isFetching,
        ),
      );

      return;
    } catch (_) {
      emit(
        state.copyWith(
          status: NewScreenStatus.failure,
        ),
      );
    }
  }
}
