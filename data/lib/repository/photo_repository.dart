part of '../data.dart';

class PhotoRepositoryImpl implements PhotoRepository {
  final PhotosApi photosApi;

  PhotoRepositoryImpl({
    required this.photosApi,
  });

  @override
  Future<List<PhotoModel>> getPhotos(
    bool? newPhotos,
    bool? popularPhotos,
    int? page,
    int? limit,
    String? name,
  ) async {
    final response = await photosApi.getPhoto(
      newPhotos: newPhotos,
      popularPhotos: popularPhotos,
      page: page,
      limit: limit,
      name: name,
    );

    return response.data.map(
      (photo) {
        return photo.toModel();
      },
    ).toList();
  }

  @override
  Future<PhotoModel> getPhotoById({
    required String id,
  }) async {
    final response = await photosApi.getPhotoById(id: id);
    return response.toModel();
  }
}
