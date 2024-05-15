part of '../signin_part.dart';

enum SignInStatus{
  loaded,
  failure,
}

@freezed
class SignInState with _$SignInState{
  const factory SignInState({
    @Default(SignInStatus.loaded) SignInStatus status,
}) = _SignInState;
}