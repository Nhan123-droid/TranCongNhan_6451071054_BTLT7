import 'package:flutter/material.dart';

import '../models/post.dart';
import '../utils/fake_api.dart';

class FeedController extends ChangeNotifier {
  final List<Post> posts = [];
  int _currentPage = 1;
  bool isLoading = false;
  bool hasMore = true;

  Future<void> loadPosts() async {
    isLoading = true;
    notifyListeners();

    final newPosts = await FakeApi.fetchPosts(_currentPage);

    if (newPosts.isEmpty) {
      hasMore = false;
      print('=== MSSV: 6451071054 === Đã tải hết dữ liệu!');
    } else {
      posts.addAll(newPosts);
      _currentPage++;
      print('=== MSSV: 6451071054 === Tổng số bài đăng: ${posts.length}');
    }
    isLoading = false;
    notifyListeners();
  }

  Future<void> refreshPosts() async {
    posts.clear();
    _currentPage = 1;
    hasMore = true;
    notifyListeners();
    await loadPosts();
  }
}
