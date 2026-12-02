import 'package:demo/models/cart_model.dart';
import 'package:demo/providers/cart_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:provider/provider.dart';

class CustomCart extends StatelessWidget {
  CartItemModel items;
  CustomCart({super.key, required this.items});

  @override
  Widget build(BuildContext context) {
    var obj = context.read<CartProvider>();
    return Card(
      elevation: 6,
      child: Row(
        children: [
          ListTile(
            leading: ClipRRect(
              child: Image.network(
                items.image,
                errorBuilder: (context, error, stackTrace) =>
                    Icon(Icons.image_outlined),
              ),
            ),

            title: Text(
              items.name,
              style: const TextStyle(
                fontWeight: FontWeight.w600,
                fontSize: 15,
                color: Color(0xFF252B33),
              ),
            ),
            subtitle: Text(
              "\$${items.price}",
              style: const TextStyle(
                color: Color(0xFF123B63),
                fontWeight: FontWeight.bold,
              ),
            ),
            trailing: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                IconButton(
                  visualDensity: VisualDensity.compact,
                  constraints: const BoxConstraints.tightFor(
                    width: 32,
                    height: 34,
                  ),
                  onPressed: () {
                    context.read<CartProvider>().updateitem(
                      cartid: items.id,
                      quantity: items.quantity + 1,
                    );
                  },
                  icon: const Icon(Icons.add, size: 16),
                ),

                Text(
                  "${items.quantity}",
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 14,
                  ),
                ),
                IconButton(
                  onPressed: () {
                    obj.updateitem(
                      cartid: items.id,
                      quantity: items.quantity - 1,
                    );
                  },
                  icon: const Icon(Icons.remove, size: 16),
                ),
              ],
            ),
          ),

          const SizedBox(width: 4),
          IconButton(
            visualDensity: VisualDensity.compact,
            constraints: const BoxConstraints.tightFor(width: 34, height: 34),
            onPressed: () {
              obj.delete(id: items.id);
            },
            icon: const Icon(Icons.delete_outline, color: Colors.red, size: 20),
          ),
        ],
      ),
    );
  }
}
