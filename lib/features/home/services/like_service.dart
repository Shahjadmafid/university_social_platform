import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class LikeService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final FirebaseAuth _auth = FirebaseAuth.instance;

  Future<void> toggleLike(String postId) async {
    final user = _auth.currentUser;

    if (user == null) {
      throw Exception("User not logged in");
    }

    final postRef = _firestore.collection("posts").doc(postId);

    await _firestore.runTransaction((transaction) async {
      final snapshot = await transaction.get(postRef);

      if (!snapshot.exists) {
        throw Exception("Post not found");
      }

      final data = snapshot.data() as Map<String, dynamic>;

      Map<String, dynamic> likedBy = {};

      if (data["likedBy"] != null) {
        likedBy = Map<String, dynamic>.from(data["likedBy"]);
      }

      int likeCount = data["likeCount"] ?? 0;

      if (likedBy.containsKey(user.uid)) {
        likedBy.remove(user.uid);

        if (likeCount > 0) {
          likeCount--;
        }
      } else {
        likedBy[user.uid] = true;
        likeCount++;
      }

      transaction.update(postRef, {
        "likedBy": likedBy,
        "likeCount": likeCount,
      });
    });
  }

  bool isLiked(Map<String, dynamic> likedBy) {
    final user = _auth.currentUser;

    if (user == null) {
      return false;
    }

    return likedBy.containsKey(user.uid);
  }
}