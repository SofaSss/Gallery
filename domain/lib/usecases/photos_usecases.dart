part of 'usecases_part.dart';

class PhotoUseCase {
  final PhotoRepository photoRepository;
  final AuthRepository authRepository;
  final UserRepository userRepository;

  PhotoUseCase({
    required this.photoRepository,
    required this.authRepository,
    required this.userRepository,
  });

  Future<List<PhotoModel>> getPhotos({
    bool? newPhotos,
    bool? popularPhotos,
    int? page,
    int? limit,
    String? name,
    int? userId,
  }) async {
    return await photoRepository.getPhotos(
      newPhotos: newPhotos,
      popularPhotos: popularPhotos,
      page: page,
      limit: limit,
      name: name,
      userId: userId,
    );
  }

  Future<List<PhotoModel>> getPhotosForCurrentUser({
    int? page,
    int? limit,
    int? userId,
  }) async {
    return await photoRepository.getPhotos(
      page: page,
      limit: limit,
      userId: userId,
    );
  }

  Future<PhotoModel> getPhotoById({
    required String id,
  }) async {
    final photo = await photoRepository.getPhotoById(id: id.toString());

    if (photo.user != null) {
      final userId = photo.user!.split('/').last;

      final user = await userRepository.getUserById(
        id: userId,
      );

      return PhotoModel(
        id: photo.id,
        name: photo.name,
        dateCreate: photo.dateCreate,
        description: photo.description,
        newPhoto: photo.newPhoto,
        popularPhoto: photo.popularPhoto,
        image: photo.image,
        user: user.username,
      );
    } else {
      return photo;
    }
  }

  Future<ImageModel?> imageForPost({
    required File file,
    String? name,
    int? id,
  }) async {
    final request = await photoRepository.imageForPost(
      file: file,
    );
    return request;
  }

  Future<void> postPhoto({
    required File file,
    String? name,
    DateTime? dateCreate,
    String? description,
    String? image,
  }) async {
    final image = await imageForPost(file: file);
    await photoRepository.postPhoto(
      name: name,
      dateCreate: dateCreate,
      description: description,
      image: '${ApiConstants.baseUrl}api/media_objects/${image!.id}/',
    );
  }
}

