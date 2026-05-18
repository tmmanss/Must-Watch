import 'dart:ui';
import 'package:flutter/material.dart';
import '../../../../core/extensions/string_extensions.dart';
import 'profile_sliver_app_bar.dart';
import 'profile_tab_bar.dart';

class ProfileFlexibleSpace extends StatelessWidget {
  const ProfileFlexibleSpace({
    super.key,
    required this.t,
    required this.displayName,
    required this.email,
    required this.currentHeight,
  });

  final double t;
  final String? displayName;
  final String? email;
  final double currentHeight;

  static const double _avatarRadius = 40.0;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final statusBarHeight = MediaQuery.of(context).padding.top;

    final avatarRadius = lerpDouble(_avatarRadius, 0.0, t)!;
    final avatarOpacity = (1.0 - t * 1.8).clamp(0.0, 1.0);
    final emailOpacity = (1.0 - t * 2.5).clamp(0.0, 1.0);

    final nameTopExpanded = ProfileSliverAppBar.expandedHeight * 0.54;
    final nameTopCollapsed = statusBarHeight + kToolbarHeight / 2 - 10;
    final nameTop = lerpDouble(nameTopExpanded, nameTopCollapsed, t)!;
    final nameFontSize = lerpDouble(20.0, 17.0, t)!;

    return Stack(
      clipBehavior: Clip.none,
      children: [
        Positioned.fill(child: ColoredBox(color: colors.surface)),
        if (avatarOpacity > 0)
          _buildAvatar(colors, avatarRadius, avatarOpacity),
        if (emailOpacity > 0) _buildEmail(context, colors, emailOpacity),
        _buildName(colors, nameTop, nameFontSize),
      ],
    );
  }

  Widget _buildAvatar(ColorScheme colors, double radius, double opacity) {
    return Positioned(
      top: lerpDouble(28.0, -_avatarRadius, t)!,
      left: 0,
      right: 0,
      child: Opacity(
        opacity: opacity,
        child: Center(
          child: CircleAvatar(
            radius: radius,
            backgroundColor: colors.primaryContainer,
            child: Text(
              displayName.initials,
              style: TextStyle(
                fontSize: radius * 0.72,
                fontWeight: FontWeight.w600,
                color: colors.onPrimaryContainer,
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildEmail(BuildContext context, ColorScheme colors, double opacity) {
    return Positioned(
      top: ProfileSliverAppBar.expandedHeight * 0.72,
      left: 0,
      right: 0,
      child: Opacity(
        opacity: opacity,
        child: Center(
          child: Text(
            email ?? '',
            style: Theme.of(
              context,
            ).textTheme.bodySmall?.copyWith(color: colors.onSurfaceVariant),
          ),
        ),
      ),
    );
  }

  Widget _buildName(ColorScheme colors, double top, double fontSize) {
    return Positioned(
      top: top,
      left: 0,
      right: 0,
      child: Center(
        child: Text(
          displayName ?? 'Guest',
          style: TextStyle(
            fontSize: fontSize,
            fontWeight: FontWeight.w600,
            color: colors.onSurface,
          ),
        ),
      ),
    );
  }
}
