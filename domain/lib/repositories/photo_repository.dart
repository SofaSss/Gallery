part of '../domain.dart';

abstract class PhotoRepository {
  Future<List<PhotoModel>> getPhotos({
    bool? newPhotos,
    bool? popularPhotos,
    int? page,
    int? limit,
    String? name,
    int? userId,
  });

  Future<PhotoModel> getPhotoById({
    required String id,
  });

  Future<ImageModel?> imageForPost({
    required File file,
  });

  Future<PhotoModel> postPhoto({
    String? name,
    DateTime? dateCreate,
    String? description,
    String? image,
  });
}
