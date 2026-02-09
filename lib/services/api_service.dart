import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/post.dart';
import '../config/constants.dart';

class ApiService {
  final String baseUrl = ApiConstants.baseUrl;
  final Duration timeout = const Duration(seconds: 10);
  
  Future<List<Post>> getPosts() async {
    try {
      final response = await http
          .get(Uri.parse('$baseUrl/posts'))
          .timeout(timeout);
      
      if (response.statusCode == 200) {
        final List<dynamic> jsonList = json.decode(response.body);
        return jsonList.map((json) => Post.fromJson(json)).toList();
      } else {
        throw Exception('Failed to load posts: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Network error: $e');
    }
  }
  
  Future<Post> getPostById(String id) async {
    final response = await http
        .get(Uri.parse('$baseUrl/posts/$id'))
        .timeout(timeout);
    
    if (response.statusCode == 200) {
      return Post.fromJson(json.decode(response.body));
    } else {
      throw Exception('Failed to load post');
    }
  }
  
  Future<Post> createPost(Post post) async {
    final response = await http.post(
      Uri.parse('$baseUrl/posts'),
      headers: {'Content-Type': 'application/json'},
      body: json.encode(post.toJson()),
    ).timeout(timeout);
    
    if (response.statusCode == 201) {
      return Post.fromJson(json.decode(response.body));
    } else {
      throw Exception('Failed to create post');
    }
  }
  
  Future<Post> updatePost(String id, Post post) async {
    final response = await http.put(
      Uri.parse('$baseUrl/posts/$id'),
      headers: {'Content-Type': 'application/json'},
      body: json.encode(post.toJson()),
    ).timeout(timeout);
    
    if (response.statusCode == 200) {
      return Post.fromJson(json.decode(response.body));
    } else {
      throw Exception('Failed to update post');
    }
  }
  
  Future<void> deletePost(String id) async {
    final response = await http
        .delete(Uri.parse('$baseUrl/posts/$id'))
        .timeout(timeout);
    
    if (response.statusCode != 200) {
      throw Exception('Failed to delete post');
    }
  }
}