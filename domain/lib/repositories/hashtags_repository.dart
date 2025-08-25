part of '../domain.dart';

abstract class HashtagsRepository {
  Future<void> addHashtagsToPost({
    required String postId,
    List<String>? hashtags,
  });

  Future<List<String>?> getHashtags({
    required String postId,
  });
}
