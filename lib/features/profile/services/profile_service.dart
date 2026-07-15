import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class ProfileService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final FirebaseAuth _auth = FirebaseAuth.instance;

  Future<void> completeProfile({
    required String university,
    required String department,
    required String batch,
    required String studentId,
  }) async {
    final user = _auth.currentUser;

    if (user == null) {
      throw Exception("User not logged in");
    }

    await _firestore.collection("users").doc(user.uid).update({
      "university": university,
      "department": department,
      "batch": batch,
      "studentId": studentId,
      "profileImage": "",
      "coverImage": "",
      "bio": "",
      "isVerified": false,
      "role": "student",
    });
  }
}