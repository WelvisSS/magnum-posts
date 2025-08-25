import 'package:cloud_firestore/cloud_firestore.dart';

import '../models/profile_model.dart';

abstract class ProfileRemoteDataSource {
  Future<ProfileModel> fetchProfile(String uid);
  Future<void> saveProfile(ProfileModel profile);
}

class ProfileRemoteDataSourceImpl implements ProfileRemoteDataSource {
  final FirebaseFirestore firestore;

  ProfileRemoteDataSourceImpl({required this.firestore});

  @override
  Future<ProfileModel> fetchProfile(String uid) async {
    final doc = await firestore.collection('profiles').doc(uid).get();

    if (doc.exists) {
      return ProfileModel.fromJson(doc.data()!, uid);
    } else {
      throw Exception('Profile not found');
    }
  }

  @override
  Future<void> saveProfile(ProfileModel profile) async {
    try {
      await firestore
          .collection('profiles')
          .doc(profile.uid)
          .set(profile.toJson(), SetOptions(merge: true));
    } catch (e) {
      throw Exception('Failed to save profile: $e');
    }
  }
}
