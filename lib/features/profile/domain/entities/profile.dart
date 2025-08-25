import 'package:equatable/equatable.dart';

class ProfileEntity extends Equatable {
  const ProfileEntity({
    required this.uid,
    required this.username,
    this.imageUrl,
    this.age,
    this.interests,
    this.postsCount = 0,
  });
  final String uid;
  final String username;
  final String? imageUrl;
  final int? age;
  final List<String>? interests;
  final int postsCount;

  @override
  List<Object?> get props => [
    uid,
    username,
    imageUrl,
    age,
    interests,
    postsCount,
  ];
}
