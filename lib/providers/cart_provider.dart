import 'package:demo/models/cart_model.dart';
import 'package:demo/services/cart_service.dart';
import 'package:flutter/foundation.dart';

class CartProvider extends ChangeNotifier {
  CartModel? items;

  Future<void> getAllitems() async {
    items = await CartService.getAll();
    notifyListeners();
  }

  Future<void> addItem({required int id, required int quantity}) async {
    await CartService.additem(id: id, quantity: quantity);
    await getAllitems();
  }

  Future<void> updateitem({required int cartid, required int quantity}) async {
    await CartService.update(cartid: cartid, quantity: quantity);
    await getAllitems();
  }

  Future<void> delete({required int id}) async {
    await CartService.delete(id: id);
    await getAllitems();
  }
}
