import 'package:flutter/material.dart';
import '../../core/services/auth_service.dart';

class SettingsView extends StatelessWidget {
  const SettingsView({super.key});

  @override
  Widget build(BuildContext context) {
    final auth = AuthService();

    return Scaffold(
      appBar: AppBar(title: const Text('Settings')),
      body: Center(
        child: ListView(
          reverse: true,
          children: [
            const SizedBox(height: 32),
            ListTile(
              leading: const Icon(Icons.logout, color: Colors.redAccent,),
              title: const Text('Logout', style: TextStyle(color: Colors.redAccent)),
              onTap: () async {
                await auth.signOut();
              },
            ),
          ],
        ),
      ),
    );
  }
}
