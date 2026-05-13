import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../core/services/error_service.dart';
import '../viewmodels/movie_viewmodel.dart';
import '../widgets/movie_section.dart';

class MoviesTab extends StatefulWidget {
  const MoviesTab({super.key});

  @override
  State<MoviesTab> createState() => _MoviesTabState();
}

class _MoviesTabState extends State<MoviesTab> {
  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<MovieViewModel>().fetchAll();
    });
  }

  @override
  Widget build(BuildContext context) {
    final vm = context.watch<MovieViewModel>();
    if (vm.error != null) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        ErrorService.show(context, vm.error!);
      });
    }
    if (vm.isLoading) {
      return const Center(child: CircularProgressIndicator());
    }

    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          MovieSection(
            title: 'Trending',
            movies: vm.trending,
          ),
          MovieSection(
            title: 'Popular',
            movies: vm.popular,
          ),
          MovieSection(
            title: 'Top Rated',
            movies: vm.topRated,
          ),
        ],
      ),
    );
  }
}