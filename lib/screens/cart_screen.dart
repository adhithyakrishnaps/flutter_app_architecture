import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/cart_provider.dart';

class CartScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final cart = Provider.of<CartProvider>(context);

    return Scaffold(
      appBar: AppBar(title: Text("Cart")),
      body: Column(
        children: [
          Expanded(
            child: ListView(
              children: cart.items.keys.map((product) {
                int qty = cart.items[product]!;

                return ListTile(
                  title: Text(product.name),
                  subtitle: Text("₹${product.price} x $qty"),
                  trailing: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      IconButton(
                          onPressed: () => cart.decrease(product),
                          icon: Icon(Icons.remove)),
                      Text(qty.toString()),
                      IconButton(
                          onPressed: () => cart.increase(product),
                          icon: Icon(Icons.add)),
                    ],
                  ),
                );
              }).toList(),
            ),
          ),
          Text("Total: ₹${cart.total}")
        ],
      ),
    );
  }
}