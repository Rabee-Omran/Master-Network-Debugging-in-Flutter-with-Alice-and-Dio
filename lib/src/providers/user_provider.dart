import 'package:flutter/material.dart';
import 'package:alice_tutorial/src/models/user_model.dart';
import 'package:alice_tutorial/src/services/user_service.dart';

class UserProvider extends ChangeNotifier {
  final UserService _service;
  UserProvider([UserService? service]) : _service = service ?? UserService();

  List<User> _users = [];
  bool _loading = false;
  String? error;

  List<User> get users => _users;
  bool get loading => _loading;

  Future<void> loadUsers() async {
    _loading = true;
    notifyListeners();
    try {
      _users = await _service.fetchUsers();
      error = null;
    } catch (e) {
      error = e.toString();
    } finally {
      _loading = false;
      notifyListeners();
    }
  }

  Future<void> addUser(User user) async {
    _loading = true;
    notifyListeners();
    try {
      final created = await _service.createUser(user);
      _users.insert(0, created);
      error = null;
    } catch (e) {
      error = e.toString();
    } finally {
      _loading = false;
      notifyListeners();
    }
  }

  Future<void> updateUser(User user) async {
    _loading = true;
    notifyListeners();
    try {
      final updated = await _service.updateUser(user);
      final idx = _users.indexWhere((u) => u.id == updated.id);
      if (idx != -1) _users[idx] = updated;
      error = null;
    } catch (e) {
      error = e.toString();
    } finally {
      _loading = false;
      notifyListeners();
    }
  }

  Future<void> deleteUser(int id) async {
    _loading = true;
    notifyListeners();
    try {
      await _service.deleteUser(id);
      _users.removeWhere((u) => u.id == id);
      error = null;
    } catch (e) {
      error = e.toString();
    } finally {
      _loading = false;
      notifyListeners();
    }
  }
}
