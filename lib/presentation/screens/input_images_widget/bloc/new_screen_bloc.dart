part of '../input_images_part.dart';

class NewScreenBloc extends Bloc<NewScreenEvent, InputImagesWidgetState> {
  NewScreenBloc(
    this.photoUseCase,
  ) : super(
          const InputImagesWidgetState(),
        ) {
    on<_LoadNewImages>(_loadNewImages);
  }

  final PhotoUseCase photoUseCase;

  Future<void> _loadNewImages(
    _LoadNewImages event,
    Emitter<InputImagesWidgetState> emit,
  ) async {
    try {
      if (state.hasReachedEnd) {
        return;
      }

      int page = state.images.length ~/ InputImagesConstants.limit + 1;

      if (event.refresh) {
        page = 1;
      }
      final newImages = await photoUseCase.getPhotos(
        newPhotos: event.newPhoto,
        popularPhotos: event.popularPhoto,
        page: page,
        limit: InputImagesConstants.limit,
        name: event.search,
      );
      if (newImages.isNotEmpty) {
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
          ),
        );
        emit(
          state.copyWith(
            status: NewScreenStatus.isFetching,
          ),
        );
      }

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
