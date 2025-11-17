import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../models/product.dart';
import '../models/cart.dart';
import '../widgets/cart_badge.dart';
import 'cartscreens.dart';

class ProductScreen extends StatelessWidget {
  const ProductScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Daftar Skincare"),
        actions: [
          Consumer<CartModel>(
            builder: (_, cart, __) {
              return IconButton(
                icon: CartBadge(
                  count: cart.totalItems,
                  child: const Icon(Icons.shopping_cart),
                ),
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => const CartScreen()),
                  );
                },
              );
            },
          )
        ],
      ),

      body: ListView.builder(
        itemCount: productList.length,
        itemBuilder: (context, index) {
          final p = productList[index];

          return Card(
            margin: const EdgeInsets.all(12),
            elevation: 2,
            shadowColor: const Color(0xFF8B4513), // coklat batik
            child: ListTile(
              title: Text(
                p.name,
                style: const TextStyle(fontWeight: FontWeight.w600),
              ),
              subtitle: Text("Rp ${p.price.toStringAsFixed(0)}"),
              trailing: ElevatedButton.icon(
                icon: const Icon(Icons.add_shopping_cart),
                label: const Text("Tambah"),
                onPressed: () {
                  Provider.of<CartModel>(context, listen: false).add(p);

                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text("${p.name} ditambahkan"),
                    ),
                  );
                },
              ),
            ),
          );
        },
      ),
    );
  }
}
