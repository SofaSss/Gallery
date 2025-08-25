part of '../data.dart';

class HashtagService {
  final db = cfs.FirebaseFirestore.instance;

  Future<void> addHashtagsToPost(String postId, List<String>? hashtags) async {
    final postHashtags = <String, dynamic>{
      ApiConstants.hashtags: hashtags,
    };

    await db.collection(ApiConstants.posts).doc(postId).set(
          postHashtags,
          cfs.SetOptions(merge: true),
        );
  }

  Future<List<String>?> getHashtagsByPostId(String postId) async {
    final doc = await db.collection(ApiConstants.posts).doc(postId).get();
    final data = doc.data() as Map<String, dynamic>;
    return List.from(data[ApiConstants.hashtags]);
  }
}
