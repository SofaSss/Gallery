part of 'usecases_part.dart';


class PhotoUseCase {
  final PhotoRepository photoRepository;

  PhotoUseCase({
    required this.photoRepository,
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
}
