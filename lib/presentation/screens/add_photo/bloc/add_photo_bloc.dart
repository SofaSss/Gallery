part of '../add_photo_part.dart';

class AddPhotoBloc extends Bloc<AddPhotoEvent, AddPhotoState> {
  AddPhotoBloc({required this.photoUseCase}) : super(const AddPhotoState()) {
    on<_PostPhoto>(_postPhoto);
  }

  final PhotoUseCase photoUseCase;

  Future<void> _postPhoto(_PostPhoto event, Emitter<AddPhotoState> emit) async {
    emit(state.copyWith(status: Status.loading));
    try {
      await photoUseCase.postPhoto(
        file: event.file,
        name: event.name,
        description: event.description,
        dateCreate: event.dateTime,
      );
      emit(state.copyWith(status: Status.success));
    } catch (_) {
      emit(state.copyWith(status: Status.failure));
    }
  }
}
