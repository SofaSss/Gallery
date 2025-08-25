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

  @GET('api/users/current')
  Future<UserDto> getCurrentUser();
  
  @PUT('/api/users/{id}')
  Future<UserDto> updateUser({
    @Path('id') required String id,
    @Body() required UpdateUserDto updateUserDto,
  });
  
  @PUT('/api/users/update_password/{id}')
  Future<UserDto> updatePassword({
    @Path('id') required String id,
    @Body() required UpdatePasswordDto updatePasswordDto,
  });

  @DELETE('/api/users/{id}')
  Future<void> deleteUser({
    @Path('id') required String id,
  });
}
