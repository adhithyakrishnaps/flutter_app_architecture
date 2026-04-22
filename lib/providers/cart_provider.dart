import 'package:flutter/material.dart';
import '../models/product_model.dart';

class CartProvider extends ChangeNotifier {
  Map<Product, int> items = {};

  void add(Product product) {
    items[product] = (items[product] ?? 0) + 1;
    notifyListeners();
  }

  void increase(Product product) {
    items[product] = items[product]! + 1;
    notifyListeners();
  }

  void decrease(Product product) {
    if (items[product]! > 1) {
      items[product] = items[product]! - 1;
    } else {
      items.remove(product);
    }
    notifyListeners();
  }

  double get total {
    double sum = 0;
    items.forEach((p, q) => sum += p.price * q);
    return sum;
  }
}