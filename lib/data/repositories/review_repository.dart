import 'package:cloud_firestore/cloud_firestore.dart';
import '../../domain/entities/review_model.dart';

class ReviewRepository {
  final FirebaseFirestore _firestore;

  ReviewRepository(this._firestore);

  CollectionReference _comments(int movieId) => _firestore
      .collection('reviews')
      .doc(movieId.toString())
      .collection('comments');

  Stream<List<ReviewModel>> getReviews(int movieId) {
    return _comments(movieId)
        .orderBy('createdAt', descending: true)
        .snapshots()
        .map(
          (snapshot) => snapshot.docs
              .map(
                (doc) => ReviewModel.fromMap(
                  doc.data() as Map<String, dynamic>,
                  doc.id,
                ),
              )
              .toList(),
        );
  }

  Future<void> addReview(int movieId, ReviewModel review) async {
    await _comments(movieId).add(review.toMap());
  }

  Future<void> deleteReview(int movieId, String reviewId) async {
    await _comments(movieId).doc(reviewId).delete();
  }

  Future<void> updateReview(
    int movieId,
    String reviewId,
    String newText,
    int newRating,
  ) async {
    await _comments(
      movieId,
    ).doc(reviewId).update({'text': newText, 'rating': newRating});
  }
}
