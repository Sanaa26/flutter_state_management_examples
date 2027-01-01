import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../domain/usecase/create_post.dart';
import '../../../domain/usecase/get_posts.dart';
import '../../../domain/usecase/toggle_like_post.dart';
import 'post_event.dart';
import 'post_state.dart';

class PostBloc extends Bloc<PostEvent, PostState> {
  final GetPosts getPosts;
  final CreatePost createPost;
  final ToggleLikePost toggleLikePost;

  PostBloc({
    required this.getPosts,
    required this.createPost,
    required this.toggleLikePost,
  }) : super(PostInitial()) {
    on<LoadPostsEvent>(_onLoadPosts);
    on<CreatePostEvent>(_onCreatePost);
    on<ToggleLikePostEvent>(_onToggleLikePost);
  }

  Future<void> _onLoadPosts(
    LoadPostsEvent event,
    Emitter<PostState> emit,
  ) async {
    emit(PostLoading());
    try {
      final posts = await getPosts();
      emit(PostLoaded(posts: posts));
    } catch (e) {
      emit(const PostError('Failed to load posts feed'));
    }
  }

  Future<void> _onCreatePost(
    CreatePostEvent event,
    Emitter<PostState> emit,
  ) async {
    if (state is PostLoaded) {
      final currentLoaded = state as PostLoaded;
      emit(currentLoaded.copyWith(isCreating: true));

      try {
        await createPost(event.post);
        final updatedPosts = await getPosts();
        emit(PostLoaded(posts: updatedPosts, isCreating: false));
      } catch (e) {
        emit(const PostError('Failed to publish post'));
      }
    }
  }

  Future<void> _onToggleLikePost(
    ToggleLikePostEvent event,
    Emitter<PostState> emit,
  ) async {
    try {
      await toggleLikePost(event.postId);
      final updatedPosts = await getPosts();
      emit(PostLoaded(posts: updatedPosts));
    } catch (e) {
      // Ignore background like failure
    }
  }
}
