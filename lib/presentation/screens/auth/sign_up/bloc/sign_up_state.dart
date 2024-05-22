part of '../signup_part.dart';

enum SignUpStatus {
  loading,
  loaded,
  toSignUp,
  failure,
}

@freezed
class SignUpState with _$SignUpState {
  const factory SignUpState({
    @Default(
      SignUpStatus.loaded,
    )
    SignUpStatus status,
    @Default(
      {},
    )
    Map<InputErrorTypeEnum, InputFieldError> errors,
  }) = _SignUpState;
}
