import 'package:demo/models/product_model.dart';
import 'package:dio/dio.dart';

class ProductService {
  static Dio dio = Dio();

  static Future<ProductsModel> getAll() async {
    try {
      Response getResponse = await dio.get(
        "https://e-shoppingapi.runasp.net/api/products",
      );

      return ProductsModel.fromJson(getResponse.data);
    } on DioException catch (dioError) {
      final details =
          dioError.response?.data ?? dioError.message ?? "Request feaild";
      throw Exception(details);
    }
  }
}
