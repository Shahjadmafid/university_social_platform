import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class PostFirestoreService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final FirebaseAuth _auth = FirebaseAuth.instance;

  Future<void> createPost({
    required String text,
  }) async {
    final user = _auth.currentUser;

    if (user == null) {
      throw Exception("User not logged in");
    }

    // users collection থেকে User Information আনছি
    final userDoc = await _firestore
        .collection("users")
        .doc(user.uid)
        .get();

    if (!userDoc.exists) {
      throw Exception("User data not found");
    }

    final userData = userDoc.data()!;

    await _firestore.collection("posts").add({
      // User Information
      "uid": user.uid,
      "fullName": userData["fullName"],
      "profileImage": userData["profileImage"],

      // Post Information
      "postText": text,
      "createdAt": FieldValue.serverTimestamp(),

      // Media
      "imageUrl": "",
      "videoUrl": "",

      // Statistics
      "likes": 0,
      "comments": 0,
      "shares": 0,
    });
  }
}import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class PostFirestoreService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final FirebaseAuth _auth = FirebaseAuth.instance;

  Future<void> createPost({
    required String text,
  }) async {
    final user = _auth.currentUser;

    if (user == null) {
      throw Exception("User not logged in");
    }

    // Get User Data
    final userDoc = await _firestore
        .collection("users")
        .doc(user.uid)
        .get();

    if (!userDoc.exists) {
      throw Exception("User profile not found");
    }

    final userData = userDoc.data()!;

    await _firestore.collection("posts").add({
      // User Information
      "uid": user.uid,
      "fullName": userData["fullName"] ?? "",
      "profileImage": userData["profileImage"] ?? "",
      "university": userData["university"] ?? "",
      "department": userData["department"] ?? "",
      "batch": userData["batch"] ?? "",
      "isVerified": userData["isVerified"] ?? false,

      // Post Information
      "postText": text,
      "imageUrl": "",
      "videoUrl": "",

      // Like System
      "likedBy": {},
      "likeCount": 0,

      // Comment System
      "commentCount": 0,

      // Share System
      "shareCount": 0,

      // Time
      "createdAt": FieldValue.serverTimestamp(),
    });
  }
}