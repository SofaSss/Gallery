part of '../profile_part.dart';

class ProfileBloc extends Bloc<ProfileEvent, ProfileState> {
  ProfileBloc({
    required this.userUseCase,
    required this.photoUseCase,
  }) : super(const ProfileState()) {
    on<_GetCurrenUser>(_getCurrentUser);
  }

  final UserUseCase userUseCase;
  final PhotoUseCase photoUseCase;

  Future<void> _getCurrentUser(_GetCurrenUser event, Emitter<ProfileState> emit) async {
    try {
      if (state.hasReachedEnd && !event.refresh) return;

      int page = state.images.length ~/ 20 + 1;

      if (event.refresh) {
        page = 1;
        emit(
          state.copyWith(
            status: Status.loading,
            images: [],
            hasReachedEnd: false,
          ),
        );
      }

      if (page == 1) {
        emit(
          state.copyWith(
            status: Status.loading,
          ),
        );
      }

      final user = await userUseCase.getCurrentUser();
      final images = await photoUseCase.getPhotos(
        userId: user.id,
        limit: 20,
        page: page,
      );

      emit(
        state.copyWith(
          userName: user.username,
          birthday: user.birthday?.format() ?? AppConstants.empty,
          images: [
            ...state.images,
            ...images,
          ],
          status: Status.loaded,
          hasReachedEnd: images.length < 20,
        ),
      );

      emit(
        state.copyWith(
          status: Status.isFetching,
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
