// blocs/posts/posts_bloc.dart
import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc_practice/repositories/posts_repository.dart';
import 'posts_event.dart';
import 'posts_state.dart';

class PostsBloc extends Bloc<PostsEvent, PostsState> {
  final PostsRepository postsRepository;

  PostsBloc(this.postsRepository) : super(PostsInitial()) {
    on<FetchPosts>((event, emit) async {
      emit(PostsLoading());
      try {
        final posts = await postsRepository.fetchPosts(
            limit: event.limit, skip: event.skip);

        emit(PostsLoaded(posts));
      } catch (e) {
        emit(PostsError(e.toString()));
      }
    });

    on<SearchPosts>((event, emit) async {
      emit(PostsLoading());
      try {
        final posts = await postsRepository.searchPosts(event.query);
        emit(PostsLoaded(posts));
      } catch (e) {
        emit(PostsError(e.toString()));
      }
    });

    on<SortPosts>((event, emit) async {
      emit(PostsLoading());
      try {
        final posts = await postsRepository.sortPosts(
            sortBy: event.sortBy, order: event.order);
        emit(PostsLoaded(posts));
      } catch (e) {
        emit(PostsError(e.toString()));
      }
    });
  }
}
