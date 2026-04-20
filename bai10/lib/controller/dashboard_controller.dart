import 'package:flutter/material.dart';
import '../models/user.dart';
import '../models/post.dart';
import '../models/album.dart';
import '../models/todo.dart';
import '../utils/api_service.dart';

class DashboardController {
  late Future<List<dynamic>> allDataFuture;

  DashboardController() {
    loadData();
  }

  void loadData() {
    print('[MSSV:6451071054] Dashboard initializing - loading all APIs...');
    allDataFuture = Future.wait([
      ApiService.fetchUsers(),
      ApiService.fetchPosts(),
      ApiService.fetchAlbums(),
      ApiService.fetchTodos(),
    ]);
  }

  void refreshData(VoidCallback onStateChanged) {
    print('[MSSV:6451071054] Refreshing all APIs...');
    allDataFuture = Future.wait([
      ApiService.fetchUsers(),
      ApiService.fetchPosts(),
      ApiService.fetchAlbums(),
      ApiService.fetchTodos(),
    ]);
    onStateChanged();
  }
}
