part of '../data.dart';

@RestApi(baseUrl: ApiConstants.baseUrl)
abstract class UserSignUpApi {
  factory UserSignUpApi(Dio dio, {String baseUrl}) = _UserSignUpApi;

  @POST('/users')
  Future<UserSignUpDto> signIn(@Body() Map<String, dynamic> map);
}
