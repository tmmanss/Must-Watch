import 'package:flutter/material.dart';

class MetaRow extends StatelessWidget {
  final String label;
  final String value;

  const MetaRow({super.key, required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 3),
      child: RichText(
        text: TextSpan(
          style: const TextStyle(fontSize: 13),
          children: [
            TextSpan(
              text: '$label: ',
              style: const TextStyle(color: Colors.white38),
            ),
            TextSpan(text: value),
          ],
        ),
      ),
    );
  }
}

class RatingBadge extends StatelessWidget {
  final double? voteAverage;

  const RatingBadge({super.key, this.voteAverage});

  @override
  Widget build(BuildContext context) {
    final text = voteAverage != null ? voteAverage!.toStringAsFixed(1) : '—';
    final color = voteAverage == null
        ? Colors.grey
        : voteAverage! >= 7
        ? Colors.green
        : voteAverage! >= 5
        ? Colors.orange
        : Colors.red;

    return Row(
      children: [
        Icon(Icons.star_rounded, color: color, size: 20),
        const SizedBox(width: 4),
        Text(
          text,
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
            color: color,
          ),
        ),
        const Text(
          ' / 10',
          style: TextStyle(color: Colors.white38, fontSize: 13),
        ),
      ],
    );
  }
}
