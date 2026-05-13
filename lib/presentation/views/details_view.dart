import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:timeago/timeago.dart' as timeago;
import '../../core/services/auth_service.dart';
import '../../domain/entities/review_model.dart';
import '../../domain/entities/watch_item.dart';
import '../viewmodels/review_viewmodel.dart';
import '../viewmodels/watchlist_viewmodel.dart';

class DetailsView extends StatefulWidget {
  final WatchItem item;

  const DetailsView({super.key, required this.item});

  @override
  State<DetailsView> createState() => _DetailsViewState();
}

class _DetailsViewState extends State<DetailsView> {
  final TextEditingController _controller = TextEditingController();
  int _selectedRating = 0;

  @override
  void initState() {
    super.initState();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Color _avatarColor(String name) {
    final colors = [
      Colors.deepPurple,
      Colors.indigo,
      Colors.teal,
      Colors.orange,
      Colors.pink,
      Colors.cyan,
      Colors.green,
    ];
    return colors[name.codeUnitAt(0) % colors.length];
  }

  String _initials(String name) {
    final parts = name.trim().split(' ');
    if (parts.length >= 2) return '${parts[0][0]}${parts[1][0]}'.toUpperCase();
    return name.isNotEmpty ? name[0].toUpperCase() : '?';
  }

  @override
  Widget build(BuildContext context) {
    final vm = context.read<ReviewViewModel>();
    final user = AuthService().currentUser;
    final watchVM = context.watch<WatchlistViewModel>();
    final isSaved = watchVM.isInWatchlist(widget.item.id);
    final imageUrl = 'https://image.tmdb.org/t/p/w500${widget.item.posterPath}';

    return Scaffold(
      appBar: AppBar(
        title: Text(widget.item.title),
        actions: [
          IconButton(
            icon: Icon(isSaved ? Icons.check : Icons.add, size: 28),
            onPressed: () => watchVM.toggle(widget.item),
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Image.network(
              imageUrl,
              errorBuilder: (_, __, ___) => Container(
                height: 200,
                color: Colors.grey[800],
                child: const Center(child: Icon(Icons.broken_image)),
              ),
            ),

            Padding(
              padding: const EdgeInsets.all(12),
              child: Text(
                widget.item.title,
                style: const TextStyle(
                    fontSize: 22, fontWeight: FontWeight.bold),
              ),
            ),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              child: Text(
                '${widget.item.mediaType} • ${widget.item.year ?? ''}',
                style: const TextStyle(color: Colors.white60),
              ),
            ),

            const SizedBox(height: 20),

            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 12),
              child: Text(
                'Reviews',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
            ),

            const SizedBox(height: 8),

            _buildInputSection(vm, user),

            StreamBuilder<List<ReviewModel>>(
              stream: vm.getReviews(widget.item.id),
              builder: (context, snapshot) {
                // Loading
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const Padding(
                    padding: EdgeInsets.all(32),
                    child: Center(child: CircularProgressIndicator()),
                  );
                }

                // Error
                if (snapshot.hasError) {
                  return Padding(
                    padding: const EdgeInsets.all(24),
                    child: Center(
                      child: Column(
                        children: [
                          const Icon(Icons.cloud_off,
                              color: Colors.redAccent, size: 36),
                          const SizedBox(height: 8),
                          Text(
                            'Failed to load reviews',
                            style: TextStyle(color: Colors.red[300]),
                          ),
                          TextButton(
                            onPressed: () => setState(() {}),
                            child: const Text('Retry'),
                          ),
                        ],
                      ),
                    ),
                  );
                }

                final reviews = snapshot.data ?? [];

                if (reviews.isEmpty) {
                  return const Padding(
                    padding: EdgeInsets.all(32),
                    child: Center(
                      child: Text(
                        'No reviews yet. Be the first!',
                        style: TextStyle(color: Colors.white38),
                      ),
                    ),
                  );
                }

                return ListView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: reviews.length,
                  itemBuilder: (context, index) {
                    return _buildReviewCard(reviews[index], vm);
                  },
                );
              },
            ),

            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }

  Widget _buildInputSection(ReviewViewModel vm, dynamic user,) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 12),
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
              const Text('Your rating: ',
                  style: TextStyle(color: Colors.white70, fontSize: 13)),
              _StarRatingInput(
                rating: _selectedRating,
                onChanged: (r) => setState(() => _selectedRating = r),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Row(
            children: [
              Expanded(
                child: TextField(
                  controller: _controller,
                  decoration: const InputDecoration(
                    hintText: 'Write a review...',
                    border: InputBorder.none,
                  ),
                  maxLines: null,
                ),
              ),
              IconButton(
                icon: const Icon(Icons.send, color: Colors.deepPurpleAccent),
                onPressed: () {
                  if (_controller.text.trim().isEmpty) return;

                  if (user == null) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('Please login first'),
                      ),
                    );
                    return;
                  }

                  if (user == null) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('Please login first'),
                      ),
                    );
                    return;
                  }

                  vm.addReview(
                    user.uid,
                    widget.item.id,
                    _controller.text.trim(),
                    user.displayName ?? user.email ?? 'User',
                    _selectedRating,
                  );

                  _controller.clear();

                  setState(() => _selectedRating = 0);
                },
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildReviewCard(ReviewModel review, ReviewViewModel vm) {
    final currentUser = AuthService().currentUser;
    final isOwner = currentUser?.uid == review.userId;
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.grey[900],
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (isOwner)
            Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              CircleAvatar(
                radius: 18,
                backgroundColor: _avatarColor(review.user),
                child: Text(
                  _initials(review.user),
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
                          fontWeight: FontWeight.bold, fontSize: 14),
                    ),
                    Text(
                      timeago.format(review.createdAt),
                      style: const TextStyle(
                          color: Colors.white38, fontSize: 11),
                    ),
                  ],
                ),
              ),
              _StarRatingDisplay(rating: review.rating),
            ],
          ),
          const SizedBox(height: 10),
          Text(review.text,
              style: const TextStyle(fontSize: 14, height: 1.4)),
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              IconButton(
                icon: const Icon(Icons.edit,
                    size: 18, color: Colors.white54),
                onPressed: () => _editReview(review, vm),
              ),
              IconButton(
                icon: const Icon(Icons.delete,
                    size: 18, color: Colors.white54),
                onPressed: () =>
                    vm.deleteReview(widget.item.id, review.id),
              ),
            ],
          ),
        ],
      ),
    );
  }

  void _editReview(ReviewModel review, ReviewViewModel vm) {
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
              _StarRatingInput(
                rating: editRating,
                onChanged: (r) => setDialogState(() => editRating = r),
              ),
              const SizedBox(height: 8),
              TextField(controller: editController),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(ctx),
              child: const Text('Cancel'),
            ),
            TextButton(
              onPressed: () {
                vm.updateReview(
                  widget.item.id,
                  review.id,
                  editController.text.trim(),
                  editRating,
                );
                Navigator.pop(ctx);
              },
              child: const Text('Save'),
            ),
          ],
        ),
      ),
    );
  }
}

class _StarRatingInput extends StatelessWidget {
  final int rating;
  final ValueChanged<int> onChanged;

  const _StarRatingInput({required this.rating, required this.onChanged});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: List.generate(5, (i) {
        final star = i + 1;
        return GestureDetector(
          onTap: () => onChanged(star),
          child: Icon(
            star <= rating ? Icons.star : Icons.star_border,
            color: Colors.amber,
            size: 24,
          ),
        );
      }),
    );
  }
}

class _StarRatingDisplay extends StatelessWidget {
  final int rating;

  const _StarRatingDisplay({required this.rating});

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