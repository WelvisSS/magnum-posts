abstract class PostDetailsEvent {}

class FetchPostDetailsEvent extends PostDetailsEvent {
  final int id;
  FetchPostDetailsEvent(this.id);
}
