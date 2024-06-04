part of '../signin_part.dart';

enum SignInStatus {
  loading,
  loaded,
  failure,
  success,
}

@freezed
class SignInState with _$SignInState {
  const factory SignInState({
    @Default(SignInStatus.loaded) SignInStatus status,
    @Default({}) Map<InputErrorTypeEnum, InputFieldError> errors,
    String? accessToken,
    String? refreshToken,
  }) = _SignInState;
}
