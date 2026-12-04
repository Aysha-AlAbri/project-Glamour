import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'cart_screen.dart';
import 'product.dart';
import 'favorites_provider.dart';
import 'cart_provider.dart';

class FavoritesScreen extends StatelessWidget {
  const FavoritesScreen({super.key, required List<Product> favoriteProducts});

  @override
  Widget build(BuildContext context) {
    final favoriteProducts = context.watch<FavoritesProvider>().favoriteItems;
    final cartProvider = context.watch<CartProvider>();

    void addToCart(Product product) {
      cartProvider.addToCart(product);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('${product.name} added to cart!'),
          backgroundColor: const Color.fromARGB(255, 119, 160, 120),
          duration: const Duration(seconds: 1),
        ),
      );
    }

    void removeFromFavorites(Product product) {
      context.read<FavoritesProvider>().removeFromFavorites(product);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('${product.name} removed from favorites!'),
          backgroundColor: const Color.fromARGB(255, 228, 173, 173),
          duration: const Duration(seconds: 1),
        ),
      );
    }

    void navigateToCart() {
      Navigator.push(
        context,
        MaterialPageRoute(builder: (_) => const CartScreen(cartItems: [],)),
      );
    }

    return Scaffold(
      backgroundColor: const Color(0xfff8f8f8),
      appBar: AppBar(
        title: const Text('My Favorites'),
        centerTitle: true,
        backgroundColor: Colors.pink[100],
        actions: [
          IconButton(
            icon: const Icon(Icons.shopping_cart),
            onPressed: navigateToCart,
          ),
        ],
      ),
      body: favoriteProducts.isEmpty
          ? const Center(child: Text('No favorites yet 😔'))
          : ListView.builder(
              padding: const EdgeInsets.all(12),
              itemCount: favoriteProducts.length,
              itemBuilder: (context, index) {
                final product = favoriteProducts[index];
                return Card(
                  margin: const EdgeInsets.symmetric(vertical: 8),
                  elevation: 3,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(12.0),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        ClipRRect(
                          borderRadius: BorderRadius.circular(8),
                          child: Image.asset(
                            product.imagePath,
                            height: 80,
                            width: 80,
                            fit: BoxFit.cover,
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                product.name,
                                style: const TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                product.description,
                                style: const TextStyle(
                                  fontSize: 13,
                                  color: Colors.grey,
                                ),
                              ),
                              const SizedBox(height: 6),
                              Text(
                                '\$${product.price.toStringAsFixed(2)}',
                                style: const TextStyle(
                                  fontSize: 14,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.pink,
                                ),
                              ),
                            ],
                          ),
                        ),
                        Row(
                          children: [
                            IconButton(
                              icon: const Icon(
                                Icons.delete,
                                color: Color.fromARGB(255, 213, 152, 147),
                              ),
                              onPressed: () => removeFromFavorites(product),
                            ),
                            IconButton(
                              icon: const Icon(
                                Icons.add_shopping_cart,
                                color: Color.fromARGB(255, 186, 141, 175),
                              ),
                              onPressed: () => addToCart(product),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
    );
  }
}
