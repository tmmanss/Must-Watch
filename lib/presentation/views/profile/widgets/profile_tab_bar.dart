import 'package:flutter/material.dart';

class ProfileTabBar extends StatelessWidget implements PreferredSizeWidget {
  const ProfileTabBar({super.key});

  static const double height = 48.0;

  @override
  Size get preferredSize => const Size.fromHeight(height);

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return TabBar(
      tabs: const [
        Tab(text: 'Watchlist'),
        Tab(text: 'Watched'),
        Tab(text: 'Lists'),
      ],
      indicatorColor: colors.primary,
      labelColor: colors.primary,
      unselectedLabelColor: colors.onSurfaceVariant,
      indicatorSize: TabBarIndicatorSize.label,
      dividerColor: colors.outlineVariant,
    );
  }
}
