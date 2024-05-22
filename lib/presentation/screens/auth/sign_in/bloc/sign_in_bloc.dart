part of '../signin_part.dart';

class SignInBloc extends Bloc<SignInEvent, SignInState> {
  SignInBloc(this.userUseCase, this.storage) : super(const SignInState()) {
    on<_SignIn>(_signInEvent);
  }

  final UserUseCase userUseCase;
  final FlutterSecureStorage storage;

  Future<void> _signInEvent(
    _SignIn event,
    Emitter<SignInState> emit,
  ) async {
    emit(
      state.copyWith(
        status: SignInStatus.loaded,
      ),
    );
    try {
      await userUseCase.signIn(
        email: event.email,
        password: event.password,
      );
      emit(
        state.copyWith(
          status: SignInStatus.loading,

        ),
      );
    } catch (e) {
      emit(
        state.copyWith(
          status: SignInStatus.failure,
        ),
      );
    }

  }
}
