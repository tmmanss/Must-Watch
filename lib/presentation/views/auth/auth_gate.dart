import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:what_to_watch/presentation/views/main_view.dart';

import '../../viewmodels/auth_viewmodel.dart';
import 'login_view.dart';
import '../../../app.dart';

class AuthGate extends StatelessWidget {
  const AuthGate({super.key});

  @override
  Widget build(BuildContext context) {
    final vm = context.watch<AuthViewModel>();

    return StreamBuilder(
      stream: vm.authStateChanges,
      builder: (context, snapshot) {
        if (snapshot.connectionState ==
            ConnectionState.waiting) {
          return const Scaffold(
            body: Center(
              child: CircularProgressIndicator(),
            ),
          );
        }

        if (snapshot.hasData) {
          return const MainView();
        }

        return const LoginView();
      },
    );
  }
}