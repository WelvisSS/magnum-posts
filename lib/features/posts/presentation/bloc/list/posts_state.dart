import '../../../domain/entities/post_entity.dart';

abstract class PostsState {}

class PostsInitial extends PostsState {}

class PostsLoadInProgress extends PostsState {}

class PostsLoadSuccess extends PostsState {
  final List<PostEntity> posts;
  final bool hasReachedMax;

  PostsLoadSuccess({required this.posts, required this.hasReachedMax});
}

class PostsLoadFailure extends PostsState {
  final String error;
  PostsLoadFailure(this.error);
}
