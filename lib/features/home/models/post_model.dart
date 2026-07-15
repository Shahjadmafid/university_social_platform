import 'package:cloud_firestore/cloud_firestore.dart';

class PostModel {
  final String id;
  final String uid;

  // User Information
  final String fullName;
  final String profileImage;
  final String university;
  final String department;
  final String batch;
  final bool isVerified;

  // Post Information
  final String postText;
  final String imageUrl;
  final String videoUrl;

  // Like Information
  final Map<String, dynamic> likedBy;
  final int likeCount;

  // Statistics
  final int commentCount;
  final int shareCount;

  // Time
  final Timestamp? createdAt;

  PostModel({
    required this.id,
    required this.uid,
    required this.fullName,
    required this.profileImage,
    required this.university,
    required this.department,
    required this.batch,
    required this.isVerified,
    required this.postText,
    required this.imageUrl,
    required this.videoUrl,
    required this.likedBy,
    required this.likeCount,
    required this.commentCount,
    required this.shareCount,
    required this.createdAt,
  });

  factory PostModel.fromFirestore(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;

    return PostModel(
      id: doc.id,
      uid: data["uid"] ?? "",
      fullName: data["fullName"] ?? "",
      profileImage: data["profileImage"] ?? "",
      university: data["university"] ?? "",
      department: data["department"] ?? "",
      batch: data["batch"] ?? "",
      isVerified: data["isVerified"] ?? false,
      postText: data["postText"] ?? "",
      imageUrl: data["imageUrl"] ?? "",
      videoUrl: data["videoUrl"] ?? "",
      likedBy: Map<String, dynamic>.from(
        data["likedBy"] ?? {},
      ),
      likeCount: data["likeCount"] ?? 0,
      commentCount: data["commentCount"] ?? 0,
      shareCount: data["shareCount"] ?? 0,
      createdAt: data["createdAt"],
    );
  }

  Map<String, dynamic> toMap() {
    return {
      "uid": uid,
      "fullName": fullName,
      "profileImage": profileImage,
      "university": university,
      "department": department,
      "batch": batch,
      "isVerified": isVerified,
      "postText": postText,
      "imageUrl": imageUrl,
      "videoUrl": videoUrl,
      "likedBy": likedBy,
      "likeCount": likeCount,
      "commentCount": commentCount,
      "shareCount": shareCount,
      "createdAt": createdAt,
    };
  }
}