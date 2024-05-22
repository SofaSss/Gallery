part of '../signin_part.dart';

enum SignInStatus {
  loading,
  loaded,
  failure,
}

@freezed
class SignInState with _$SignInState {
  const factory SignInState({
    @Default(
      SignInStatus.loaded,
    )
    SignInStatus status,
    String? accessToken,
    String? refreshToken,
  }) = _SignInState;
}
