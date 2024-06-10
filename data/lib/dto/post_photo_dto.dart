part of '../data.dart';

@freezed
class PostPhotoDto with _$PostPhotoDto {
  const factory PostPhotoDto({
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
    String? image,
    String? user,
  }) = _PostPhotoDto;

  factory PostPhotoDto.fromJson(Map<String, Object?> json) => _$PostPhotoDtoFromJson(json);

  const PostPhotoDto._();

  PostPhotoModel toModel() => PostPhotoModel(
        id: id,
        name: name,
        dateCreate: dateCreate,
        description: description,
        newPhoto: newPhoto,
        popularPhoto: popularPhoto,
        image: image,
        user: user,
      );
}
