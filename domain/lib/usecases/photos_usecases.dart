part of 'usecases_part.dart';

class PhotoUseCase {
  final PhotoRepository photoRepository;
  final AuthRepository authRepository;
  final UserRepository userRepository;


  PhotoUseCase( {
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
  }) async {
    return await photoRepository.getPhotos(
      newPhotos,
      popularPhotos,
      page,
      limit,
      name,
    );
  }

  Future<PhotoModel> getPhotoById({
    required String id,
  }) async {
    final photo = await photoRepository.getPhotoById(id: id.toString());

    if (photo.user != null) {
      final userId = photo.user!.split('/').last;

      final user = await userRepository.getUserById(id: userId);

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
}
