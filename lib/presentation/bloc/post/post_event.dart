import 'package:equatable/equatable.dart';
import '../../../domain/entities/post.dart';

abstract class PostEvent extends Equatable {
  const PostEvent();

  @override
  List<Object?> get props => [];
}

class LoadPostsEvent extends PostEvent {}

class CreatePostEvent extends PostEvent {
  final Post post;

  const CreatePostEvent(this.post);

  @override
  List<Object?> get props => [post];
}

class ToggleLikePostEvent extends PostEvent {
  final String postId;

  const ToggleLikePostEvent(this.postId);

  @override
  List<Object?> get props => [postId];
}
