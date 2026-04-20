import 'dart:async';
import 'dart:math';

import '../models/post.dart';

class FakeApi {
  static const int pageSize = 10;
  static final _random = Random();

  static final List<String> _usernames = [
    'Nguyen Van A', 'Tran Thi B', 'Le Van C', 'Pham Thi D',
    'Hoang Van E', 'Vo Thi F', 'Dang Van G', 'Bui Thi H',
    'Do Van I', 'Ngo Thi K',
  ];

  static final List<String> _contents = [
    'Hôm nay trời đẹp quá! ☀️',
    'Vừa hoàn thành project Flutter 🎉',
    'Ai rảnh đi cafe không? ☕',
    'Chia sẻ kinh nghiệm học lập trình mobile 📱',
    'Review quán ăn ngon gần trường 🍜',
    'Cuối tuần đi đâu chơi nhỉ? 🏖️',
    'Mới mua được cuốn sách hay lắm 📚',
    'Tips học Flutter hiệu quả cho người mới 💡',
    'Hôm nay code xong feature pagination! 🚀',
    'Đang tìm hiểu về State Management trong Flutter 🤔',
    'Chia sẻ playlist nhạc hay khi code 🎵',
    'Ai có tài liệu Dart không cho mình xin 📄',
    'Vừa pass phỏng vấn Flutter Developer! 🎊',
    'Weekend coding session ai tham gia không? 💻',
    'Review khóa học Flutter trên Udemy ⭐',
  ];

  static final List<String> _timeAgos = [
    '1 phút trước', '5 phút trước', '15 phút trước',
    '30 phút trước', '1 giờ trước', '2 giờ trước',
    '3 giờ trước', '5 giờ trước', '1 ngày trước',
  ];

  static Future<List<Post>> fetchPosts(int page) async {
    await Future.delayed(const Duration(seconds: 1));

    if (page > 5) return [];

    print('=== MSSV: 6451071054 === Đang tải trang $page...');

    return List.generate(pageSize, (index) {
      final id = (page - 1) * pageSize + index + 1;
      return Post(
        id: id,
        username: _usernames[_random.nextInt(_usernames.length)],
        avatar: String.fromCharCode(65 + _random.nextInt(26)),
        content: _contents[_random.nextInt(_contents.length)],
        likes: _random.nextInt(500),
        comments: _random.nextInt(100),
        timeAgo: _timeAgos[_random.nextInt(_timeAgos.length)],
      );
    });
  }
}
