part of '../signin_part.dart';


@freezed
class SignInState with _$SignInState {
  const factory SignInState({
    @Default(Status.loaded) Status status,
    @Default({}) Map<InputErrorTypeEnum, InputFieldError> errors,
    String? accessToken,
    String? refreshToken,
    String? errorMessage,
  }) = _SignInState;
}
