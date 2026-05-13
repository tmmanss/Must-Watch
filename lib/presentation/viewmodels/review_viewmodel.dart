import '../../data/repositories/review_repository.dart';
import '../../domain/entities/review_model.dart';
import 'base_viewmodel.dart';

class ReviewViewModel extends BaseViewModel {
  final ReviewRepository _repository;

  ReviewViewModel(this._repository);

  Stream<List<ReviewModel>> getReviews(int movieId) {
    return _repository.getReviews(movieId);
  }

  Future<void> addReview(
      String userId,
      int movieId,
      String text,
      String user,
      int rating,
      ) async {
    await execute(() async {
      final review = ReviewModel(
        id: '',
        userId: userId,
        text: text,
        user: user,
        rating: rating,
        createdAt: DateTime.now(),
      );

      await _repository.addReview(movieId, review);
    });
  }

  Future<void> deleteReview(int movieId, String reviewId) async {
    await execute(() async {
      await _repository.deleteReview(movieId, reviewId);
    });
  }

  Future<void> updateReview(
      int movieId,
      String reviewId,
      String text,
      int rating,
      ) async {
    await execute(() async {
      await _repository.updateReview(movieId, reviewId, text, rating);
    });
  }
}