import 'package:flutter/material.dart';
import '../models/user_model.dart';
import '../utils/api_service.dart';

class UserController extends ChangeNotifier {
  UserModel? _user;
  bool _isLoading = false;
  String? _errorMessage;

  UserModel? get user => _user;
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;

  /// Load dữ liệu cũ (GET)
  Future<void> loadUser(int userId) async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      _user = await ApiService.getUser(userId);
    } catch (e) {
      _errorMessage = e.toString();
    }

    _isLoading = false;
    notifyListeners();
  }

  /// Gửi http.put() để cập nhật
  Future<bool> updateUser({
    required String name,
    required String email,
    required String phone,
  }) async {
    if (_user == null) return false;

    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      final updatedUser = UserModel(
        id: _user!.id,
        name: name,
        email: email,
        phone: phone,
      );
      _user = await ApiService.updateUser(updatedUser);
      _isLoading = false;
      notifyListeners();
      return true;
    } catch (e) {
      _errorMessage = e.toString();
      _isLoading = false;
      notifyListeners();
      return false;
    }
  }
}
