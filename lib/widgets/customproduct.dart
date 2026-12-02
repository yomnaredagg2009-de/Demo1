import 'dart:ui';

import 'package:demo/models/product_model.dart';
import 'package:demo/providers/cart_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:provider/provider.dart';

class CustomProduct extends StatelessWidget {
  ProductModel products;
  CustomProduct({super.key, required this.products});

  @override
  Widget build(BuildContext context) {
    final objProvider = context.read<CartProvider>();
    return Card(
      elevation: 6,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadiusGeometry.circular(15),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            child: Image.network(
              products.image,
              errorBuilder: (context, error, stackTrace) =>
                  Icon(Icons.image_outlined),
            ),
          ),

          const SizedBox(height: 6),
          Text(
            products.name,
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w600,
              color: Color(0xFF252B33),
            ),
          ),
          const SizedBox(height: 4),
          Expanded(
            child: Text(
              products.description,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                fontSize: 12,
                height: 1.3,
                color: Colors.grey.shade600,
              ),
            ),
          ),

          const SizedBox(height: 10),
          Row(
            children: [
              Text(
                "\$${products.price}",
                style: const TextStyle(
                  color: Color(0xFF123B63),
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                ),
              ),

              FilledButton.icon(
                onPressed: () async {
                  await objProvider.addItem(id: products.id, quantity: 1);

                  ScaffoldMessenger.of(context)
                      .showSnackBar(const SnackBar(content: Text("Added")));
                },
                icon: Icon(Icons.add_shopping_cart, size: 16),
                label: Text("Add"),
                style: FilledButton.styleFrom(
                  padding: const EdgeInsets.symmetric(horizontal: 10),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
