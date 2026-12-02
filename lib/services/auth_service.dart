import 'package:demo/models/auth_model.dart';
import 'package:dio/dio.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AuthService {
  static Dio dio = Dio();
  static Future<AuthModel> login({
    required String email,
    required String password,
  }) async {
    try {
      Response logResponse = await dio.post(
        "https://e-shoppingapi.runasp.net/api/auth/login",
        data: {"email": email, "password": password},
      );

      SharedPreferences refs = await SharedPreferences.getInstance();
      AuthModel model = AuthModel.fromJson(logResponse.data);
      await refs.setString("token", model.data!["token"]);
      return model;
    } on DioException catch (dioError) {
      final details =
          dioError.response?.data ?? dioError.message ?? "Request feaild";
      throw Exception(details);
    }
  }

  static Future<AuthModel> signup({
    required String name,
    required String phone,
    required String email,
    required String password,
  }) async {
    try {
      Response signResponse = await dio.post(
        "https://e-shoppingapi.runasp.net/api/auth/register",
        data: {
          "name": name,
          "phone": phone,
          "email": email,
          "password": password,
        },
      );

      return AuthModel.fromJson(signResponse.data);
    } on DioException catch (dioError) {
      final details =
          dioError.response?.data ?? dioError.message ?? "Request feaild";
      throw Exception(details);
    }
  }
}
