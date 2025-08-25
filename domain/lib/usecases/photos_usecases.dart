part of 'usecases_part.dart';

class PhotoUseCase {
  final PhotoRepository photoRepository;
  final AuthRepository authRepository;
  final UserRepository userRepository;
  final HashtagsRepository hashtagsRepository;

  PhotoUseCase({
    required this.photoRepository,
    required this.authRepository,
    required this.userRepository,
    required this.hashtagsRepository,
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
    late List<String>? hashTags;

    if (photo.user != null) {
      final userId = photo.user!.lastSegment;

      final user = await userRepository.getUserById(
        id: userId,
      );

      try {
        hashTags = await hashtagsRepository.getHashtags(
          postId: photo.id.toString(),
        );
      } catch (_) {
        hashTags = [];
      }

      return PhotoModel(
        id: photo.id,
        name: photo.name,
        dateCreate: photo.dateCreate,
        description: photo.description,
        newPhoto: photo.newPhoto,
        popularPhoto: photo.popularPhoto,
        image: photo.image,
        hashTags: hashTags,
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
    List<String>? hashTags,
    String? name,
    DateTime? dateCreate,
    String? description,
    String? image,
  }) async {
    final image = await imageForPost(file: file);

    final photo = await photoRepository.postPhoto(
      name: name,
      dateCreate: dateCreate,
      description: description,
      image: '${ApiConstants.baseUrl}api/media_objects/${image!.id}/',
    );

    if (hashTags != null) {
      addHashtags(
        postId: photo.id.toString(),
        hashtags: hashTags,
      );
    }
  }

  Future<void> addHashtags({
    required String postId,
    List<String>? hashtags,
  }) async {
    await hashtagsRepository.addHashtagsToPost(
      postId: postId,
      hashtags: hashtags,
    );
  }

  Future<List<String>?> getHashtags({
    required String postId,
  }) async {
    final hashTags = await hashtagsRepository.getHashtags(
      postId: postId,
    );
    if (hashTags != null) {
      return hashTags;
    }
    return null;
  }
}
