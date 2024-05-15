part of '../signin_part.dart';

class SignInBloc extends Bloc<SignInEvent, SignInState> {
  SignInBloc(this.userUseCase) : super(const SignInState()) {
    on<SignInEvent>(_signInEvent);
  }

  final UserUseCase userUseCase;

  Future<void> _signInEvent(
    SignInEvent event,
    Emitter<SignInState> emit,
  ) async {
    await userUseCase.signIn(
      email: event.email,
      password: event.password,
    );
    emit(
      state.copyWith(
        status: SignInStatus.loaded,
      ),
    );
  }
}
