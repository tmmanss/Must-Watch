import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/router/route_names.dart';
import 'profile_flexible_space.dart';
import 'profile_tab_bar.dart';

class ProfileSliverAppBar extends StatelessWidget {
  const ProfileSliverAppBar({
    super.key,
    required this.displayName,
    required this.email,
    required this.forceElevated,
  });

  final String? displayName;
  final String? email;
  final bool forceElevated;

  static const double expandedHeight = 220.0;

  @override
  Widget build(BuildContext context) {
    return SliverAppBar(
      expandedHeight: expandedHeight,
      pinned: true,
      forceElevated: forceElevated,
      title: const SizedBox.shrink(),
      actions: [
        IconButton(
          icon: const Icon(Icons.settings_outlined),
          onPressed: () => context.pushNamed(RouteNames.settings),
        ),
        const SizedBox(width: 4),
      ],
      flexibleSpace: LayoutBuilder(
        builder: (context, constraints) {
          final t = _collapseProgress(constraints.maxHeight);
          return ProfileFlexibleSpace(
            t: t,
            displayName: displayName,
            email: email,
            currentHeight: constraints.maxHeight,
          );
        },
      ),
      bottom: const ProfileTabBar(),
    );
  }

  static double _collapseProgress(double currentHeight) {
    const minHeight = kToolbarHeight + ProfileTabBar.height;
    return ((expandedHeight - currentHeight) / (expandedHeight - minHeight))
        .clamp(0.0, 1.0);
  }
}
