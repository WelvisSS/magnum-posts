import '../entities/profile.dart';

abstract class ProfileRepository {
  Future<ProfileEntity> getProfile(String uid);
  Future<void> updateProfile(ProfileEntity profile);
}
