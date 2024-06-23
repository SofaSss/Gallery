part of '../data.dart';

class HashtagService {
  final cfs.FirebaseFirestore db = cfs.FirebaseFirestore.instance;

  Future<void> addHashtagsToPost(String postId, List<String>? hashtags) async {
    final postHashtags = <String, dynamic>{
      "hashtags": hashtags,
    };

    await db.collection("posts").doc(postId).set(
          postHashtags,
          cfs.SetOptions(merge: true),
        );
  }

  Future<List<String>?> getHashtagsByPostId(String postId) async {
    cfs.DocumentSnapshot doc = await db.collection("posts").doc(postId).get();
      Map<String, dynamic> data = doc.data() as Map<String, dynamic>;
      List<String> hashtags = List<String>.from(data['hashtags']);
      return hashtags;
    }

}

