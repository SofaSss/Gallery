part of '../data.dart';

@RestApi()
abstract class UserSignInApi{
  factory UserSignInApi(Dio dio, {String baseUrl}) = _UserSignInApi;

  @POST('/oauth/v2/token?client_id=${ApiConstants.clientId}&grant_type=password&username=&password=&client_secret=${ApiConstants.clientSecret}')
  Future<UserSignInDto> signInPost(@Body() UserSignInDto userSignInDto);

  @GET('/users')
  Future<UserSignInDto> signIn(@Body() UserSignInDto userSignInDto);

  @GET('/users/current')
  Future<UserSignInDto> currentSignIn();



}
