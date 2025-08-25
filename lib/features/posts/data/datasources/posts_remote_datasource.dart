import 'package:dio/dio.dart';

import '../models/post_model.dart';

abstract class PostsRemoteDataSource {
  Future<List<PostModel>> fetchPosts({required int start, required int limit});
}

class PostsRemoteDataSourceImpl implements PostsRemoteDataSource {
  final Dio dio;

  PostsRemoteDataSourceImpl({required this.dio});

  @override
  Future<List<PostModel>> fetchPosts({
    required int start,
    required int limit,
  }) async {
    final response = await dio.get(
      '/posts',
      queryParameters: {'_start': start, '_limit': limit},
    );

    if (response.statusCode == 200) {
      final data = response.data as List;
      return data
          .map((e) => PostModel.fromJson(e as Map<String, dynamic>))
          .toList();
    } else {
      throw Exception('Failed to fetch posts: ${response.statusCode}');
    }
  }
}
