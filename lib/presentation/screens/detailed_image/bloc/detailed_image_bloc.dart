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
          imagePath: response.image!.name,
          imageName: response.name ?? AppConstants.empty,
          userName: response.user ?? AppConstants.empty,
          date: response.dateCreate?.format() ?? AppConstants.empty,
          description: response.description ?? AppConstants.empty,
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
