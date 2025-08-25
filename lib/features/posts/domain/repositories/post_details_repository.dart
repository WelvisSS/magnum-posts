import '../entities/post_entity.dart';

abstract class PostDetailsRepository {
  Future<PostEntity> getPostDetails(int id);
}
