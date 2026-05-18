import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../domain/entities/media_detail.dart';
import '../../../domain/entities/review_model.dart';
import '../../../domain/entities/media_info.dart';
import '../../viewmodels/details_viewmodel.dart';
import '../../viewmodels/review_viewmodel.dart';
import '../../viewmodels/watchlist_viewmodel.dart';
import '../../widgets/media_status_sheet.dart';
import 'widgets/review_card.dart';
import 'widgets/review_input.dart';
import 'widgets/meta_info.dart';

class DetailsView extends StatefulWidget {
  final int id;
  final String mediaType;

  const DetailsView({super.key, required this.id, required this.mediaType});

  @override
  State<DetailsView> createState() => _DetailsViewState();
}

class _DetailsViewState extends State<DetailsView> {
  final TextEditingController _reviewController = TextEditingController();
  int _selectedRating = 0;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<DetailsViewModel>().fetchDetail(widget.id, widget.mediaType);
    });
  }

  @override
  void dispose() {
    _reviewController.dispose();
    super.dispose();
  }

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

  MediaInfo _toWatchItem(MediaDetail detail) => MediaInfo(
    id: detail.id,
    title: detail.title,
    posterPath: detail.posterPath,
    mediaType: detail.mediaType,
    year: detail.year,
    addedAt: DateTime.now(),
    updatedAt: DateTime.now(),
  );

  @override
  Widget build(BuildContext context) {
    final detailsVM = context.watch<DetailsViewModel>();

    if (detailsVM.isLoading) {
      return Scaffold(
        appBar: AppBar(),
        body: const Center(child: CircularProgressIndicator()),
      );
    }

    if (detailsVM.error != null) {
      return Scaffold(
        appBar: AppBar(),
        body: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(Icons.cloud_off, color: Colors.redAccent, size: 48),
              const SizedBox(height: 12),
              Text(
                detailsVM.error!.message,
                style: const TextStyle(color: Colors.white70),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 16),
              FilledButton.icon(
                onPressed: () =>
                    detailsVM.fetchDetail(widget.id, widget.mediaType),
                icon: const Icon(Icons.refresh),
                label: const Text('Retry'),
              ),
            ],
          ),
        ),
      );
    }

    final detail = detailsVM.detail;
    if (detail == null) return const SizedBox.shrink();

    return _DetailsContent(
      detail: detail,
      reviewController: _reviewController,
      selectedRating: _selectedRating,
      onRatingChanged: (r) => setState(() => _selectedRating = r),
      onRatingReset: () => setState(() => _selectedRating = 0),
      avatarColor: _avatarColor,
      initials: _initials,
      toWatchItem: _toWatchItem,
    );
  }
}

class _DetailsContent extends StatelessWidget {
  final MediaDetail detail;
  final TextEditingController reviewController;
  final int selectedRating;
  final ValueChanged<int> onRatingChanged;
  final VoidCallback onRatingReset;
  final Color Function(String) avatarColor;
  final String Function(String) initials;
  final MediaInfo Function(MediaDetail) toWatchItem;

  const _DetailsContent({
    required this.detail,
    required this.reviewController,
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
          SliverAppBar(
            expandedHeight: 240,
            pinned: true,
            actions: [
              IconButton(
                icon: Icon(
                  isSaved ? Icons.bookmark : Icons.bookmark_border,
                  color: isSaved ? Colors.amber : Colors.white,
                ),
                onPressed: () => WatchStatusSheet.show(
                  context,
                  vm: watchVM,
                  item: watchItem,
                ),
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
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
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
                            MetaRow(
                              label: detail.mediaType == 'movie'
                                  ? 'Movie'
                                  : 'TV Show',
                              value: detail.year ?? '—',
                            ),
                            if (detail.status != null)
                              MetaRow(label: 'Status', value: detail.status!),
                            if (detail.runtimeText != null)
                              MetaRow(
                                label: 'Runtime',
                                value: detail.runtimeText!,
                              ),
                            if (detail.numberOfSeasons != null)
                              MetaRow(
                                label: 'Seasons',
                                value:
                                    '${detail.numberOfSeasons} seasons · ${detail.numberOfEpisodes ?? '?'} ep',
                              ),
                            const SizedBox(height: 8),
                            RatingBadge(voteAverage: detail.voteAverage),
                            if (detail.voteCount != null)
                              Padding(
                                padding: const EdgeInsets.only(top: 4),
                                child: Text(
                                  '${detail.voteCount} votes',
                                  style: const TextStyle(
                                    color: Colors.white38,
                                    fontSize: 12,
                                  ),
                                ),
                              ),
                          ],
                        ),
                      ),
                    ],
                  ),

                  if (detail.genres.isNotEmpty) ...[
                    const SizedBox(height: 14),
                    Wrap(
                      spacing: 8,
                      runSpacing: 4,
                      children: detail.genres
                          .map(
                            (g) => Chip(
                              label: Text(
                                g,
                                style: const TextStyle(fontSize: 12),
                              ),
                              padding: EdgeInsets.zero,
                              materialTapTargetSize:
                                  MaterialTapTargetSize.shrinkWrap,
                              backgroundColor: Colors.deepPurple.withValues(
                                alpha: 0.35,
                              ),
                            ),
                          )
                          .toList(),
                    ),
                  ],

                  if (detail.overview != null &&
                      detail.overview!.isNotEmpty) ...[
                    const SizedBox(height: 18),
                    const Text(
                      'Overview',
                      style: TextStyle(
                        fontSize: 17,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      detail.overview!,
                      style: const TextStyle(
                        color: Colors.white70,
                        height: 1.5,
                      ),
                    ),
                  ],

                  const SizedBox(height: 24),
                  const Text(
                    'Reviews',
                    style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 8),

                  ReviewInput(
                    controller: reviewController,
                    selectedRating: selectedRating,
                    onRatingChanged: onRatingChanged,
                    onRatingReset: onRatingReset,
                    itemId: detail.id,
                    reviewVM: reviewVM,
                  ),

                  StreamBuilder<List<ReviewModel>>(
                    stream: reviewVM.getReviews(detail.id),
                    builder: (context, snapshot) {
                      if (snapshot.connectionState == ConnectionState.waiting) {
                        return const Padding(
                          padding: EdgeInsets.all(32),
                          child: Center(child: CircularProgressIndicator()),
                        );
                      }
                      if (snapshot.hasError) {
                        return Padding(
                          padding: const EdgeInsets.all(24),
                          child: Center(
                            child: Column(
                              children: [
                                const Icon(
                                  Icons.cloud_off,
                                  color: Colors.redAccent,
                                  size: 36,
                                ),
                                const SizedBox(height: 8),
                                Text(
                                  'Failed to load reviews',
                                  style: TextStyle(color: Colors.red[300]),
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

                      return Column(
                        children: reviews
                            .map(
                              (r) => ReviewCard(
                                review: r,
                                reviewVM: reviewVM,
                                itemId: detail.id,
                                avatarColor: avatarColor,
                                initials: initials,
                              ),
                            )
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
