part of '../data.dart';

@freezed
class TokenDto with _$TokenDto {
  const factory TokenDto({
    @JsonKey(
      name: 'refresh_token',
    )
    required String refreshToken,
    @JsonKey(
      name: 'access_token',
    )
    required String accessToken,
  }) = _TokenDto;

  factory TokenDto.fromJson(
    Map<String, Object?> json,
  ) =>
      _$TokenDtoFromJson(
        json,
      );

  const TokenDto._();

  TokenModel toModel() => TokenModel(
        accessToken: accessToken,
        refreshToken: refreshToken,
      );
}
