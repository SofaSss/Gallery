part of '../domain.dart';

@freezed
class PostPhotoModel with _$PostPhotoModel {
  const factory PostPhotoModel({
    int? id,
    String? name,
    DateTime? dateCreate,
    String? description,
    bool? newPhoto,
    bool? popularPhoto,
    String? image,
    String? user,
  }) = _PostPhotoModel;
}
