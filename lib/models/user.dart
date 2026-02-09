class User {
  final String id;
  final String name;
  final String email;
  final String avatarUrl;
  
  User({
    required this.id,
    required this.name,
    required this.email,
    required this.avatarUrl,
  });
  
  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      id: json['id']?.toString() ?? '',
      name: json['name'] ?? 'John Doe',
      email: json['email'] ?? 'user@example.com',
      avatarUrl: json['avatar'] ?? 'https://i.pravatar.cc/150?img=1',
    );
  }
}