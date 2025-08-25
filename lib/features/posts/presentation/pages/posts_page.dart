import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../injection_container.dart' as di;
import '../../../authentication/presentation/bloc/authentication/auth_bloc.dart';
import '../../../authentication/presentation/pages/auth/sign_in_page.dart';
import '../../../profile/presentation/pages/profile_page.dart';
import '../bloc/list/posts_bloc.dart';
import '../bloc/list/posts_event.dart';
import '../bloc/list/posts_state.dart';
import '../widgets/post_item.dart';

class PostsPage extends StatefulWidget {
  const PostsPage({super.key});

  @override
  State<PostsPage> createState() => _PostsPageState();
}

class _PostsPageState extends State<PostsPage> {
  late final ScrollController _scrollController;
  final Set<int> _expanded = {};
  late final PostsBloc _bloc;

  @override
  void initState() {
    super.initState();
    _bloc = di.sl<PostsBloc>();
    _scrollController = ScrollController()..addListener(_onScroll);
    _bloc.add(FetchPostsEvent());
  }

  @override
  void dispose() {
    _scrollController.removeListener(_onScroll);
    _scrollController.dispose();
    super.dispose();
  }

  void _onScroll() {
    if (!_scrollController.hasClients) return;
    final threshold = 200.0;
    final maxScroll = _scrollController.position.maxScrollExtent;
    final current = _scrollController.position.pixels;
    if (maxScroll - current <= threshold) {
      final state = _bloc.state;
      if (state is PostsLoadSuccess && !state.hasReachedMax) {
        _bloc.add(FetchPostsEvent());
      }
    }
  }

  void _onLogoutPressed() {
    // Dispara o evento de logout. O listener abaixo escuta LoggedOutState
    BlocProvider.of<AuthBloc>(context).add(LogOutEvent());
  }

  void _onProfilePressed() {
    final userCredential = FirebaseAuth.instance.currentUser;
    Navigator.of(context).push(
      MaterialPageRoute(builder: (_) => ProfilePage(uid: userCredential!.uid)),
    );
  }

  @override
  Widget build(BuildContext context) {
    // Prover o bloco localmente evita fechar globalmente (GetIt fornece factory).
    return BlocProvider<PostsBloc>.value(
      value: _bloc,
      child: BlocListener<AuthBloc, AuthState>(
        listener: (context, state) {
          if (state is LoggedOutState) {
            // substitui a rota atual pela tela de login
            Navigator.of(context).pushReplacement(
              MaterialPageRoute(builder: (_) => const SignIn()),
            );
          }
        },
        child: Scaffold(
          appBar: AppBar(
            leading: IconButton(
              onPressed: () => _onProfilePressed(),
              icon: CircleAvatar(
                backgroundColor: ThemeData.light().primaryColor,
                child: Icon(Icons.person, color: Colors.white),
              ),
            ),
            title: const Text('Posts'),
            actions: [
              IconButton(
                onPressed: _onLogoutPressed,
                icon: Icon(Icons.logout, color: ThemeData.light().primaryColor),
                tooltip: 'Log out',
              ),
            ],
          ),
          body: RefreshIndicator(
            onRefresh: () async {
              _bloc.add(FetchPostsEvent(isRefresh: true));
              await _bloc.stream.firstWhere((s) => s is! PostsLoadInProgress);
            },
            child: BlocBuilder<PostsBloc, PostsState>(
              builder: (context, state) {
                if (state is PostsInitial || state is PostsLoadInProgress) {
                  return const Center(child: CircularProgressIndicator());
                } else if (state is PostsLoadFailure) {
                  return Center(child: Text('Erro: ${state.error}'));
                } else if (state is PostsLoadSuccess) {
                  if (state.posts.isEmpty) {
                    return const Center(child: Text('Nenhum post encontrado'));
                  }

                  return ListView.builder(
                    controller: _scrollController,
                    itemCount:
                        state.posts.length + (state.hasReachedMax ? 0 : 1),
                    itemBuilder: (context, index) {
                      if (index >= state.posts.length) {
                        return const Padding(
                          padding: EdgeInsets.symmetric(vertical: 12),
                          child: Center(child: CircularProgressIndicator()),
                        );
                      }

                      final post = state.posts[index];
                      final isExpanded = _expanded.contains(post.id);

                      return PostItem(
                        post: post,
                        expanded: isExpanded,
                        onToggleExpanded: () {
                          setState(() {
                            if (isExpanded) {
                              _expanded.remove(post.id);
                            } else {
                              _expanded.add(post.id);
                            }
                          });
                        },
                      );
                    },
                  );
                } else {
                  return const SizedBox.shrink();
                }
              },
            ),
          ),
        ),
      ),
    );
  }
}
