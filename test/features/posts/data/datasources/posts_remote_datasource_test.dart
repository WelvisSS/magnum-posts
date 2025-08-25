import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:magnum_posts/features/posts/data/datasources/posts_remote_datasource.dart';
import 'package:magnum_posts/features/posts/data/models/post_model.dart';
import 'package:mocktail/mocktail.dart';

class MockDio extends Mock implements Dio {}

void main() {
  late MockDio mockDio;
  late PostsRemoteDataSourceImpl dataSource;

  setUp(() {
    mockDio = MockDio();
    dataSource = PostsRemoteDataSourceImpl(dio: mockDio);
  });

  group('PostsRemoteDataSourceImpl.fetchPosts', () {
    test(
      'faz GET /posts com _start e _limit e retorna lista vazia quando 200 + []',
      () async {
        const start = 0;
        const limit = 10;

        when(
          () => mockDio.get(
            any(),
            queryParameters: any(named: 'queryParameters'),
          ),
        ).thenAnswer(
          (_) async => Response(
            requestOptions: RequestOptions(path: '/posts'),
            statusCode: 200,
            data: <Map<String, dynamic>>[],
          ),
        );

        final result = await dataSource.fetchPosts(start: start, limit: limit);

        expect(result, isA<List<PostModel>>());
        expect(result, isEmpty);
        verify(
          () => mockDio.get(
            '/posts',
            queryParameters: {'_start': start, '_limit': limit},
          ),
        ).called(1);
        verifyNoMoreInteractions(mockDio);
      },
    );

    test('lança Exception quando statusCode != 200', () async {
      when(
        () =>
            mockDio.get(any(), queryParameters: any(named: 'queryParameters')),
      ).thenAnswer(
        (_) async => Response(
          requestOptions: RequestOptions(path: '/posts'),
          statusCode: 500,
          data: 'error',
        ),
      );

      expect(
        () => dataSource.fetchPosts(start: 0, limit: 5),
        throwsA(isA<Exception>()),
      );
    });

    test(
      'mapeia itens quando 200 + lista (ajuste os campos conforme seu PostModel.fromJson)',
      () async {
        const start = 0;
        const limit = 2;
        final payload = [
          {'id': 1, 'userId': 1, 'title': 'titulo', 'body': 'conteudo'},
          {'id': 2, 'userId': 1, 'title': 'titulo 2', 'body': 'conteudo 2'},
        ];

        when(
          () => mockDio.get(
            any(),
            queryParameters: any(named: 'queryParameters'),
          ),
        ).thenAnswer(
          (_) async => Response(
            requestOptions: RequestOptions(path: '/posts'),
            statusCode: 200,
            data: payload,
          ),
        );

        final result = await dataSource.fetchPosts(start: start, limit: limit);

        expect(result.length, 2);
        expect(result.first, isA<PostModel>());
      },
    );
  });
}
