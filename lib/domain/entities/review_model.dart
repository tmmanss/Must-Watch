// lib/domain/entities/review_model.dart

class ReviewModel {
  final String id;
  final String userId;
  final String text;
  final String user;
  final int rating;
  final DateTime createdAt;

  ReviewModel({
    required this.id,
    required this.userId,
    required this.text,
    required this.user,
    required this.rating,
    required this.createdAt,
  });

  factory ReviewModel.fromMap(Map<String, dynamic> map, String docId) {
    return ReviewModel(
      id: docId,
      userId: map['userId'],
      text: map['text'] ?? '',
      user: map['user'] ?? 'Anonymous',
      rating: (map['rating'] ?? 0) as int,
      createdAt: map['createdAt'] != null
          ? (map['createdAt']).toDate()
          : DateTime.now(),
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'userId': userId,
      'text': text,
      'user': user,
      'rating': rating,
      'createdAt': createdAt,
    };
  }
}
