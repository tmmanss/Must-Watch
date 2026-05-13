import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../viewmodels/tv_viewmodel.dart';
import '../widgets/tv_section.dart';

class TvTab extends StatefulWidget {
  const TvTab({super.key});

  @override
  State<TvTab> createState() => _TvTabState();
}

class _TvTabState extends State<TvTab> {
  @override
  void initState() {
    super.initState();
    context.read<TvViewModel>().fetchAll();
  }

  @override
  Widget build(BuildContext context) {
    final vm = context.watch<TvViewModel>();

    if (vm.isLoading) {
      return const Center(child: CircularProgressIndicator());
    }

    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          TvSection(
            title: 'Trending',
            tvList: vm.trending,
          ),
          TvSection(
            title: 'Popular',
            tvList: vm.popular,
          ),
          TvSection(
            title: 'Top Rated',
            tvList: vm.topRated,
          ),
        ],
      ),
    );
  }
}