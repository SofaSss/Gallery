part of '../domain.dart';

@freezed
class PhotoModel with _$PhotoModel {
  const factory PhotoModel({
    int? id,
    String? name,
    DateTime? dateCreate,
    String? description,
    bool? newPhoto,
    bool? popularPhoto,
    ImageModel? image,
    String? user,
    int? userId,
    List<String>? hashTags,

  }) = _PhotoModel;
}
