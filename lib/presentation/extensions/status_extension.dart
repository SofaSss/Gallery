part of 'extensions_part.dart';

extension SignInStatusX on Status{
  bool get isLoading => this == Status.loading;
  bool get isLoaded => this == Status.loaded;
  bool get isFailure => this == Status.failure;
  bool get isSuccess => this == Status.success;
  bool get isFetching => this == Status.isFetching;
  bool get isToSignIn => this == Status.toSignIn;
}