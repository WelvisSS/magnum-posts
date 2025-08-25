import '../../domain/entities/profile.dart';

class ProfileModel extends ProfileEntity {
  const ProfileModel({
    required super.uid,
    required super.username,
    super.imageUrl,
    super.age,
    super.interests,
    super.postsCount = 0,
  });

  factory ProfileModel.fromJson(Map<String, dynamic> json, String uid) {
    return ProfileModel(
      uid: uid,
      username: json['username'] as String,
      imageUrl: json['imageUrl'] ?? "",
      age: json['age'] ?? 0,
      interests: (json['interests'] as List?)
          ?.map((e) => e.toString())
          .toList(),
      postsCount: json['postsCount'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'username': username,
      'imageUrl': imageUrl,
      'age': age,
      'interests': interests,
      'postsCount': postsCount,
    };
  }
}
