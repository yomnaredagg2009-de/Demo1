import 'package:demo/providers/product_provider.dart';
import 'package:demo/screens/cart_page.dart';
import 'package:demo/widgets/customproduct.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class HomePage extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    var objprovider = context.read<ProductProvider>();

    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color.fromARGB(255, 4, 4, 102),
        title: Text("Shopping", style: TextStyle(color: Colors.white)),
        centerTitle: true,
        actions: [
          ElevatedButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => CartPage()),
              );
            },
            child: Icon(
              Icons.shopping_cart,
              color: const Color.fromARGB(255, 0, 0, 0),
            ),
          ),
        ],
      ),
      body: Consumer<ProductProvider>(
        builder: (context, value, child) {
          final products = value.products?.listOfProducts;
          if (products == null) {
            value.getAllProducts();
            return Center(child: CircularProgressIndicator());
          }
          return GridView.builder(
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              crossAxisSpacing: 5,
              mainAxisSpacing: 5,
              childAspectRatio: 0.65,
            ),
            itemCount: products.length,
            itemBuilder: (context, index) {
              return CustomProduct(products: products[index]);
            },
          );
        },
      ),
    );
  }
}
