part of '../output_images_part.dart';

class OutputImagesBloc extends Bloc<OutputImagesEvent, OutputImagesState> {
  OutputImagesBloc(this.photoUseCase) : super(const OutputImagesState()) {
    on<_LoadNewImages>(_loadNewImages);
  }

  final PhotoUseCase photoUseCase;

  Future<void> _loadNewImages(
    _LoadNewImages event,
    Emitter<OutputImagesState> emit,
  ) async {
    try {
      if (state.hasReachedEnd && !event.refresh) return;

      int page = state.images.length ~/ OutputImagesConstants.limit + 1;

      if (event.refresh) {
        page = 1;
        emit(
          state.copyWith(
            status: OutputImagesStatus.loading,
          ),
        );
      }

      if (page == 1) {
        emit(
          state.copyWith(
            status: OutputImagesStatus.loading,
          ),
        );
      }

      final newImages = await photoUseCase.getPhotos(
        newPhotos: event.newPhoto ?? state.newPhotos,
        popularPhotos: event.popularPhoto ?? state.popularPhotos,
        page: page,
        limit: OutputImagesConstants.limit,
        name: event.search,
      );
      emit(
        state.copyWith(
          status: OutputImagesStatus.loaded,
          images: event.refresh
              ? newImages
              : [
                  ...state.images,
                  ...newImages,
                ],
          hasReachedEnd: newImages.length < OutputImagesConstants.limit,
          popularPhotos: event.popularPhoto ?? state.popularPhotos,
          newPhotos: event.newPhoto ?? state.newPhotos,
          search: null,
        ),
      );
      emit(
        state.copyWith(
          status: OutputImagesStatus.isFetching,
        ),
      );

      return;
    } catch (_) {
      emit(
        state.copyWith(
          status: OutputImagesStatus.failure,
        ),
      );
    }
  }
}
