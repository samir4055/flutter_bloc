// blocs/posts/posts_event.dart
import 'package:equatable/equatable.dart';

abstract class PostsEvent extends Equatable {
  @override
  List<Object> get props => [];
}

class FetchPosts extends PostsEvent {
  final int limit;
  final int skip;

  FetchPosts({this.limit = 10, this.skip = 0});
}

class SearchPosts extends PostsEvent {
  final String query;

  SearchPosts(this.query);

  @override
  List<Object> get props => [query];
}

class SortPosts extends PostsEvent {
  final String sortBy;
  final String order;

  SortPosts({this.sortBy = 'title', this.order = 'asc'});

  @override
  List<Object> get props => [sortBy, order];
}
