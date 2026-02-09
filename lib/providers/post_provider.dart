import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';
import '../services/api_service.dart';
import '../models/post.dart';
import '../models/api_response.dart';

class PostNotifier extends StateNotifier<ApiResponse<List<Post>>> {
  final ApiService apiService;
  
  PostNotifier(this.apiService) : super(ApiResponse.loading()) {
    loadPosts();
  }
  
  Future<void> loadPosts() async {
    state = ApiResponse.loading();
    
    try {
      final posts = await apiService.getPosts();
      state = ApiResponse.success(posts);
    } catch (e) {
      state = ApiResponse.error(e.toString());
    }
  }
  
  Future<void> addPost(Post post) async {
    try {
      await apiService.createPost(post);
      await loadPosts(); // Refresh the list
    } catch (e) {
      state = ApiResponse.error(e.toString());
    }
  }
  
  Future<void> updateExistingPost(String id, Post post) async {
    try {
      await apiService.updatePost(id, post);
      await loadPosts(); // Refresh the list
    } catch (e) {
      state = ApiResponse.error(e.toString());
    }
  }
  
  Future<void> deletePost(String id) async {
    try {
      await apiService.deletePost(id);
      await loadPosts(); // Refresh the list
    } catch (e) {
      state = ApiResponse.error(e.toString());
    }
  }
}

final apiServiceProvider = Provider<ApiService>((ref) {
  return ApiService();
});

final postProvider = StateNotifierProvider<PostNotifier, ApiResponse<List<Post>>>((ref) {
  final apiService = ref.watch(apiServiceProvider);
  return PostNotifier(apiService);
});