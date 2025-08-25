import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:magnum_posts/features/profile/data/datasources/profile_remote_data_source.dart';
import 'package:magnum_posts/features/profile/data/models/profile_model.dart';
import 'package:mocktail/mocktail.dart';

class MockFirebaseFirestore extends Mock implements FirebaseFirestore {}

class MockCollectionReference extends Mock
    implements CollectionReference<Map<String, dynamic>> {}

class MockDocumentReference extends Mock
    implements DocumentReference<Map<String, dynamic>> {}

class MockDocumentSnapshot extends Mock
    implements DocumentSnapshot<Map<String, dynamic>> {}

void main() {
  late MockFirebaseFirestore mockFirestore;
  late MockCollectionReference mockCollection;
  late MockDocumentReference mockDocument;
  late MockDocumentSnapshot mockSnapshot;
  late ProfileRemoteDataSourceImpl dataSource;

  setUp(() {
    mockFirestore = MockFirebaseFirestore();
    mockCollection = MockCollectionReference();
    mockDocument = MockDocumentReference();
    mockSnapshot = MockDocumentSnapshot();

    dataSource = ProfileRemoteDataSourceImpl(firestore: mockFirestore);
  });

  group('ProfileRemoteDataSource - fetchProfile', () {
    test('deve retornar ProfileModel quando o documento existir', () async {
      const uid = 'user123';
      final profileData = {
        'username': 'Test User',
        'imageUrl': 'http://test.com/img.png',
        'age': 25,
        'interests': ['flutter', 'dart'],
        'postsCount': 10,
      };

      when(
        () => mockFirestore.collection('profiles'),
      ).thenReturn(mockCollection);
      when(() => mockCollection.doc(uid)).thenReturn(mockDocument);
      when(() => mockDocument.get()).thenAnswer((_) async => mockSnapshot);
      when(() => mockSnapshot.exists).thenReturn(true);
      when(() => mockSnapshot.data()).thenReturn(profileData);

      final result = await dataSource.fetchProfile(uid);

      expect(result, isA<ProfileModel>());
      expect(result.uid, uid);
      expect(result.username, 'Test User');
      expect(result.postsCount, 10);
    });

    test('deve lançar Exception quando o documento não existir', () async {
      const uid = 'notfound';

      when(
        () => mockFirestore.collection('profiles'),
      ).thenReturn(mockCollection);
      when(() => mockCollection.doc(uid)).thenReturn(mockDocument);
      when(() => mockDocument.get()).thenAnswer((_) async => mockSnapshot);
      when(() => mockSnapshot.exists).thenReturn(false);

      expect(() => dataSource.fetchProfile(uid), throwsException);
    });
  });

  group('ProfileRemoteDataSource - saveProfile', () {
    test('deve lançar Exception se firestore falhar', () async {
      final profile = ProfileModel(
        uid: 'user123',
        username: 'Test User',
        imageUrl: 'http://test.com/img.png',
        age: 25,
        interests: ['flutter', 'dart'],
        postsCount: 10,
      );

      when(
        () => mockFirestore.collection('profiles'),
      ).thenReturn(mockCollection);
      when(() => mockCollection.doc(profile.uid)).thenReturn(mockDocument);
      when(
        () => mockDocument.set(any(), any()),
      ).thenThrow(Exception('Firestore error'));

      expect(() => dataSource.saveProfile(profile), throwsException);
    });
  });
}
