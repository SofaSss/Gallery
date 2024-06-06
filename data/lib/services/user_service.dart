part of '../data.dart';

@RestApi()
abstract class UserApi {
  factory UserApi(
      Dio dio, {
        String? baseUrl,
      }) = _UserApi;

  @GET('api/users/{id}')
  Future<UserDto> getUserById({
    @Path('id') required String id,
  });

  @GET('/users')
  Future<UserSignInDto> getUsers(@Body() UserSignInDto userSignInDto);

  @GET('/users/current')
  Future<UserSignInDto> currentSignIn();
}
