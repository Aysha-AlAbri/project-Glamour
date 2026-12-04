import 'package:flutter/material.dart';
import 'product.dart';

class CartProvider extends ChangeNotifier {
  final List<Product> _items = [];
  final Set<Product> _favorites = {};

  List<Product> get items => _items;
  Set<Product> get favorites => _favorites;

  double get totalAmount => _items.fold(0, (sum, item) => sum + item.price);

  int get cartItemCount => _items.length; // تحديث لإعادة عدد العناصر في السلة

  List<Product> get cartItems => _items; // تحديث لإعادة العناصر في السلة

  void addToCart(Product product) {
    _items.add(product);
    notifyListeners();
  }

  void removeFromCart(Product product) {
    _items.remove(product);
    notifyListeners();
  }

  void toggleFavorite(Product product) {
    if (_favorites.contains(product)) {
      _favorites.remove(product);
    } else {
      _favorites.add(product);
    }
    notifyListeners();
  }
}