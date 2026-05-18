import 'package:flutter/material.dart';
import 'core/router/app_router.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'Must Watch',

      debugShowCheckedModeBanner: false,

      theme: ThemeData.dark(),

      routerConfig: AppRouter.router,
    );
  }
}
