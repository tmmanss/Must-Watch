import 'package:flutter/material.dart';
import 'package:what_to_watch/presentation/views/auth/auth_gate.dart';
import 'package:what_to_watch/presentation/views/main_view.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'What to Watch',
      debugShowCheckedModeBanner: false,
      theme: ThemeData.dark(),
      home: const AuthGate(),
    );
  }
}