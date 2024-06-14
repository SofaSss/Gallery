part of '../data.dart';

class PhotoRepositoryImpl implements PhotoRepository {
  final PhotosApi photosApi;

  PhotoRepositoryImpl({
    required this.photosApi,
  });

  @override
  Future<List<PhotoModel>> getPhotos({
    bool? newPhotos,
    bool? popularPhotos,
    int? page,
    int? limit,
    String? name,
    int? userId,
  }) async {
    final response = await photosApi.getPhoto(
      newPhotos: newPhotos,
      popularPhotos: popularPhotos,
      page: page,
      limit: limit,
      name: name,
      userId: userId,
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

  @override
  Future<ImageModel?> imageForPost({required File file}) async {
    final request = await photosApi.imageForPost(
      file,
    );
    return request.toImageModel();
  }

  @override
  Future<PhotoModel> postPhoto({
    int? id,
    String? name,
    DateTime? dateCreate,
    String? description,
    bool? newPhoto,
    bool? popularPhoto,
    String? image,
  }) async {
    final request = await photosApi.postPhoto(
      PostPhotoDto(
        name: name,
        description: description,
        dateCreate: dateCreate,
        image: image,
        newPhoto: true,
        popularPhoto: false,
      ),
    );
    return request.toModel();
  }
}
