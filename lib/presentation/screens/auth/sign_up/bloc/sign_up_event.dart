part of '../signup_part.dart';

@freezed
class SignUpEvent with _$SignUpEvent {
  const factory SignUpEvent.signUp({
    required String userName,
    required String phone,
    required String email,
    required String password,
    required String confirmPassword,
    required DateTime? birthday,
  }) = _SignUp;
}
