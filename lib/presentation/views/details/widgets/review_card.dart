import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:timeago/timeago.dart' as timeago;

import '../../../../../core/services/auth_service.dart';
import '../../../../../domain/entities/review_model.dart';
import '../../../viewmodels/review_viewmodel.dart';
import 'star_rating.dart';

class ReviewCard extends StatelessWidget {
  final ReviewModel review;
  final ReviewViewModel reviewVM;
  final int itemId;
  final Color Function(String) avatarColor;
  final String Function(String) initials;

  const ReviewCard({
    super.key,
    required this.review,
    required this.reviewVM,
    required this.itemId,
    required this.avatarColor,
    required this.initials,
  });

  void _editReview(BuildContext context) {
    final editController = TextEditingController(text: review.text);
    int editRating = review.rating;

    showDialog(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setDialogState) => AlertDialog(
          title: const Text('Edit review'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              StarRatingInput(
                rating: editRating,
                onChanged: (r) => setDialogState(() => editRating = r),
              ),
              const SizedBox(height: 8),
              TextField(controller: editController),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => context.pop(ctx),
              child: const Text('Cancel'),
            ),
            TextButton(
              onPressed: () {
                reviewVM.updateReview(
                  itemId,
                  review.id,
                  editController.text.trim(),
                  editRating,
                );
                context.pop(ctx);
              },
              child: const Text('Save'),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final currentUser = AuthService().currentUser;
    final isOwner = currentUser?.uid == review.userId;

    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.grey[900],
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              CircleAvatar(
                radius: 18,
                backgroundColor: avatarColor(review.user),
                child: Text(
                  initials(review.user),
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 13,
                  ),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      review.user,
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 14,
                      ),
                    ),
                    Text(
                      timeago.format(review.createdAt),
                      style: const TextStyle(
                        color: Colors.white38,
                        fontSize: 11,
                      ),
                    ),
                  ],
                ),
              ),
              StarRatingDisplay(rating: review.rating),
            ],
          ),
          const SizedBox(height: 8),
          Text(review.text, style: const TextStyle(fontSize: 14, height: 1.4)),
          if (isOwner)
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                IconButton(
                  icon: const Icon(Icons.edit, size: 18, color: Colors.white54),
                  onPressed: () => _editReview(context),
                ),
                IconButton(
                  icon: const Icon(
                    Icons.delete,
                    size: 18,
                    color: Colors.white54,
                  ),
                  onPressed: () => reviewVM.deleteReview(itemId, review.id),
                ),
              ],
            ),
        ],
      ),
    );
  }
}
