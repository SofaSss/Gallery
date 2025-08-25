part of '../data.dart';

class UserSignUpImpl implements AuthRepository {
  final UserSignUpApi signUpService;
  final UserSignInApi signInService;

  UserSignUpImpl({
    required this.signInService,
    required this.signUpService,
  });

  @override
  Future<UserModel> signUp(
    String username,
    DateTime? birthday,
    String phone,
    String email,
    String password,
  ) async {
    final request = UserDto(
      userId: null,
      username: username,
      birthday: birthday,
      phone: phone,
      email: email,
      password: password,
      fullName: ApiConstants.empty,
      roles: ['/roles/default'],
    );

    await signUpService.signUp(
      request,
    );
    return UserModel(
      username: request.username,
      birthday: request.birthday,
      phone: request.phone,
      email: request.email,
      password: request.password,
      id: request.userId,
    );
  }

  @override
  Future<TokenModel> signIn(
    String email,
    String password,
  ) async {
    return await signInService
        .signIn(
          email: email,
          password: password,
        )
        .then(
          (value) => value.toModel(),
        );
  }

  @override
  Future<UserSignInModel> getUsers(String email, String password) {
    // TODO: implement getUsers
    throw UnimplementedError();
  }
}
