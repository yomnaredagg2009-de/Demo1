import 'package:demo/models/cart_model.dart';
import 'package:dio/dio.dart';
import 'package:shared_preferences/shared_preferences.dart';

class CartService {
  static Dio dio = Dio();

  static Future<CartModel> getAll() async {
    try {
      SharedPreferences refs = await SharedPreferences.getInstance();
      String? token = refs.getString("token");

      Response getResponse = await dio.get(
        "https://e-shoppingapi.runasp.net/api/Cart",
        options: Options(headers: {"Authorization": "Bearer $token"}),
      );

      return CartModel.fromJson(getResponse.data);
    } on DioException catch (dioError) {
      final details =
          dioError.response?.data ?? dioError.message ?? "Request feaild";
      throw Exception(details);
    }
  }

  static Future<void> additem({required int id, required int quantity}) async {
    try {
      SharedPreferences refs = await SharedPreferences.getInstance();
      String? token = refs.getString("token");

      await dio.post(
        "https://e-shoppingapi.runasp.net/api/Cart",
        data: {"productId": id, "quantity": quantity},
        options: Options(headers: {"Authorization": "Bearer $token"}),
      );
    } on DioException catch (dioError) {
      final details =
          dioError.response?.data ?? dioError.message ?? "Request feaild";
      throw Exception(details);
    }
  }

  static Future<void> update({
    required int cartid,
    required int quantity,
  }) async {
    try {
      SharedPreferences refs = await SharedPreferences.getInstance();
      String? token = refs.getString("token");

      await dio.put(
        "https://e-shoppingapi.runasp.net/api/Cart/$cartid",
        data: {"quantity": quantity},
        options: Options(headers: {"Authorization": "Bearer $token"}),
      );
    } on DioException catch (dioError) {
      final details =
          dioError.response?.data ?? dioError.message ?? "Request feaild";
      throw Exception(details);
    }
  }

  static Future<void> delete({required int id}) async {
    try {
      SharedPreferences refs = await SharedPreferences.getInstance();
      String? token = refs.getString("token");

      await dio.delete(
        "https://e-shoppingapi.runasp.net/api/Cart/$id",
        options: Options(headers: {"Authorization": "Bearer $token"}),
      );
    } on DioException catch (dioError) {
      final details =
          dioError.response?.data ?? dioError.message ?? "Request feaild";
      throw Exception(details);
    }
  }
}
