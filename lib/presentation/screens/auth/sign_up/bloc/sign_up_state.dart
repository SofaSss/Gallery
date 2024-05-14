part of '../signup_part.dart';

enum SignUpStatus {
 // initial,
  loading,
  loaded,
  failure,
}

@freezed
class SignUpState with _$SignUpState {
  const factory SignUpState({
    @Default(SignUpStatus.loaded) SignUpStatus status,
    @Default({}) Map<InputErrorTypeEnum, InputFieldError> errors,
  }) = _SignUpState;
}

// class SignUpFailure extends SignUpState {
//   final Map<InputErrorTypeEnum, InputFieldError> errors;
//   SignUpFailure({required this.errors});
// }
