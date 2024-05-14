part of '../data.dart';

class UserSignUpImpl implements AuthRepository {
  final UserSignUpApi service;

  UserSignUpImpl({required this.service});

  @override
  Future<UserSignUpModel> signUp(
    String username,
    DateTime? birthday,
    String phone,
    String email,
    String password,
  ) async {
    final request = UserSignUpDto(
      username: username,
      birthday: birthday,
      phone: phone,
      email: email,
      password: password,
      fullName: '',
      roles: ['/roles/default'],
    );

    await service.signUp(request);

    throw UnimplementedError();
  }
}
