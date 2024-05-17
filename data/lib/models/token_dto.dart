part of '../data.dart';


@freezed
class TokenDto with _$TokenDto{
  const factory TokenDto({
    required String access_token,
    required String refresh_token,
  }) = _TokenDto;

  factory TokenDto.fromJson(Map<String, Object?> json) => _$TokenDtoFromJson(json);

  TokenModel toModel() => TokenModel(accessToken: access_token, refreshToken: refresh_token);
}
