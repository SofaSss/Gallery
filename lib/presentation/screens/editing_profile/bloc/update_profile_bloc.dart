part of '../editing_profile_part.dart';

class UpdateProfileBloc extends Bloc<UpdateProfileEvent, UpdateProfileState> {
  UpdateProfileBloc({
    required this.userUseCase,
    required this.tokenUseCases,
  }) : super(const UpdateProfileState()) {
    on<_GetCurrentUser>(_getCurrentUser);
    on<_UpdateProfile>(_updateProfile);
    on<_UpdatePassword>(_updatePassword);
    on<_DeleteUser>(_deleteUser);
    on<_SignOut>(_signOut);
  }

  final UserUseCase userUseCase;
  final TokenUseCases tokenUseCases;

  Future<void> _getCurrentUser(_GetCurrentUser event, Emitter<UpdateProfileState> emit) async {
    try {
      final user = await userUseCase.getCurrentUser();
      emit(
        state.copyWith(
          id: user.id.toString(),
          userName: user.username,
          birthday: user.birthday?.format(),
          email: user.email,
          phone: user.phone,
        ),
      );
      print(state.id);

    } catch (_) {
      emit(
        state.copyWith(
          status: Status.failure,
        ),
      );
    }
  }

  Future<void> _updateProfile(_UpdateProfile event, Emitter<UpdateProfileState> emit) async {
    try {
      final updateUser = await userUseCase.updateUser(
        id: state.id!,
        username: event.userName,
        email: event.email,
        phone: event.phone,
      );

      emit(
        state.copyWith(
          userName: updateUser.username,
          birthday: updateUser.birthday?.format(),
          email: updateUser.email,
          phone: updateUser.phone,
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

  Future<void> _updatePassword(_UpdatePassword event, Emitter<UpdateProfileState> emit) async {
    try {
      await userUseCase.updatePassword(
        id: state.id.toString(),
        oldPassword: event.oldPassword,
        newPassword: event.newPassword,
      );
    } catch (_) {
      emit(
        state.copyWith(
          status: Status.failure,
        ),
      );
    }
  }

  Future<void> _deleteUser(_DeleteUser event, Emitter<UpdateProfileState> emit) async {
    final user = await userUseCase.getCurrentUser();
    await userUseCase.deleteUser(
      id: user.id.toString(),
    );
    emit(
      state.copyWith(
        status: Status.loading,
      ),
    );
    add(
      const _SignOut(),
    );
  }

  Future<void> _signOut(_SignOut event, Emitter<UpdateProfileState> emit) async {
    try {
      emit(
        state.copyWith(
          status: Status.loading,
        ),
      );
      await tokenUseCases.deleteRefreshToken();
      await tokenUseCases.deleteAccessToken();
      emit(
        state.copyWith(
          status: Status.success,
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
