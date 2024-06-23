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
      try {
        final hashTags = await photoUseCase.getHashtags(
          postId: response.id.toString(),
        );
        emit(
          state.copyWith(
            hashTags: hashTags?.map((item) => '#$item').join(),
          ),
        );
      } catch (_) {
        emit(
          state.copyWith(
            status: Status.failure,
          ),
        );
      }
      emit(
        state.copyWith(
          status: Status.success,
          imagePath: response.image!.name,
          imageName: response.name ?? AppConstants.empty,
          userName: response.user,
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
