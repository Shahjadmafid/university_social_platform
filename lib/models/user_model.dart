class UserModel {
  final String uid;
  final String fullName;
  final String email;
  final String university;
  final String department;
  final String batch;
  final String profileImage;
  final String bio;

  UserModel({
    required this.uid,
    required this.fullName,
    required this.email,
    required this.university,
    required this.department,
    required this.batch,
    required this.profileImage,
    required this.bio,
  });

  factory UserModel.fromMap(Map<String, dynamic> map) {
    return UserModel(
      uid: map['uid'] ?? '',
      fullName: map['fullName'] ?? '',
      email: map['email'] ?? '',
      university: map['university'] ?? '',
      department: map['department'] ?? '',
      batch: map['batch'] ?? '',
      profileImage: map['profileImage'] ?? '',
      bio: map['bio'] ?? '',
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'uid': uid,
      'fullName': fullName,
      'email': email,
      'university': university,
      'department': department,
      'batch': batch,
      'profileImage': profileImage,
      'bio': bio,
    };
  }
}