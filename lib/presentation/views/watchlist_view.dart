import 'package:flutter/material.dart';
import 'package:what_to_watch/presentation/views/settings_view.dart';
import '../widgets/watch_grid.dart';

class WatchlistView extends StatelessWidget {
  const WatchlistView({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Scaffold(
        appBar: AppBar(
          title: const Text("My Titles"),
          actions: [
            IconButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) =>  SettingsView(),
                  ),
                );
              },
              icon: const Icon(Icons.settings),
            ),
          ],
          bottom: const TabBar(
            tabs: [
              Tab(text: "Watchlist"),
              Tab(text: "Watched"),
              Tab(text: "Lists"),
            ],
          ),
        ),
        body: const TabBarView(
          children: [
            WatchGrid(),
            Center(child: Text("Watched (coming soon)")),
            Center(child: Text("Lists (coming soon)")),
          ],
        ),
      ),
    );
  }
}