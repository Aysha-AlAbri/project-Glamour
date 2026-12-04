import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';
import 'product.dart';

class FavoritesProvider with ChangeNotifier {
  List<Product> _favoriteItems = [];

  List<Product> get favoriteItems => _favoriteItems;

  Future<void> loadFavorites() async {
    final prefs = await SharedPreferences.getInstance();
    List<String>? favoriteJson = prefs.getStringList('favorites');
    if (favoriteJson != null) {
      _favoriteItems = favoriteJson
          .map((jsonStr) => Product.fromJson(json.decode(jsonStr)))
          .toList();
      notifyListeners();
    }
  }

  void addToFavorites(Product product) {
    if (!_favoriteItems.any((p) => p.id == product.id)) {
      _favoriteItems.add(product);
      _saveFavorites();
      notifyListeners();
    }
  }

 
  void removeFromFavorites(Product product) {
    _favoriteItems.removeWhere((p) => p.id == product.id);
    _saveFavorites();
    notifyListeners();
  }

  bool isFavorite(Product product) {
    return _favoriteItems.any((p) => p.id == product.id);
  }


  void toggleFavorite(Product product) {
    if (isFavorite(product)) {
      removeFromFavorites(product);
    } else {
      addToFavorites(product);
    }
  }

  
  Future<void> _saveFavorites() async {
    final prefs = await SharedPreferences.getInstance();
    List<String> favoriteJson =
        _favoriteItems.map((product) => json.encode(product.toJson())).toList();
    await prefs.setStringList('favorites', favoriteJson);
  }
}
