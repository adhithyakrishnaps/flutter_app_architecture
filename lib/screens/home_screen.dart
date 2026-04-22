import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/product_model.dart';
import '../providers/cart_provider.dart';
import 'cart_screen.dart';
import 'profile_screen.dart';

class HomeScreen extends StatelessWidget {
  final products = [
    Product(id: 1, name: "Shoes", price: 1000),
    Product(id: 2, name: "Watch", price: 2000),
  ];

  @override
  Widget build(BuildContext context) {
    final cart = Provider.of<CartProvider>(context);

    return Scaffold(
      appBar: AppBar(
        title: Text("Products"),
        actions: [
          IconButton(
              icon: Icon(Icons.person),
              onPressed: () {
                Navigator.push(context,
                    MaterialPageRoute(builder: (_) => ProfileScreen()));
              }),
          IconButton(
              icon: Icon(Icons.shopping_cart),
              onPressed: () {
                Navigator.push(context,
                    MaterialPageRoute(builder: (_) => CartScreen()));
              }),
        ],
      ),
      body: ListView(
        children: products.map((p) {
          return ListTile(
            title: Text(p.name),
            subtitle: Text("₹${p.price}"),
            trailing: ElevatedButton(
              onPressed: () => cart.add(p),
              child: Text("Add"),
            ),
          );
        }).toList(),
      ),
    );
  }
}