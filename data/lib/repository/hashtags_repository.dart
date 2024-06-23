part of '../data.dart';

class HashtagsRepositoryIml implements HashtagsRepository {
  final HashtagService service;

  HashtagsRepositoryIml({required this.service});

  @override
  Future<void> addHashtagsToPost({
    required String postId,
    List<String>? hashtags,
  }) async {
    await service.addHashtagsToPost(
      postId,
      hashtags,
    );
  }

  @override
  Future<List<String>?> getHashtags({
    required String postId,
  }) async {
    return await service.getHashtagsByPostId(postId);
  }
}
