import '../../domain/entities/post_entity.dart';
import '../../domain/repositories/posts_repository.dart';
import '../datasources/posts_remote_datasource.dart';

class PostsRepositoryImpl implements PostsRepository {
  final PostsRemoteDataSource remote;

  PostsRepositoryImpl({required this.remote});

  @override
  Future<List<PostEntity>> getPosts({
    required int start,
    required int limit,
  }) async {
    // Em repositório você pode tratar erros, caching, combinar fontes, etc.
    final models = await remote.fetchPosts(start: start, limit: limit);
    // PostModel já é um Post via herança; retorno como entidade (domain).
    return models;
  }
}
