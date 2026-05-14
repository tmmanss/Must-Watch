import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:timeago/timeago.dart' as timeago;

import '../../core/services/auth_service.dart';
import '../../domain/entities/media_detail.dart';
import '../../domain/entities/review_model.dart';
import '../../domain/entities/watch_item.dart';
import '../viewmodels/details_viewmodel.dart';
import '../viewmodels/review_viewmodel.dart';
import '../viewmodels/watchlist_viewmodel.dart';

class DetailsView extends StatefulWidget {
  final int id;
  final String mediaType;

  const DetailsView({
    super.key,
    required this.id,
    required this.mediaType,
  });

  @override
  State<DetailsView> createState() => _DetailsViewState();
}

class _DetailsViewState extends State<DetailsView> {
  final TextEditingController _controller = TextEditingController();
  int _selectedRating = 0;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context
          .read<DetailsViewModel>()
          .fetchDetail(widget.id, widget.mediaType);
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  // ─── helpers ────────────────────────────────────────────────────────────────

  Color _avatarColor(String name) {
    const colors = [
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

  WatchItem _toWatchItem(MediaDetail detail) => WatchItem(
        id: detail.id,
        title: detail.title,
        posterPath: detail.posterPath,
        mediaType: detail.mediaType,
        year: detail.year,
      );

  // ─── build ──────────────────────────────────────────────────────────────────

  @override
  Widget build(BuildContext context) {
    final vm = context.watch<DetailsViewModel>();

    if (vm.isLoading) {
      return Scaffold(
        appBar: AppBar(),
        body: const Center(child: CircularProgressIndicator()),
      );
    }

    if (vm.error != null) {
      return Scaffold(
        appBar: AppBar(),
        body: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(Icons.cloud_off, color: Colors.redAccent, size: 48),
              const SizedBox(height: 12),
              Text(
                vm.error!.message,
                style: const TextStyle(color: Colors.white70),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 16),
              FilledButton.icon(
                onPressed: () =>
                    vm.fetchDetail(widget.id, widget.mediaType),
                icon: const Icon(Icons.refresh),
                label: const Text('Retry'),
              ),
            ],
          ),
        ),
      );
    }

    final detail = vm.detail;
    if (detail == null) return const SizedBox.shrink();

    return _DetailsContent(
      detail: detail,
      controller: _controller,
      selectedRating: _selectedRating,
      onRatingChanged: (r) => setState(() => _selectedRating = r),
      onRatingReset: () => setState(() => _selectedRating = 0),
      avatarColor: _avatarColor,
      initials: _initials,
      toWatchItem: _toWatchItem,
    );
  }
}

// ─── Main content widget ────────────────────────────────────────────────────

class _DetailsContent extends StatelessWidget {
  final MediaDetail detail;
  final TextEditingController controller;
  final int selectedRating;
  final ValueChanged<int> onRatingChanged;
  final VoidCallback onRatingReset;
  final Color Function(String) avatarColor;
  final String Function(String) initials;
  final WatchItem Function(MediaDetail) toWatchItem;

  const _DetailsContent({
    required this.detail,
    required this.controller,
    required this.selectedRating,
    required this.onRatingChanged,
    required this.onRatingReset,
    required this.avatarColor,
    required this.initials,
    required this.toWatchItem,
  });

