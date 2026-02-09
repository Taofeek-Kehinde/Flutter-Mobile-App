// import 'dart:convert';
// import 'package:http/http.dart' as http;
import '../models/user.dart';
import 'storage_service.dart';

class AuthService {
  final StorageService storageService;
  
  AuthService({required this.storageService});
  
  Future<User> login(String email, String password) async {
    // Mock API call - in real app, replace with actual API
    await Future.delayed(const Duration(seconds: 1));
    
    if (email == 'test@example.com' && password == 'password123') {
      final user = User(
        id: '1',
        name: 'Test User',
        email: email,
        avatarUrl: 'https://i.pravatar.cc/150?img=1',
      );
      
      await storageService.saveUser(user);
      await storageService.saveToken('mock-jwt-token');
      
      return user;
    } else {
      throw Exception('Invalid credentials');
    }
  }
  
  Future<void> logout() async {
    await storageService.clearAll();
  }
  
  Future<User?> getCurrentUser() async {
    return await storageService.getUser();
  }
  
  Future<bool> isLoggedIn() async {
    final token = await storageService.getToken();
    return token != null;
  }
}