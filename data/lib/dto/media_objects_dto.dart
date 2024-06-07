part of '../data.dart';

@freezed
class MediaObjectsDto with _$MediaObjectsDto{
  const factory MediaObjectsDto({
    required String file,
    String? name,
    int? id,
}) = _MediaObjectsDto;

  factory MediaObjectsDto.fromJson(Map<String, Object?> json) => _$MediaObjectsDtoFromJson(json);



}