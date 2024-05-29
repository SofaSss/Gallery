part of '../domain.dart';

@freezed
class PhotoModel with _$PhotoModel {
  const factory PhotoModel({
    int? id,
    String? name,
    DateTime? dateCreate,
    String? description,
    bool? photosDtoNew,
    bool? popular,
    ImageModel? image,
    String? user,
  }) = _PhotoModel;
}
