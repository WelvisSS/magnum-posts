import 'package:dio/dio.dart';

import '../models/post_model.dart';

abstract class PostDetailsRemoteDataSource {
  Future<PostModel> fetchPostDetails(int id);
}

class PostDetailsRemoteDataSourceImpl implements PostDetailsRemoteDataSource {
  final Dio dio;

  PostDetailsRemoteDataSourceImpl({required this.dio});

  @override
  Future<PostModel> fetchPostDetails(int id) async {
    final response = await dio.get('/posts/$id');

    if (response.statusCode == 200) {
      return PostModel.fromJson(response.data);
    } else {
      throw Exception(
        'Erro ao buscar detalhes do post: ${response.statusCode}',
      );
    }
  }
}
