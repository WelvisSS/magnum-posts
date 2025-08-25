import '../entities/post_entity.dart';
import '../repositories/post_details_repository.dart';

class GetPostDetailsUseCase {
  final PostDetailsRepository repository;

  GetPostDetailsUseCase({required this.repository});

  Future<PostEntity> call(int id) {
    return repository.getPostDetails(id);
  }
}
