import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../domain/usecases/get_post_details.dart';
import 'post_details_event.dart';
import 'post_details_state.dart';

class PostDetailsBloc extends Bloc<PostDetailsEvent, PostDetailsState> {
  final GetPostDetailsUseCase getPostDetails;

  PostDetailsBloc({required this.getPostDetails})
    : super(PostDetailsInitial()) {
    on<FetchPostDetailsEvent>(_onFetch);
  }

  Future<void> _onFetch(
    FetchPostDetailsEvent event,
    Emitter<PostDetailsState> emit,
  ) async {
    emit(PostDetailsLoading());
    try {
      final post = await getPostDetails(event.id);
      emit(PostDetailsLoaded(post));
    } catch (e) {
      emit(PostDetailsError(e.toString()));
    }
  }
}
