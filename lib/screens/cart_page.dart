import 'package:demo/providers/cart_provider.dart';
import 'package:demo/widgets/customcart.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class CartPage extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    final obj = context.read<CartProvider>();
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Your Cart",
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        backgroundColor: const Color(0xFF123B63),
        foregroundColor: Colors.white,
        centerTitle: true,
      ),

      body: Consumer<CartProvider>(
        builder: (context, value, child) {
          final items = value.items?.items;
          if (items == null) {
            value.getAllitems();

            return const Center(child: CircularProgressIndicator());
          }

          if (items.isEmpty) {
            return const Center(child: Text("Your cart is empty"));
          }
          return Expanded(
            child: ListView.builder(
              itemCount: items.length,
              itemBuilder: (context, index) => CustomCart(items: items[index]),
            ),
          );
        },
      ),
    );
  }
}
