// screens/posts_screen.dart
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_bloc_practice/blocs/posts/posts_bloc.dart';
import 'package:flutter_bloc_practice/blocs/posts/posts_event.dart';
import 'package:flutter_bloc_practice/blocs/posts/posts_state.dart';
import '../repositories/posts_repository.dart';

class PostsScreen extends StatefulWidget {
  const PostsScreen({super.key});

  @override
  _PostsScreenState createState() => _PostsScreenState();
}

class _PostsScreenState extends State<PostsScreen> {
  final ScrollController _scrollController = ScrollController();
  int _skip = 0;
  final int _limit = 10;
  bool isFetching = false;

  @override
  void initState() {
    super.initState();
    context.read<PostsBloc>().add(FetchPosts(limit: _limit, skip: _skip));
    _scrollController.addListener(_onScroll);
  }

  void _onScroll() {
    if (_scrollController.position.pixels ==
            _scrollController.position.maxScrollExtent &&
        !isFetching) {
      setState(() {
        _skip += _limit;
        isFetching = true;
      });
      context.read<PostsBloc>().add(FetchPosts(limit: _limit, skip: _skip));
      setState(() {
        isFetching = false;
      });
    }
  }

  void _onSearch(String query) {
    context.read<PostsBloc>().add(SearchPosts(query));
  }

  void _onSort(String sortBy) {
    context.read<PostsBloc>().add(SortPosts(sortBy: sortBy, order: 'asc'));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: TextField(
          decoration: const InputDecoration(hintText: 'Search posts...'),
          onSubmitted: _onSearch,
        ),
        actions: [
          DropdownButton<String>(
            items: const [
              DropdownMenuItem(value: 'title', child: Text('Title')),
              DropdownMenuItem(value: 'views', child: Text('Views')),
            ],
            onChanged: (value) => _onSort(value ?? 'title'),
            hint: const Text('Sort by'),
          ),
        ],
      ),
      body: BlocBuilder<PostsBloc, PostsState>(
        builder: (context, state) {
          if (state is PostsLoading && _skip == 0) {
            return const Center(child: CircularProgressIndicator());
          } else if (state is PostsLoaded) {
            return ListView.builder(
              controller: _scrollController,
              itemCount: state.posts.length + (isFetching ? 1 : 0),
              itemBuilder: (context, index) {
                if (index == state.posts.length) {
                  return const Center(child: CircularProgressIndicator());
                }
                final post = state.posts[index];
                return Card(
                  margin:
                      const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
                  child: ListTile(
                    title: Text(post.title),
                    subtitle: Text(post.body),
                  ),
                );
              },
            );
          } else if (state is PostsError) {
            return Center(child: Text('Error: ${state.message}'));
          }
          return Container();
        },
      ),
    );
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }
}
