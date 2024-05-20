part of '../data.dart';

class TokenRepositoryImpl implements TokenRepository {
  final TokenService service;

  TokenRepositoryImpl(this.service);

  @override
  Future<TokenModel> saveTokens({required String accessToken, required String refreshToken,}) async{
    final responce = TokenDto(refreshToken: refreshToken, accessToken: accessToken,);
    await service.saveTokens(responce);
    return TokenModel(accessToken: responce.accessToken, refreshToken: responce.accessToken);
  }


}

