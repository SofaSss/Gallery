part of '../signin_part.dart';

class SignInBloc extends Bloc<SignInEvent, SignInState> {
  SignInBloc({
    required this.userUseCase,
    required this.storage,
  }) : super(const SignInState()) {
    on<_SignIn>(_signInEvent);
  }

  final UserUseCase userUseCase;
  final FlutterSecureStorage storage;

  Future<void> _signInEvent(
    _SignIn event,
    Emitter<SignInState> emit,
  ) async {
    try {
      emit(
        state.copyWith(
          status: Status.loading,
        ),
      );

      final errors = {
        ...ValidationHelper.validateEmail(email: event.email),
        ...ValidationHelper.validateSignInPassword(password: event.password),
      };

      if (errors.isNotEmpty) {
        return emit(
          state.copyWith(
            status: Status.loaded,
            errors: errors,
          ),
        );
      }

      emit(
        state.copyWith(
          status: Status.loaded,
        ),
      );
      await userUseCase.signIn(
        email: event.email,
        password: event.password,
      );

      emit(
        state.copyWith(
          status: Status.success,
        ),
      );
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
}
