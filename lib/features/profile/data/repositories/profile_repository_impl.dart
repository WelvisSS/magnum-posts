import '../../domain/entities/profile.dart';
import '../../domain/repositories/profile_repository.dart';
import '../datasources/profile_remote_data_source.dart';
import '../models/profile_model.dart';

class ProfileRepositoryImpl implements ProfileRepository {
  final ProfileRemoteDataSource remote;

  ProfileRepositoryImpl({required this.remote});

  @override
  Future<ProfileEntity> getProfile(String uid) async {
    return await remote.fetchProfile(uid);
  }

  @override
  Future<void> updateProfile(ProfileEntity profile) async {
    final model = ProfileModel(
      uid: profile.uid,
      username: profile.username,
      imageUrl: profile.imageUrl,
      age: profile.age,
      interests: profile.interests,
      postsCount: profile.postsCount,
    );

    await remote.saveProfile(model);
  }
}
