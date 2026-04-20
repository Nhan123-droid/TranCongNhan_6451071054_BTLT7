class Post {
  final int id;
  final String username;
  final String avatar;
  final String content;
  final int likes;
  final int comments;
  final String timeAgo;

  Post({
    required this.id,
    required this.username,
    required this.avatar,
    required this.content,
    required this.likes,
    required this.comments,
    required this.timeAgo,
  });
}
