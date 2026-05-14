import 'package:flutter/material.dart';
import '../../../widgets/watch_grid.dart';

class ProfileTabBody extends StatelessWidget {
  const ProfileTabBody({super.key});

  @override
  Widget build(BuildContext context) {
    return const TabBarView(
      children: [
        WatchGrid(),
        Center(child: Text('Watched — coming soon')),
        Center(child: Text('Lists — coming soon')),
      ],
    );
  }
}