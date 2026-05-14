import 'package:flutter/material.dart';
import '../../../../presentation/widgets/auth_required_sheet.dart';
import '../../../../../core/services/auth_service.dart';

class StarRatingInput extends StatelessWidget {
  final int rating;
  final ValueChanged<int> onChanged;

  const StarRatingInput({super.key, required this.rating, required this.onChanged});

  @override
  Widget build(BuildContext context) {
    final user = AuthService().currentUser;
    final isGuest = user == null || user.isAnonymous;

    return Row(
      mainAxisSize: MainAxisSize.min,
      children: List.generate(5, (i) {
        final star = i + 1;
        return GestureDetector(
          onTap: () {
            if (isGuest) {
              AuthRequiredSheet.show(context); // ← показываем sheet
              return;
            }
            onChanged(star);
          },
          child: Icon(
            star <= rating ? Icons.star : Icons.star_border,
            color: isGuest ? Colors.white24 : Colors.amber, // ← серые если гость
            size: 24,
          ),
        );
      }),
    );
  }
}

class StarRatingDisplay extends StatelessWidget {
  final int rating;
  const StarRatingDisplay({super.key, required this.rating});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: List.generate(5, (i) {
        return Icon(
          i < rating ? Icons.star : Icons.star_border,
          color: Colors.amber,
          size: 16,
        );
      }),
    );
  }
}