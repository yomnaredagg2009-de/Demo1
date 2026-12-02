import 'package:demo/models/product_model.dart';
import 'package:demo/services/product_service.dart';
import 'package:flutter/foundation.dart';

class ProductProvider extends ChangeNotifier {
  ProductsModel? products;

  Future<void> getAllProducts() async {
    products = await ProductService.getAll();
    notifyListeners();
  }
}
