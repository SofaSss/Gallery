part of '../data.dart';

@Freezed(genericArgumentFactories: true)
class ResponseWrapperDto<T> with _$ResponseWrapperDto<T> {
  const factory ResponseWrapperDto({
    required int totalItems,
    required int itemsPerPage,
    required int countOfPages,
    required List<T> data,
  }) = _ResponseWrapperDto;

  factory ResponseWrapperDto.fromJson(Map<String, dynamic> json, T Function(Object?) fromJsonT) =>
      _$ResponseWrapperDtoFromJson(json, fromJsonT);


}
