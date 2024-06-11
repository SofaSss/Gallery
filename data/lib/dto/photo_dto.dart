part of '../data.dart';

@freezed
class PhotoDto with _$PhotoDto {
  const factory PhotoDto({
    int? id,
    String? name,
    DateTime? dateCreate,
    String? description,
    @JsonKey(
      name: 'new',
    )
    bool? newPhoto,
    @JsonKey(
      name: 'popular',
    )
    bool? popularPhoto,
    // String? image,
    ImageDto? image,
    String? user,
    @JsonKey(
      name: 'user.id',
    )
    int? userId,
  }) = _PhotoDto;

  factory PhotoDto.fromJson(Map<String, Object?> json) => _$PhotoDtoFromJson(json);

  const PhotoDto._();

  PhotoModel toModel() => PhotoModel(
        id: id,
        name: name,
        dateCreate: dateCreate,
        description: description,
        newPhoto: newPhoto,
        popularPhoto: popularPhoto,
        image: image?.toImageModel(),
        user: user,
      );
}
