import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:bai3/models/post_model.dart';
import 'package:bai3/utils/constants.dart';

class PostController {
  Future<bool> createPost(PostModel post) async {
    try {
      final response = await http.post(
        Uri.parse(Constants.apiUrl),
        headers: {
          'Content-Type': 'application/json; charset=UTF-8',
        },
        body: jsonEncode(post.toJson()),
      );
      if (response.statusCode == 201) {
        print('============================');
        print('MSSV: ${Constants.mssv}');
        print('Tạo POST thành công');
        print('Server response: ${response.body}');
        return true;
      } else {
        print('Thất bại: ${response.statusCode}');
        return false;
      }
    } catch (e) {
      print('Lỗi: $e');
      return false;
    }
  }
}

