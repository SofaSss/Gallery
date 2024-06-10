part of '../data.dart';

@freezed
class ImageDto with _$ImageDto {
  const factory ImageDto({
    required int id,
    required String name,
    String? file,
  }) = _ImageDto;

  factory ImageDto.fromJson(Map<String, Object?> json) => _$ImageDtoFromJson(json);

  const ImageDto._();

  ImageModel? toImageModel() => ImageModel(id: id, name: name, file: file);
}
