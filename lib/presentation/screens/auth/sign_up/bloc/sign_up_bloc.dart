part of '../signup_part.dart';

class SignUpBloc extends Bloc<SignUpEvent, SignUpState> {
  SignUpBloc({
    required this.userUseCase,
  }) : super(const SignUpState()) {
    on<SignUpEvent>(_signUpEvent);
  }

  final UserUseCase userUseCase;

  Future<void> _signUpEvent(
    SignUpEvent event,
    Emitter<SignUpState> emit,
  ) async {
    try {
      final errors = {
        ...ValidationHelper.validatePhone(phone: event.phone),
        ...ValidationHelper.validateEmail(email: event.email),
        ...ValidationHelper.validateText(text: event.userName),
        ...ValidationHelper.validatePassword(
          password: event.password,
          confirmPassword: event.confirmPassword,
        ),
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
          status: Status.loading,
        ),
      );

      await userUseCase.signUp(
        userName: event.userName,
        birthday: event.birthday!,
        phone: event.phone,
        email: event.email,
        password: event.password,
      );

      emit(
        state.copyWith(
          status: Status.toSignIn,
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
