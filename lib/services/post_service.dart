import 'package:cloud_firestore/cloud_firestore.dart';

import '../models/post_model.dart';

class PostService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  /// Create New Post
  Future<void> createPost(PostModel post) async {
    await _firestore
        .collection('posts')
        .doc(post.postId)
        .set(post.toMap());
  }

  /// Get All Posts
  Stream<QuerySnapshot> getPosts() {
    return _firestore
        .collection('posts')
        .orderBy('createdAt', descending: true)
        .snapshots();
  }

  /// Delete Post
  Future<void> deletePost(String postId) async {
    await _firestore.collection('posts').doc(postId).delete();
  }

  /// Update Post
  Future<void> updatePost(
    String postId,
    Map<String, dynamic> data,
  ) async {
    await _firestore.collection('posts').doc(postId).update(data);
  }
}