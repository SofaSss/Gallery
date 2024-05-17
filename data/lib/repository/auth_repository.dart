part of '../data.dart';

class UserSignUpImpl implements AuthRepository {
  final UserSignUpApi service;
  final UserSignInApi signInService;

  UserSignUpImpl({
    required this.signInService,
    required this.service,
  });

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

  @override
  Future<TokenModel> signIn(String email, String password) async {
    return await signInService
        .signIn(
          email: email,
          password: password,
        )
        .then((value) => value.toModel());
  }

  @override
  Future<TokenModel> getToken(String accessToken, String refreshToken) {
    // TODO: implement getToken
    throw UnimplementedError();
  }

  @override
  Future<UserSignInModel> getUsers(String email, String password) {
    // TODO: implement getUsers
    throw UnimplementedError();
  }

// @override
// Future<TokenModel> getToken(String accessToken, String refreshToken) {
//   final request = TokenDto(
//     access_token: accessToken,
//     refresh_token: refreshToken,
//   );
//   await signInService.signIn(
//     email: request.username,
//     password: request.password,
//   )
// }
//@override
// Future<UserSignInModel> getUsers(String email, String password) async {
//   final request = UserSignInDto(
//     username: email,
//     password: password,
//   );
//
//   await signInService.getUsers(request);
//
//   throw UnimplementedError();
// }
}
