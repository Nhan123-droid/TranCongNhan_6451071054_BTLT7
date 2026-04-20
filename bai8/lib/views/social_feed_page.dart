import 'package:flutter/material.dart';

import '../controllers/feed_controller.dart';
import '../widgets/post_card.dart';

class SocialFeedPage extends StatefulWidget {
  const SocialFeedPage({super.key});

  @override
  State<SocialFeedPage> createState() => _SocialFeedPageState();
}

class _SocialFeedPageState extends State<SocialFeedPage> {
  final ScrollController _scrollController = ScrollController();
  final FeedController _feedController = FeedController();

  @override
  void initState() {
    super.initState();
    _feedController.addListener(_onControllerChanged);
    _feedController.loadPosts();
    _scrollController.addListener(_onScroll);
  }

  @override
  void dispose() {
    _scrollController.dispose();
    _feedController.removeListener(_onControllerChanged);
    _feedController.dispose();
    super.dispose();
  }

  void _onControllerChanged() {
    setState(() {});
  }

  void _onScroll() {
    if (_scrollController.position.pixels >=
            _scrollController.position.maxScrollExtent - 200 &&
        !_feedController.isLoading &&
        _feedController.hasMore) {
      _feedController.loadPosts();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: const Text('Social Feed'),
        centerTitle: true,
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(24),
          child: Padding(
            padding: const EdgeInsets.only(bottom: 6),
            child: Text(
              'MSSV: 6451071054',
              style: TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.bold,
                color: Theme.of(context).colorScheme.onPrimaryContainer,
              ),
            ),
          ),
        ),
      ),
      body: RefreshIndicator(
        onRefresh: _feedController.refreshPosts,
        child: _feedController.posts.isEmpty && _feedController.isLoading
            ? const Center(child: CircularProgressIndicator())
            : ListView.builder(
                controller: _scrollController,
                itemCount: _feedController.posts.length +
                    (_feedController.hasMore ? 1 : 1),
                itemBuilder: (context, index) {
                  if (index == _feedController.posts.length) {
                    if (_feedController.hasMore) {
                      return const Padding(
                        padding: EdgeInsets.all(16),
                        child: Center(child: CircularProgressIndicator()),
                      );
                    } else {
                      return const Padding(
                        padding: EdgeInsets.all(16),
                        child: Center(
                          child: Text(
                            'Đã tải hết bài đăng',
                            style:
                                TextStyle(color: Colors.grey, fontSize: 14),
                          ),
                        ),
                      );
                    }
                  }
                  return PostCard(post: _feedController.posts[index]);
                },
              ),
      ),
    );
  }
}
