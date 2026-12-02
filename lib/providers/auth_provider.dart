import 'package:demo/models/auth_model.dart';
import 'package:demo/services/auth_service.dart';
import 'package:flutter/foundation.dart';

class AuthProvider extends ChangeNotifier {
  AuthModel? model;
  Future<bool> login({required String email, required String password}) async {
    final result = await AuthService.login(email: email, password: password);
    model = result;
    return result.status;
  }

  Future<bool> signup({
    required String name,
    required String phone,
    required String email,
    required String password,
  }) async {
    final result = await AuthService.signup(
      name: name,
      phone: phone,
      email: email,
      password: password,
    );
    model = result;
    return result.status;
  }
}
