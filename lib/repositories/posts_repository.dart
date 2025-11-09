// repositories/posts_repository.dart
import 'package:dio/dio.dart';
import '../models/post.dart';
import '../models/posts_response.dart';

class PostsRepository {
  final Dio _dio = Dio();

  Future<List<Post>> fetchPosts({int limit = 10, int skip = 0}) async {
    final response =
        await _dio.get('https://dummyjson.com/posts', queryParameters: {
      'limit': limit,
      'skip': skip,
    });
    final postsResponse = PostsResponse.fromJson(response.data);
    return postsResponse.posts;
  }

  Future<List<Post>> searchPosts(String query) async {
    final response =
        await _dio.get('https://dummyjson.com/posts/search', queryParameters: {
      'q': query,
    });
    final postsResponse = PostsResponse.fromJson(response.data);
    return postsResponse.posts;
  }

  Future<List<Post>> sortPosts(
      {String sortBy = 'title', String order = 'asc'}) async {
    final response =
        await _dio.get('https://dummyjson.com/posts', queryParameters: {
      'sortBy': sortBy,
      'order': order,
    });
    final postsResponse = PostsResponse.fromJson(response.data);
    return postsResponse.posts;
  }
}
