import 'package:cloud_firestore/cloud_firestore.dart'; // Adicione esta linha
import 'package:dio/dio.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:get_it/get_it.dart';
import 'package:internet_connection_checker_plus/internet_connection_checker_plus.dart';

import 'core/network/dio_client.dart';
import 'core/network/network_info.dart';
// Importe os arquivos do auth
import 'features/authentication/data/datasources/auth_remote_data_source.dart';
import 'features/authentication/data/repositories/auth_repository_impl.dart';
import 'features/authentication/domain/repositories/authentication_repository.dart';
import 'features/authentication/domain/usecases/check_verification_usecase.dart';
import 'features/authentication/domain/usecases/first_page_usecase.dart';
import 'features/authentication/domain/usecases/logout_usecase.dart';
import 'features/authentication/domain/usecases/sign_in_usecase.dart';
import 'features/authentication/domain/usecases/sign_up_usecase.dart';
import 'features/authentication/domain/usecases/verifiy_email_usecase.dart';
import 'features/authentication/presentation/bloc/authentication/auth_bloc.dart';
// Importe os arquivos do posts
import 'features/posts/data/datasources/post_details_remote_datasource.dart';
import 'features/posts/data/datasources/posts_remote_datasource.dart';
import 'features/posts/data/repositories/post_details_repository_impl.dart';
import 'features/posts/data/repositories/posts_repository_impl.dart';
import 'features/posts/domain/repositories/post_details_repository.dart';
import 'features/posts/domain/repositories/posts_repository.dart';
import 'features/posts/domain/usecases/get_post_details.dart';
import 'features/posts/domain/usecases/get_posts.dart';
import 'features/posts/presentation/bloc/details/post_details_bloc.dart';
import 'features/posts/presentation/bloc/list/posts_bloc.dart';
// Importe os arquivos do profile
import 'features/profile/data/datasources/profile_remote_data_source.dart';
import 'features/profile/data/repositories/profile_repository_impl.dart';
import 'features/profile/domain/repositories/profile_repository.dart';
import 'features/profile/domain/usecases/get_profile_usecase.dart';
import 'features/profile/domain/usecases/update_profile_usecase.dart';
import 'features/profile/presentation/bloc/profile_bloc.dart';

final sl = GetIt.instance;

Future<void> init() async {
  //! Features - posts

  // Bloc

  sl.registerFactory(
    () => AuthBloc(
      signInUseCase: sl(),
      signUpUseCase: sl(),
      firstPage: sl(),
      verifyEmailUseCase: sl(),
      checkVerificationUseCase: sl(),
      logOutUseCase: sl(),
    ),
  );
  // Bloc (factory para criar nova instância quando necessário)
  sl.registerFactory(() => PostsBloc(getPosts: sl()));
  sl.registerFactory(() => PostDetailsBloc(getPostDetails: sl()));

  // Profile Bloc
  sl.registerFactory(
    () => ProfileBloc(getProfileUseCase: sl(), updateProfileUseCase: sl()),
  );

  // Usecases
  //auth
  sl.registerLazySingleton(() => SignInUseCase(sl()));
  sl.registerLazySingleton(() => SignUpUseCase(sl()));
  sl.registerLazySingleton(() => FirstPageUseCase(sl()));
  sl.registerLazySingleton(() => VerifyEmailUseCase(sl()));
  sl.registerLazySingleton(() => CheckVerificationUseCase(sl()));
  sl.registerLazySingleton(() => LogOutUseCase(sl()));
  //posts
  sl.registerLazySingleton(() => GetPostsUseCase(repository: sl()));
  //details
  sl.registerLazySingleton(() => GetPostDetailsUseCase(repository: sl()));
  //profile
  sl.registerLazySingleton(() => GetProfileUseCase(sl()));
  sl.registerLazySingleton(() => UpdateProfileUseCase(sl()));

  // Repository

  sl.registerLazySingleton<AuthenticationRepository>(
    () => AuthenticationRepositoryImp(
      networkInfo: sl(),
      authRemoteDataSource: sl(),
    ),
  );
  sl.registerLazySingleton<PostsRepository>(
    () => PostsRepositoryImpl(remote: sl()),
  );

  sl.registerLazySingleton<PostDetailsRepository>(
    () => PostDetailsRepositoryImpl(remote: sl()),
  );

  sl.registerLazySingleton<ProfileRepository>(
    () => ProfileRepositoryImpl(remote: sl()),
  );

  // Datasources

  sl.registerLazySingleton<AuthRemoteDataSource>(
    () => AuthRemoteDataSourceImpl(
      auth: FirebaseAuth.instance,
      db: FirebaseFirestore.instance,
    ),
  );
  sl.registerLazySingleton<PostsRemoteDataSource>(
    () => PostsRemoteDataSourceImpl(dio: sl()),
  );

  sl.registerLazySingleton<PostDetailsRemoteDataSource>(
    () => PostDetailsRemoteDataSourceImpl(dio: sl()),
  );

  sl.registerLazySingleton<ProfileRemoteDataSource>(
    () => ProfileRemoteDataSourceImpl(firestore: sl()),
  );

  //! Core
  sl.registerLazySingleton<Dio>(() => DioClient().dio);
  sl.registerLazySingleton<NetworkInfo>(() => NetworkInfoImpl(sl()));

  //! External

  sl.registerLazySingleton(() => InternetConnection());
  sl.registerLazySingleton(() => FirebaseFirestore.instance);
}
