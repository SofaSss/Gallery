part of 'initial_bloc.dart';

enum InitialStateStatus {
  loading,
  toAuthorizationScreen,
  toMainScreen,
}

@freezed
class InitialState with _$InitialState {
  const factory InitialState({
    @Default(InitialStateStatus.loading) InitialStateStatus status,
  }) = _InitialState;
}
