part of '../detailed_image_part.dart';

class DetailedImageBloc extends Bloc<DetailedImageEvent, DetailedImageState> {
  DetailedImageBloc({required this.userUseCase, required this.photoUseCase}) : super(const DetailedImageState()) {
    on<_LoadImageById>(_loadImageById);
  }

  final PhotoUseCase photoUseCase;
  final UserUseCase userUseCase;

  Future<void> _loadImageById(_LoadImageById event, Emitter<DetailedImageState> emit) async {
    emit(
      state.copyWith(
        status: Status.loading,
      ),
    );

    try {
      final response = await photoUseCase.getPhotoById(id: event.id);
      emit(
        state.copyWith(
          status: Status.success,
          photoModel: PhotoModel(
            image: ImageModel(id: response.image!.id, name: response.image!.name, file: response.image!.file),
            name: response.name ?? AppConstants.empty,
            user: response.user,
            description: response.description ?? AppConstants.empty,
            dateCreate: response.dateCreate,
            hashTags: response.hashTags,
          ),
        ),
      );
    } catch (_) {
      emit(
        state.copyWith(
          status: Status.failure,
        ),
      );
    }
  }
}
