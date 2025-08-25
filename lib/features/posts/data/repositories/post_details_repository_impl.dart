import '../../domain/entities/post_entity.dart';
import '../../domain/repositories/post_details_repository.dart';
import '../datasources/post_details_remote_datasource.dart';

class PostDetailsRepositoryImpl implements PostDetailsRepository {
  final PostDetailsRemoteDataSource remote;

  PostDetailsRepositoryImpl({required this.remote});

  @override
  Future<PostEntity> getPostDetails(int id) async {
    return await remote.fetchPostDetails(id);
  }
}
