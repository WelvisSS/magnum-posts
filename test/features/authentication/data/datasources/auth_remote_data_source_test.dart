import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:magnum_posts/core/error/exceptions.dart';
import 'package:magnum_posts/features/authentication/data/datasources/auth_remote_data_source.dart';
import 'package:magnum_posts/features/authentication/data/models/sign_in_model.dart';
import 'package:magnum_posts/features/authentication/data/models/sign_up_model.dart';
import 'package:mocktail/mocktail.dart';

class MockFirebaseAuth extends Mock implements FirebaseAuth {}

class MockFirebaseFirestore extends Mock implements FirebaseFirestore {}

class MockUserCredential extends Mock implements UserCredential {}

class MockUser extends Mock implements User {}

class MockCollectionReference extends Mock
    implements CollectionReference<Map<String, dynamic>> {}

class MockDocumentReference extends Mock
    implements DocumentReference<Map<String, dynamic>> {}

void main() {
  late MockFirebaseAuth mockFirebaseAuth;
  late MockFirebaseFirestore mockFirestore;
  late AuthRemoteDataSourceImpl dataSource;

  setUp(() {
    mockFirebaseAuth = MockFirebaseAuth();
    mockFirestore = MockFirebaseFirestore();
    dataSource = AuthRemoteDataSourceImpl(
      auth: mockFirebaseAuth,
      db: mockFirestore,
    );
  });

  group('AuthRemoteDataSource - signUp', () {
    test(
      'deve retornar UserCredential quando cadastro for bem sucedido',
      () async {
        final mockUserCredential = MockUserCredential();
        final mockUser = MockUser();
        final mockCollection = MockCollectionReference();
        final mockDocument = MockDocumentReference();

        // Mock do user dentro do UserCredential
        when(() => mockUserCredential.user).thenReturn(mockUser);
        when(() => mockUser.uid).thenReturn('12345');

        // Mock do createUserWithEmailAndPassword
        when(
          () => mockFirebaseAuth.createUserWithEmailAndPassword(
            email: any(named: 'email'),
            password: any(named: 'password'),
          ),
        ).thenAnswer((_) async => mockUserCredential);

        // Mock do Firestore
        when(
          () => mockFirestore.collection('profiles'),
        ).thenReturn(mockCollection);
        when(() => mockCollection.doc('12345')).thenReturn(mockDocument);
        when(() => mockDocument.set(any())).thenAnswer((_) async {});

        final result = await dataSource.signUp(
          SignUpModel(
            email: 'new@test.com',
            password: '123456',
            repeatedPassword: '123456',
            name: 'User Test',
          ),
        );

        expect(result, equals(mockUserCredential));

        verify(
          () => mockFirebaseAuth.createUserWithEmailAndPassword(
            email: 'new@test.com',
            password: '123456',
          ),
        ).called(1);

        verify(() => mockFirestore.collection('profiles')).called(1);
        verify(() => mockCollection.doc('12345')).called(1);
        verify(() => mockDocument.set(any())).called(1);
      },
    );

    test('deve lançar WeekPassException quando senha for fraca', () async {
      when(
        () => mockFirebaseAuth.createUserWithEmailAndPassword(
          email: any(named: 'email'),
          password: any(named: 'password'),
        ),
      ).thenThrow(FirebaseAuthException(code: 'weak-password'));

      expect(
        () => dataSource.signUp(
          SignUpModel(
            email: 'weak@test.com',
            password: '123',
            repeatedPassword: '123',
            name: 'Weak User',
          ),
        ),
        throwsA(isA<WeekPassException>()),
      );
    });

    test(
      'deve lançar ExistedAccountException quando email já estiver em uso',
      () async {
        when(
          () => mockFirebaseAuth.createUserWithEmailAndPassword(
            email: any(named: 'email'),
            password: any(named: 'password'),
          ),
        ).thenThrow(FirebaseAuthException(code: 'email-already-in-use'));

        expect(
          () => dataSource.signUp(
            SignUpModel(
              email: 'exist@test.com',
              password: '123456',
              repeatedPassword: '123456',
              name: 'Exist User',
            ),
          ),
          throwsA(isA<ExistedAccountException>()),
        );
      },
    );
  });

  group('AuthRemoteDataSource - signIn', () {
    test(
      'deve retornar UserCredential quando login for bem sucedido',
      () async {
        final mockUserCredential = MockUserCredential();

        when(
          () => mockFirebaseAuth.signInWithEmailAndPassword(
            email: any(named: 'email'),
            password: any(named: 'password'),
          ),
        ).thenAnswer((_) async => mockUserCredential);

        final result = await dataSource.signIn(
          SignInModel(email: 'test@test.com', password: '123456'),
        );

        expect(result, equals(mockUserCredential));
        verify(
          () => mockFirebaseAuth.signInWithEmailAndPassword(
            email: 'test@test.com',
            password: '123456',
          ),
        ).called(1);
      },
    );

    test('deve lançar exceção quando login falhar', () async {
      when(
        () => mockFirebaseAuth.signInWithEmailAndPassword(
          email: any(named: 'email'),
          password: any(named: 'password'),
        ),
      ).thenThrow(FirebaseAuthException(code: 'user-not-found'));

      expect(
        () => dataSource.signIn(
          SignInModel(email: 'wrong@test.com', password: 'wrong'),
        ),
        throwsA(isA<ExistedAccountException>()),
      );
    });
  });
}
