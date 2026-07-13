import 'package:cloud_firestore/cloud_firestore.dart';

class FirestoreService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  /// Save User Information
  Future<void> saveUser({
    required String uid,
    required String name,
    required String email,
    required String university,
    required String department,
    required String batch,
  }) async {
    await _firestore.collection('users').doc(uid).set({
      'uid': uid,
      'name': name,
      'email': email,
      'university': university,
      'department': department,
      'batch': batch,
      'profileImage': '',
      'bio': '',
      'createdAt': FieldValue.serverTimestamp(),
    });
  }

  /// Get User Information
  Future<DocumentSnapshot<Map<String, dynamic>>> getUser(
    String uid,
  ) async {
    return await _firestore.collection('users').doc(uid).get();
  }

  /// Update User Information
  Future<void> updateUser({
    required String uid,
    required Map<String, dynamic> data,
  }) async {
    await _firestore.collection('users').doc(uid).update(data);
  }
}