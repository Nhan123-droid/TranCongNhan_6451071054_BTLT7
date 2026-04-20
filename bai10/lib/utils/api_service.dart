import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/user.dart';
import '../models/post.dart';
import '../models/album.dart';
import '../models/todo.dart';

class ApiService {
  static const String _baseUrl = 'https://jsonplaceholder.typicode.com';

  static Future<List<User>> fetchUsers() async {
    final response = await http.get(Uri.parse('$_baseUrl/users'));
    if (response.statusCode == 200) {
      final List<dynamic> data = json.decode(response.body);
      print('[MSSV:6451071054] Fetched ${data.length} users');
      return data.map((e) => User.fromJson(e)).toList();
    }
    throw Exception('Failed to load users');
  }

  static Future<List<Post>> fetchPosts() async {
    final response = await http.get(Uri.parse('$_baseUrl/posts'));
    if (response.statusCode == 200) {
      final List<dynamic> data = json.decode(response.body);
      print('[MSSV:6451071054] Fetched ${data.length} posts');
      return data.map((e) => Post.fromJson(e)).toList();
    }
    throw Exception('Failed to load posts');
  }

  static Future<List<Album>> fetchAlbums() async {
    final response = await http.get(Uri.parse('$_baseUrl/albums'));
    if (response.statusCode == 200) {
      final List<dynamic> data = json.decode(response.body);
      print('[MSSV:6451071054] Fetched ${data.length} albums');
      return data.map((e) => Album.fromJson(e)).toList();
    }
    throw Exception('Failed to load albums');
  }

  static Future<List<Todo>> fetchTodos() async {
    final response = await http.get(Uri.parse('$_baseUrl/todos'));
    if (response.statusCode == 200) {
      final List<dynamic> data = json.decode(response.body);
      print('[MSSV:6451071054] Fetched ${data.length} todos');
      return data.map((e) => Todo.fromJson(e)).toList();
    }
    throw Exception('Failed to load todos');
  }
}
