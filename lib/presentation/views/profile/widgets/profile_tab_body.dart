import 'package:flutter/material.dart';
import 'watch_grid.dart';
import 'watched_grid.dart';

class ProfileTabBody extends StatelessWidget {
  const ProfileTabBody({super.key});

  @override
  Widget build(BuildContext context) {
    return const TabBarView(
      children: [
        WatchGrid(),
        WatchedGrid(),
        Center(child: Text('Lists — coming soon')),
      ],
    );
  }
}
