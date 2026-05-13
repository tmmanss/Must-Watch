import 'package:flutter/material.dart';
import 'movies_tab.dart';
import 'tv_tab.dart';

class HomeView extends StatelessWidget {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Explore'),
          bottom: const TabBar(
            tabs: [
              Tab(text: 'Movies'),
              Tab(text: 'TV Shows'),
            ],
          ),
        ),
        body: const TabBarView(
          children: [
            MoviesTab(),
            TvTab(),
          ],
        ),
      ),
    );
  }
}