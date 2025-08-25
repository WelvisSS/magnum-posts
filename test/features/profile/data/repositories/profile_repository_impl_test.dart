import 'package:flutter_test/flutter_test.dart';
import 'package:magnum_posts/features/profile/data/datasources/profile_remote_data_source.dart';
import 'package:magnum_posts/features/profile/data/models/profile_model.dart';
import 'package:magnum_posts/features/profile/data/repositories/profile_repository_impl.dart';
import 'package:magnum_posts/features/profile/domain/entities/profile.dart';
import 'package:mocktail/mocktail.dart';

class MockProfileRemoteDataSource extends Mock
    implements ProfileRemoteDataSource {}

// Cria um Fake de ProfileModel
class FakeProfileModel extends Fake implements ProfileModel {}

void main() {
  late MockProfileRemoteDataSource mockRemote;
  late ProfileRepositoryImpl repository;

  setUpAll(() {
    registerFallbackValue(FakeProfileModel());
  });

  setUp(() {
    mockRemote = MockProfileRemoteDataSource();
    repository = ProfileRepositoryImpl(remote: mockRemote);
  });

  group('ProfileRepositoryImpl', () {
    test('getProfile deve retornar ProfileEntity', () async {
      const uid = 'user123';
      final profileModel = ProfileModel(
        uid: uid,
        username: 'Test User',
        imageUrl: 'http://test.com/img.png',
        age: 25,
        interests: ['flutter', 'dart'],
        postsCount: 10,
      );

      when(
        () => mockRemote.fetchProfile(uid),
      ).thenAnswer((_) async => profileModel);

      final result = await repository.getProfile(uid);

      expect(result, isA<ProfileEntity>());
      expect(result.uid, uid);
      verify(() => mockRemote.fetchProfile(uid)).called(1);
    });

    test(
      'updateProfile deve chamar saveProfile com ProfileModel convertido',
      () async {
        final profileEntity = ProfileEntity(
          uid: 'user123',
          username: 'Test User',
          imageUrl: 'http://test.com/img.png',
          age: 25,
          interests: ['flutter', 'dart'],
          postsCount: 10,
        );

        when(() => mockRemote.saveProfile(any())).thenAnswer((_) async {});

        await repository.updateProfile(profileEntity);

        verify(
          () => mockRemote.saveProfile(any(that: isA<ProfileModel>())),
        ).called(1);
      },
    );
  });
}
