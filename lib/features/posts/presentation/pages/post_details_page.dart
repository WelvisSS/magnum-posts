import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../injection_container.dart' as di;
import '../bloc/details/post_details_bloc.dart';
import '../bloc/details/post_details_event.dart';
import '../bloc/details/post_details_state.dart';
import '../widgets/post_details_content.dart';

class PostDetailsPage extends StatelessWidget {
  final int postId;

  const PostDetailsPage({super.key, required this.postId});

  @override
  Widget build(BuildContext context) {
    return BlocProvider<PostDetailsBloc>(
      create: (_) =>
          di.sl<PostDetailsBloc>()..add(FetchPostDetailsEvent(postId)),
      child: Scaffold(
        appBar: AppBar(title: const Text('Detalhes do Post')),
        body: BlocBuilder<PostDetailsBloc, PostDetailsState>(
          builder: (context, state) {
            if (state is PostDetailsLoading) {
              return const Center(child: CircularProgressIndicator());
            } else if (state is PostDetailsLoaded) {
              return PostDetailsContent(post: state.post);
            } else if (state is PostDetailsError) {
              return Center(child: Text('Erro: ${state.message}'));
            } else {
              return const SizedBox.shrink();
            }
          },
        ),
      ),
    );
  }
}
