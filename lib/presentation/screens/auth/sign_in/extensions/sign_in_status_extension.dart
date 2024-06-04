part of '../signin_part.dart';

extension SignInStatusX on SignInStatus{
  bool get isLoading => this == SignInStatus.loading;
  bool get isLoaded => this == SignInStatus.loaded;
  bool get isFailure => this == SignInStatus.failure;
  bool get isSuccess => this == SignInStatus.success;
}