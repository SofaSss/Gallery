part of '../signup_part.dart';

@freezed
class SignUpState with _$SignUpState {
  const factory SignUpState({
    @Default(Status.loaded) Status status,
    @Default({}) Map<InputErrorTypeEnum, InputFieldError> errors,
    String? errorMessage,
  }) = _SignUpState;
}
