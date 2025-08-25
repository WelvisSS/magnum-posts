abstract class PostsEvent {}

class FetchPostsEvent extends PostsEvent {
  final bool isRefresh;
  FetchPostsEvent({this.isRefresh = false});
}
