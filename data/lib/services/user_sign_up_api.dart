part of '../data.dart';

@RestApi()
abstract class UserSignUpApi {
  factory UserSignUpApi(Dio dio, {String baseUrl}) = _UserSignUpApi;

  @POST('/users')
  Future<UserSignUpDto> signUp(@Body() UserSignUpDto userSignUpDto);
}
