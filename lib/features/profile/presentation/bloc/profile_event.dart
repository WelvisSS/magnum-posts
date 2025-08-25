import '../../domain/entities/profile.dart';

abstract class ProfileEvent {}

class FetchProfileEvent extends ProfileEvent {
  final String uid;
  FetchProfileEvent(this.uid);
}

class UpdateProfileEvent extends ProfileEvent {
  final ProfileEntity profile;
  UpdateProfileEvent(this.profile);
}
