import '../entities/post_entity.dart';

abstract class PostsRepository {
  /// retorna lista de posts começando em [start] com [limit] itens
  Future<List<PostEntity>> getPosts({required int start, required int limit});
}
