import 'package:flutter/material.dart';

import '../../../../../core/services/auth_service.dart';
import '../../../viewmodels/review_viewmodel.dart';
import '../../../widgets/auth_required_sheet.dart';
import 'star_rating.dart';

class ReviewInput extends StatelessWidget {
  final TextEditingController controller;
  final int selectedRating;
  final ValueChanged<int> onRatingChanged;
  final VoidCallback onRatingReset;
  final int itemId;
  final ReviewViewModel reviewVM;

  const ReviewInput({
    super.key,
    required this.controller,
    required this.selectedRating,
    required this.onRatingChanged,
    required this.onRatingReset,
    required this.itemId,
    required this.reviewVM,
  });

  @override
  Widget build(BuildContext context) {
    final user = AuthService().currentUser;
    final isGuest = user == null || user.isAnonymous; // ← проверяем и анонимных

    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.grey[900],
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Text('Your rating: ', style: TextStyle(color: Colors.white70, fontSize: 13)),
              StarRatingInput(rating: selectedRating, onChanged: onRatingChanged),
            ],
          ),
          const SizedBox(height: 8),
          Row(
            children: [
              Expanded(
                child: TextField(
                  controller: controller,
                  decoration: const InputDecoration(
                    hintText: 'Write a review...',
                    border: InputBorder.none,
                  ),
                  maxLines: null,
                  onTap: isGuest
                      ? () => AuthRequiredSheet.show(context) // ← тап на поле тоже показывает sheet
                      : null,
                  readOnly: isGuest,
                ),
              ),
              IconButton(
                icon: const Icon(Icons.send, color: Colors.deepPurpleAccent),
                onPressed: () {
                  if (isGuest) {
                    AuthRequiredSheet.show(context);
                    return;
                  }
                  if (controller.text.trim().isEmpty) return;
                  reviewVM.addReview(
                    user.uid,
                    itemId,
                    controller.text.trim(),
                    user.displayName ?? user.email ?? 'User',
                    selectedRating,
                  );
                  controller.clear();
                  onRatingReset();
                },
              ),
            ],
          ),
        ],
      ),
    );
  }
}