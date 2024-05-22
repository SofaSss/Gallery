part of '../data.dart';

@RestApi()
abstract class UserSignInApi {
  factory UserSignInApi(
    Dio dio, {
    String? baseUrl,
  }) = _UserSignInApi;

  @GET('/oauth/v2/token')
  Future<TokenDto> signIn({
    @Query('username') required String email,
    @Query('password') required String password,
    @Query('client_id') String clientId = ApiConstants.clientId,
    @Query('client_secret') String clientSecret = ApiConstants.clientSecret,
    @Query('grant_type') String grantType = ApiConstants.signInGrantType,
  });

  @GET('/oauth/v2/token')
  Future<TokenDto> refresh({
    @Query('refresh_token') required String refreshToken,
    @Query('grant_type') String grantType = ApiConstants.refreshGrantType,
    @Query('client_secret') String clientSecret = ApiConstants.clientSecret,
  });

  @GET('/users')
  Future<UserSignInDto> getUsers(@Body() UserSignInDto userSignInDto);

  @GET('/users/current')
  Future<UserSignInDto> currentSignIn();
}
