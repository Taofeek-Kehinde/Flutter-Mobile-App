class Post {
  final String id;
  final String title;
  final String description;
  final String body;
  final String category;
  final DateTime createdAt;
  final String status;
  final String? imageUrl;
  
  Post({
    required this.id,
    required this.title,
    required this.description,
    required this.body,
    required this.category,
    required this.createdAt,
    required this.status,
    this.imageUrl,
  });
  
  factory Post.fromJson(Map<String, dynamic> json) {
    return Post(
      id: json['id']?.toString() ?? '',
      title: json['title'] ?? '',
      description: json['description'] ?? '',
      body: json['body'] ?? '',
      category: json['category'] ?? 'General',
      createdAt: DateTime.parse(json['createdAt'] ?? DateTime.now().toString()),
      status: json['status'] ?? 'active',
      imageUrl: json['imageUrl'],
    );
  }
  
  Map<String, dynamic> toJson() {
    return {
      'title': title,
      'description': description,
      'body': body,
      'category': category,
      'status': status,
    };
  }
}