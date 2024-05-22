part of '../signin_part.dart';

@freezed
class SignInEvent with _$SignInEvent {
  const factory SignInEvent.signIn({
    required String email,
    required String password,
  }) = _SignIn;

  const factory SignInEvent.saveTokens({
    required String accessToken,
    required String refreshToken,
  }) = _SaveTokens;
}
