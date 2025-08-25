import '../../../domain/entities/post_entity.dart';

abstract class PostDetailsState {}

class PostDetailsInitial extends PostDetailsState {}

class PostDetailsLoading extends PostDetailsState {}

class PostDetailsLoaded extends PostDetailsState {
  final PostEntity post;
  PostDetailsLoaded(this.post);
}

class PostDetailsError extends PostDetailsState {
  final String message;
  PostDetailsError(this.message);
}
