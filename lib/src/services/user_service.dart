import 'package:dio/dio.dart';
import 'package:alice_tutorial/src/api/api_client.dart';
import 'package:alice_tutorial/src/models/user_model.dart';

class UserService {
  final Dio _dio = ApiClient.instance;

  Future<List<User>> fetchUsers() async {
    final resp = await _dio.get('/users');
    final data = resp.data as List;
    return data.map((e) => User.fromJson(e as Map<String, dynamic>)).toList();
  }

  Future<User> createUser(User user) async {
    final resp = await _dio.post('/users', data: user.toJson());
    return User.fromJson(resp.data as Map<String, dynamic>);
  }

  Future<User> updateUser(User user) async {
    final resp = await _dio.put('/users/${user.id}', data: user.toJson());
    return User.fromJson(resp.data as Map<String, dynamic>);
  }

  Future<bool> deleteUser(int id) async {
    final resp = await _dio.delete('/users/$id');
    return resp.statusCode == 200 || resp.statusCode == 204;
  }
}
