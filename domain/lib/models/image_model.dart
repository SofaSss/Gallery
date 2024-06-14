part of '../domain.dart';

@freezed
class ImageModel with _$ImageModel{
  const factory ImageModel({
    required int id,
    required String name,
    String? file,
}) = _ImageModel;
}