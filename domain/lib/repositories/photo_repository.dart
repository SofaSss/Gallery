part of '../domain.dart';

abstract class PhotoRepository {
  Future<List<PhotoModel>> getPhotos(
    bool? newPhotos,
    bool? popularPhotos,
    int? page,
    int? limit,
    String? name,
  );

  Future<PhotoModel> getPhotoById({
    required String id,
  });
}