  @override
  Widget build(BuildContext context) {
    final reviewVM = context.read<ReviewViewModel>();
    final user = AuthService().currentUser;
    final watchVM = context.watch<WatchlistViewModel>();
    final watchItem = toWatchItem(detail);
    final isSaved = watchVM.isInWatchlist(detail.id);

    final backdropUrl = detail.backdropPath != null
        ? 'https://image.tmdb.org/t/p/w780${detail.backdropPath}'
        : null;
    final posterUrl = detail.posterPath != null
        ? 'https://image.tmdb.org/t/p/w500${detail.posterPath}'
        : null;

    return Scaffold(
      body: CustomScrollView(
        slivers: [
          // ── Backdrop / sliver app bar ───────────────────────────────────────
          SliverAppBar(
            expandedHeight: 240,
            pinned: true,
            actions: [
              IconButton(
                icon: Icon(
                  isSaved ? Icons.bookmark : Icons.bookmark_border,
                  color: isSaved ? Colors.amber : Colors.white,
                ),
                onPressed: () => watchVM.toggle(watchItem),
              ),
            ],
            flexibleSpace: FlexibleSpaceBar(
              title: Text(
                detail.title,
                style: const TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.bold,
                  shadows: [Shadow(blurRadius: 4, color: Colors.black)],
                ),
              ),
              background: backdropUrl != null
                  ? Image.network(
                      backdropUrl,
                      fit: BoxFit.cover,
                      errorBuilder: (_, __, ___) =>
                          Container(color: Colors.grey[900]),
                    )
                  : Container(color: Colors.grey[900]),
            ),
          ),

          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // ── Poster + Meta row ────────────────────────────────────────
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Poster
                      ClipRRect(
                        borderRadius: BorderRadius.circular(10),
                        child: posterUrl != null
                            ? Image.network(
                                posterUrl,
                                width: 110,
                                height: 165,
                                fit: BoxFit.cover,
                                errorBuilder: (_, __, ___) => Container(
                                  width: 110,
                                  height: 165,
                                  color: Colors.grey[800],
                                  child: const Icon(Icons.broken_image),
                                ),
                              )
                            : Container(
                                width: 110,
                                height: 165,
                                color: Colors.grey[800],
                                child: const Icon(Icons.movie),
                              ),
                      ),
                      const SizedBox(width: 16),

                      // Meta
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              detail.title,
                              style: const TextStyle(
                                fontSize: 20,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            const SizedBox(height: 6),
                            _MetaRow(
                              label: detail.mediaType == 'movie'
                                  ? 'Movie'
                                  : 'TV Show',
                              value: detail.year ?? '—',
                            ),
                            if (detail.status != null)
                              _MetaRow(
                                  label: 'Status', value: detail.status!),
                            if (detail.runtimeText != null)
                              _MetaRow(
                                  label: 'Runtime',
                                  value: detail.runtimeText!),
                            if (detail.numberOfSeasons != null)
                              _MetaRow(
                                label: 'Seasons',
                                value:
                                    '${detail.numberOfSeasons} seasons · ${detail.numberOfEpisodes ?? '?'} ep',
                              ),
                            const SizedBox(height: 8),
                            _RatingBadge(voteAverage: detail.voteAverage),
                            if (detail.voteCount != null)
                              Padding(
                                padding: const EdgeInsets.only(top: 4),
                                child: Text(
                                  '${detail.voteCount} votes',
                                  style: const TextStyle(
                                      color: Colors.white38, fontSize: 12),
                                ),
                              ),
                          ],
                        ),
                      ),
                    ],
                  ),

                  // ── Genres ──────────────────────────────────────────────────
                  if (detail.genres.isNotEmpty) ...[
                    const SizedBox(height: 14),
                    Wrap(
                      spacing: 8,
                      runSpacing: 4,
                      children: detail.genres
                          .map((g) => Chip(
                                label: Text(g,
                                    style: const TextStyle(fontSize: 12)),
                                padding: EdgeInsets.zero,
                                materialTapTargetSize:
                                    MaterialTapTargetSize.shrinkWrap,
                                backgroundColor:
                                    Colors.deepPurple.withValues(alpha: 0.35),
                              ))
                          .toList(),
                    ),
                  ],

                  // ── Overview ────────────────────────────────────────────────
                  if (detail.overview != null &&
                      detail.overview!.isNotEmpty) ...[
                    const SizedBox(height: 18),
                    const Text(
                      'Overview',
                      style: TextStyle(
                          fontSize: 17, fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      detail.overview!,
                      style: const TextStyle(
                          color: Colors.white70, height: 1.5),
                    ),
                  ],

                  // ── Reviews ─────────────────────────────────────────────────
                  const SizedBox(height: 24),
                  const Text(
                    'Reviews',
                    style: TextStyle(
                        fontSize: 17, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 8),

                  _ReviewInput(
                    controller: controller,
                    selectedRating: selectedRating,
                    onRatingChanged: onRatingChanged,
                    itemId: detail.id,
                    user: user,
                    reviewVM: reviewVM,
                    onRatingReset: onRatingReset,
                  ),

                  StreamBuilder<List<ReviewModel>>(
                    stream: reviewVM.getReviews(detail.id),
                    builder: (context, snapshot) {
                      if (snapshot.connectionState ==
                          ConnectionState.waiting) {
                        return const Padding(
                          padding: EdgeInsets.all(32),
                          child:
                              Center(child: CircularProgressIndicator()),
                        );
                      }
                      if (snapshot.hasError) {
                        return _ReviewError(
                            error: snapshot.error.toString());
                      }

                      final reviews = snapshot.data ?? [];
                      if (reviews.isEmpty) {
                        return const Padding(
                          padding: EdgeInsets.all(32),
                          child: Center(
                            child: Text(
                              'No reviews yet. Be the first!',
                              style:
                                  TextStyle(color: Colors.white38),
                            ),
                          ),
                        );
                      }

                      return Column(
                        children: reviews
                            .map((r) => _ReviewCard(
                                  review: r,
                                  reviewVM: reviewVM,
                                  itemId: detail.id,
                                  avatarColor: avatarColor,
                                  initials: initials,
                                ))
                            .toList(),
                      );
                    },
                  ),

                  const SizedBox(height: 32),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ─── Small reusable sub-widgets ─────────────────────────────────────────────

class _MetaRow extends StatelessWidget {
  final String label;
  final String value;
  const _MetaRow({required this.label, required this.value});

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
                style: const TextStyle(color: Colors.white38)),
            TextSpan(text: value),
          ],
        ),
      ),
    );
  }
}

