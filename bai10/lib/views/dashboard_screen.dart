import 'package:flutter/material.dart';
import '../models/user.dart';
import '../models/post.dart';
import '../models/album.dart';
import '../models/todo.dart';
import '../controller/dashboard_controller.dart';
import '../widgets/summary_card.dart';
import '../widgets/section_title.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  late DashboardController _controller;

  @override
  void initState() {
    super.initState();
    _controller = DashboardController();
  }

  void _refreshData() {
    _controller.refreshData(() {
      setState(() {});
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Dashboard - Bài 10'),
        centerTitle: true,
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        actions: [
          IconButton(icon: const Icon(Icons.refresh), onPressed: _refreshData),
        ],
      ),
      body: FutureBuilder<List<dynamic>>(
        future: _controller.allDataFuture,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  CircularProgressIndicator(),
                  SizedBox(height: 16),
                  Text('Đang tải dữ liệu từ nhiều API...', style: TextStyle(fontSize: 16)),
                  SizedBox(height: 8),
                  Text('MSSV: 6451071054',
                      style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: Colors.grey)),
                ],
              ),
            );
          }

          if (snapshot.hasError) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(Icons.error, size: 48, color: Colors.red),
                  const SizedBox(height: 16),
                  Text('Lỗi: ${snapshot.error}'),
                  const SizedBox(height: 16),
                  ElevatedButton(onPressed: _refreshData, child: const Text('Thử lại')),
                ],
              ),
            );
          }

          final users = snapshot.data![0] as List<User>;
          final posts = snapshot.data![1] as List<Post>;
          final albums = snapshot.data![2] as List<Album>;
          final todos = snapshot.data![3] as List<Todo>;

          print('[MSSV:6451071054] All APIs loaded - Users: ${users.length}, Posts: ${posts.length}, Albums: ${albums.length}, Todos: ${todos.length}');

          return SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Header MSSV
                Card(
                  color: Colors.indigo.shade50,
                  child: const ListTile(
                    leading: Icon(Icons.school, color: Colors.indigo),
                    title: Text('MSSV: 6451071054',
                        style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.indigo)),
                    subtitle: Text('Bài 10: Combine Multiple APIs - Dashboard'),
                  ),
                ),
                const SizedBox(height: 16),

                // Summary Cards
                _buildSummaryRow(users.length, posts.length, albums.length, todos.length),
                const SizedBox(height: 24),

                // Users Section
                const SectionTitle(title: 'Người dùng', icon: Icons.people, color: Colors.blue),
                const SizedBox(height: 8),
                ...users.take(5).map((u) => Card(
                      child: ListTile(
                        leading: CircleAvatar(backgroundColor: Colors.blue.shade100, child: Text(u.name[0])),
                        title: Text(u.name),
                        subtitle: Text('${u.email}\n${u.phone}'),
                        isThreeLine: true,
                      ),
                    )),
                const SizedBox(height: 24),

                // Posts Section
                const SectionTitle(title: 'Bài viết', icon: Icons.article, color: Colors.green),
                const SizedBox(height: 8),
                ...posts.take(5).map((p) => Card(
                      child: ListTile(
                        leading: CircleAvatar(backgroundColor: Colors.green.shade100, child: Text('${p.id}')),
                        title: Text(p.title, maxLines: 1, overflow: TextOverflow.ellipsis),
                        subtitle: Text(p.body, maxLines: 2, overflow: TextOverflow.ellipsis),
                      ),
                    )),
                const SizedBox(height: 24),

                // Albums Section
                const SectionTitle(title: 'Albums', icon: Icons.photo_album, color: Colors.orange),
                const SizedBox(height: 8),
                ...albums.take(5).map((a) => Card(
                      child: ListTile(
                        leading: CircleAvatar(
                            backgroundColor: Colors.orange.shade100,
                            child: const Icon(Icons.album, color: Colors.orange)),
                        title: Text(a.title, maxLines: 2, overflow: TextOverflow.ellipsis),
                        subtitle: Text('User ID: ${a.userId}'),
                      ),
                    )),
                const SizedBox(height: 24),

                // Todos Section
                const SectionTitle(title: 'Công việc (Todos)', icon: Icons.checklist, color: Colors.purple),
                const SizedBox(height: 8),
                ...todos.take(5).map((t) => Card(
                      child: ListTile(
                        leading: Icon(
                          t.completed ? Icons.check_circle : Icons.radio_button_unchecked,
                          color: t.completed ? Colors.green : Colors.grey,
                        ),
                        title: Text(t.title,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(decoration: t.completed ? TextDecoration.lineThrough : null)),
                        trailing: Chip(
                          label: Text(t.completed ? 'Done' : 'Pending', style: const TextStyle(fontSize: 12)),
                          backgroundColor: t.completed ? Colors.green.shade100 : Colors.red.shade100,
                        ),
                      ),
                    )),
                const SizedBox(height: 32),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildSummaryRow(int users, int posts, int albums, int todos) {
    return GridView.count(
      crossAxisCount: 2,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      crossAxisSpacing: 12,
      mainAxisSpacing: 12,
      childAspectRatio: 2.0,
      children: [
        SummaryCard(title: 'Users', count: users, icon: Icons.people, color: Colors.blue),
        SummaryCard(title: 'Posts', count: posts, icon: Icons.article, color: Colors.green),
        SummaryCard(title: 'Albums', count: albums, icon: Icons.photo_album, color: Colors.orange),
        SummaryCard(title: 'Todos', count: todos, icon: Icons.checklist, color: Colors.purple),
      ],
    );
  }
}
