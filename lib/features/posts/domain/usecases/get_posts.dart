import '../entities/post_entity.dart';
import '../repositories/posts_repository.dart';

class GetPostsUseCase {
  final PostsRepository repository;

  GetPostsUseCase({required this.repository});

  Future<List<PostEntity>> call({required int start, required int limit}) {
    return repository.getPosts(start: start, limit: limit);
  }
}