class _RatingBadge extends StatelessWidget {
  final double? voteAverage;
  const _RatingBadge({this.voteAverage});

  @override
  Widget build(BuildContext context) {
    final text =
        voteAverage != null ? voteAverage!.toStringAsFixed(1) : '—';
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
        const Text(' / 10',
            style: TextStyle(color: Colors.white38, fontSize: 13)),
      ],
    );
  }
}

class _ReviewInput extends StatelessWidget {
  final TextEditingController controller;
  final int selectedRating;
  final ValueChanged<int> onRatingChanged;
  final VoidCallback onRatingReset;
  final int itemId;
  final dynamic user;
  final ReviewViewModel reviewVM;

  const _ReviewInput({
    required this.controller,
    required this.selectedRating,
    required this.onRatingChanged,
    required this.onRatingReset,
    required this.itemId,
    required this.user,
    required this.reviewVM,
  });

  @override
  Widget build(BuildContext context) {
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
              const Text('Your rating: ',
                  style:
                      TextStyle(color: Colors.white70, fontSize: 13)),
              _StarRatingInput(
                  rating: selectedRating, onChanged: onRatingChanged),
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
                ),
              ),
              IconButton(
                icon: const Icon(Icons.send,
                    color: Colors.deepPurpleAccent),
                onPressed: () {
                  if (controller.text.trim().isEmpty) return;
                  if (user == null) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                          content: Text('Please login first')),
                    );
                    return;
                  }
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

class _ReviewError extends StatelessWidget {
  final String error;
  const _ReviewError({required this.error});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(24),
      child: Center(
        child: Column(
          children: [
            const Icon(Icons.cloud_off, color: Colors.redAccent, size: 36),
            const SizedBox(height: 8),
            Text('Failed to load reviews',
                style: TextStyle(color: Colors.red[300])),
          ],
        ),
      ),
    );
  }
}

class _ReviewCard extends StatelessWidget {
  final ReviewModel review;
  final ReviewViewModel reviewVM;
  final int itemId;
  final Color Function(String) avatarColor;
  final String Function(String) initials;

  const _ReviewCard({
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
              _StarRatingInput(
                rating: editRating,
                onChanged: (r) =>
                    setDialogState(() => editRating = r),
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
                    Text(review.user,
                        style: const TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 14)),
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
          const SizedBox(height: 8),
          Text(review.text,
              style:
                  const TextStyle(fontSize: 14, height: 1.4)),
          if (isOwner)
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                IconButton(
                  icon: const Icon(Icons.edit,
                      size: 18, color: Colors.white54),
                  onPressed: () => _editReview(context),
                ),
                IconButton(
                  icon: const Icon(Icons.delete,
                      size: 18, color: Colors.white54),
                  onPressed: () =>
                      reviewVM.deleteReview(itemId, review.id),
                ),
              ],
            ),
        ],
      ),
    );
  }
}

// ─── Star rating widgets ────────────────────────────────────────────────────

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
