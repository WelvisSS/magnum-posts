import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../domain/usecases/get_posts.dart';
import 'posts_event.dart';
import 'posts_state.dart';

class PostsBloc extends Bloc<PostsEvent, PostsState> {
  final GetPostsUseCase getPosts;
  static const int _limit = 10;
  int _start = 0;

  PostsBloc({required this.getPosts}) : super(PostsInitial()) {
    on<FetchPostsEvent>(_onFetch);
  }

  Future<void> _onFetch(FetchPostsEvent event, Emitter<PostsState> emit) async {
    try {
      if (event.isRefresh) _start = 0;

      final currentPosts = state is PostsLoadSuccess
          ? (state as PostsLoadSuccess).posts
          : <dynamic>[];

      // mostra loader apenas no começo ou em refresh
      if (state is PostsInitial || (event.isRefresh && currentPosts.isEmpty)) {
        emit(PostsLoadInProgress());
      }

      final fetched = await getPosts.call(start: _start, limit: _limit);
      _start += fetched.length;

      final all = event.isRefresh ? fetched : [...currentPosts, ...fetched];
      final hasReachedMax = fetched.length < _limit;

      emit(PostsLoadSuccess(posts: all.cast(), hasReachedMax: hasReachedMax));
    } catch (e) {
      emit(PostsLoadFailure(e.toString()));
    }
  }
}
