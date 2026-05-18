import 'package:flutter/material.dart';
import '../../../core/services/auth_service.dart';
import 'widgets/profile_sliver_app_bar.dart';
import 'widgets/profile_tab_body.dart';

class ProfileView extends StatelessWidget {
  const ProfileView({super.key});

  @override
  Widget build(BuildContext context) {
    final user = AuthService().currentUser;

    return DefaultTabController(
      length: 3,
      child: Scaffold(
        body: NestedScrollView(
          headerSliverBuilder: (_, innerBoxIsScrolled) => [
            ProfileSliverAppBar(
              displayName: user?.displayName,
              email: user?.email,
              forceElevated: innerBoxIsScrolled,
            ),
          ],
          body: const ProfileTabBody(),
        ),
      ),
    );
  }
}
