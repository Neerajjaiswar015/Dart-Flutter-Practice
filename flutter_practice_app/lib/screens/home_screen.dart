import 'package:flutter/material.dart';
import '../models/profile.dart';
import 'add_item_screen.dart';
import 'posts_screen.dart';
import 'profile_screen.dart';
import 'task_manager_screen.dart';

class HomeScreen extends StatelessWidget {
  final Profile profile;

  const HomeScreen({super.key, required this.profile});

  @override
  Widget build(BuildContext context) {
    final features = [
      _FeatureEntry(
        'Items',
        'Add items and keep them saved',
        Icons.playlist_add,
        (context) => const AddItemScreen(),
      ),
      _FeatureEntry(
        'Posts',
        'Browse posts fetched from the web',
        Icons.article_outlined,
        (context) => const PostsScreen(),
      ),
      _FeatureEntry(
        'Task Manager',
        'Track and manage your tasks',
        Icons.checklist,
        (context) => const TaskManagerScreen(),
      ),
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Home'),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 16),
            child: Center(
              child: InkWell(
                borderRadius: BorderRadius.circular(20),
                onTap: () => Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => ProfileScreen(profile: profile)),
                ),
                child: CircleAvatar(
                  radius: 18,
                  backgroundColor: Colors.indigo,
                  child: Text(
                    profile.initials,
                    style: const TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                      fontSize: 14,
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          for (final feature in features) ...[
            Card(
              child: ListTile(
                leading: Icon(feature.icon),
                title: Text(feature.title),
                subtitle: Text(feature.subtitle),
                trailing: const Icon(Icons.chevron_right),
                onTap: () => Navigator.push(
                  context,
                  MaterialPageRoute(builder: feature.builder),
                ),
              ),
            ),
            const SizedBox(height: 12),
          ],
        ],
      ),
    );
  }
}

class _FeatureEntry {
  final String title;
  final String subtitle;
  final IconData icon;
  final WidgetBuilder builder;

  _FeatureEntry(this.title, this.subtitle, this.icon, this.builder);
}
