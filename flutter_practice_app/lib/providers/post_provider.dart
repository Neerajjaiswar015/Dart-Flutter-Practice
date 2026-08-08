// Day 4 — state management with Provider. Holding the Future here (rather
// than inside the widget) means the fetched data survives widget rebuilds
// and can be shared/refreshed from one place — the "why state management
// matters beyond setState" idea from the PDF.

import 'package:flutter/foundation.dart';
import '../models/post.dart';
import '../services/post_service.dart';

class PostProvider extends ChangeNotifier {
  final PostService _service = PostService();
  late Future<List<Post>> postsFuture;

  PostProvider() {
    postsFuture = _service.fetchPosts();
  }

  void refresh() {
    postsFuture = _service.fetchPosts();
    notifyListeners();
  }
}
