part of '../add_photo_part.dart';

class AddPhotoBloc extends Bloc<AddPhotoEvent, AddPhotoState> {
  AddPhotoBloc({required this.photoUseCase}) : super(const AddPhotoState()) {
    on<_PostPhoto>(_postPhoto);
    on<_PickImage>(_pickImage);
    on<_AddHashTag>(_addHashTag);
    on<_RemoveHashTag>(_removeHashTag);
  }

  final PhotoUseCase photoUseCase;
  final ImagePicker picker = ImagePicker();

  Future<void> _postPhoto(_PostPhoto event, Emitter<AddPhotoState> emit) async {
    try {
      emit(
        state.copyWith(
          status: Status.loading,
        ),
      );

      await photoUseCase.postPhoto(
        file: event.file,
        name: event.name,
        description: event.description,
        dateCreate: event.dateTime,
        hashTags: event.hashtags,
      );

      emit(
        state.copyWith(
          status: Status.success,
          image: null,
        ),
      );
    } catch (_) {
      emit(
        state.copyWith(status: Status.failure),
      );
    }
  }

  Future<void> _pickImage(_PickImage event, Emitter<AddPhotoState> emit) async {
    try {
      final pickedFile = await picker.pickImage(source: ImageSource.gallery);
      if (pickedFile != null) {
        emit(
          state.copyWith(
            image: File(pickedFile.path),
          ),
        );
      }
    } catch (error) {
      if (error is ApiError) {
        emit(
          state.copyWith(
            status: Status.failure,
            errorMessage: error.errorMessage,
          ),
        );
      } else {
        emit(
          state.copyWith(
            status: Status.failure,
          ),
        );
      }
    }
  }

  Future<void> _addHashTag(_AddHashTag event, Emitter<AddPhotoState> emit) async {
    try {
      if (event.tag != null && !event.hashTags.contains(event.tag)) {
        final newHashTag = [event.tag!];
        final hashtags = [...state.hashtags, ...newHashTag];
        emit(
          state.copyWith(
            hashtags: hashtags,
          ),
        );
      }
    } catch (_) {
      emit(
        state.copyWith(
          status: Status.failure,
        ),
      );
    }
  }

  Future<void> _removeHashTag(_RemoveHashTag event, Emitter<AddPhotoState> emit) async {
    try {
      final hashTags = event.hashTags.toList(growable: true);
      hashTags.remove(event.tag);
      emit(
        state.copyWith(
          hashtags: hashTags,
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
