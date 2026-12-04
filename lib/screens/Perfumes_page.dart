import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'cart_provider.dart';
import 'favorites_provider.dart';
import 'cart_screen.dart';
import 'favorites_screen.dart';
import 'product.dart';

class PerfumesPage extends StatelessWidget {
  const PerfumesPage({super.key});

  final List<Product> perfumes = const [
    Product(
      name: 'Dior Sauvage',
      description: 'A fresh, woody fragrance...',
      price: 120.00,
      imagePath: 'assets/miss dior.png',
      rating: 4.5,
      id: '1'
    ),
    Product(
      name: 'Chanel No. 5',
      description: 'A timeless floral-aldehyde fragrance...',
      price: 150.00,
      imagePath: 'assets/prada.png',
      rating: 5.0,
      id: '2'
    ),
    Product(
      name: 'Tom Ford Black Orchid',
      description: 'An oriental floral fragrance...',
      price: 200.00,
      imagePath: 'assets/women.png',
      rating: 4.0,
      id: '3'
    ),
    Product(
      name: 'Creed Aventus',
      description: 'A powerful, sophisticated fragrance...',
      price: 300.00,
      imagePath: 'assets/si.png',
      rating: 4.8,
      id: '4'
    ),
    Product(
      name: 'Yves Saint Laurent La Nuit',
      description: 'A spicy, woody fragrance...',
      price: 120.00,
      imagePath: 'assets/YL.png',
      rating: 4.3,
      id: '5'
    ),
    Product(
      name: 'Chanel No. 5 L\'Eau',
      description: 'A modern interpretation of the classic...',
      price: 150.00,
      imagePath: 'assets/per.png',
      rating: 4.7,
      id: '6'
    ),
    Product(
      name: 'Tom Ford Black Orchid Parfum',
      description: 'A deeper, richer version...',
      price: 250.00,
      imagePath: 'assets/per1.png',
      rating: 4.6,
      id: '7'
    ),
    Product(
      name: 'Creed Aventus for Her',
      description: 'A feminine version of the iconic...',
      price: 300.00,
      imagePath: 'assets/cucc.png',
      rating: 5.0,
      id: '8'
    ),
    Product(
      name: 'Giorgio Armani Acqua di Gioia',
      description: 'A fresh, aquatic fragrance...',
      price: 110.00,
      imagePath: 'assets/chanel.png',
      rating: 4.4,
      id: '9'
    ),
    Product(
      name: 'Viktor & Rolf Flowerbomb',
      description: 'A rich floral fragrance...',
      price: 180.00,
      imagePath: 'assets/wper.png',
      rating: 4.9,
      id: '10'
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final cartProvider = Provider.of<CartProvider>(context);
    final favoritesProvider = Provider.of<FavoritesProvider>(context);

    return Scaffold(
      backgroundColor: const Color(0xfff8f8f8),
      appBar: AppBar(
        title: const Text('Perfumes'),
        backgroundColor: Colors.pink[100],
        centerTitle: true,
        elevation: 0,
        actions: [
          IconButton(
            icon: const Icon(Icons.shopping_cart),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => CartScreen(
                    cartItems: cartProvider.cartItems,
                  ),

                ),
              );
            },
          ),
          IconButton(
            icon: const Icon(Icons.favorite),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => FavoritesScreen(
                    favoriteProducts: favoritesProvider.favoriteItems,
                  ),
                ),
              );
            },
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Perfume Products',
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),
            Expanded(
              child: ListView.builder(
                itemCount: perfumes.length,
                itemBuilder: (context, index) {
                  final perfume = perfumes[index];
                  final isFavorite = favoritesProvider.isFavorite(perfume); // 

                  return Container(
                    margin: const EdgeInsets.only(bottom: 12),
                    decoration: BoxDecoration(
                      color: const Color.fromARGB(255, 239, 231, 237),
                      borderRadius: BorderRadius.circular(12),
                      boxShadow: const [
                        BoxShadow(color: Colors.black12, blurRadius: 4),
                      ],
                    ),
                    child: Row(
                      children: [
                        ClipRRect(
                          borderRadius: const BorderRadius.only(
                            topLeft: Radius.circular(12),
                            bottomLeft: Radius.circular(12),
                          ),
                          child: Image.asset(
                            perfume.imagePath,
                            height: 120,
                            width: 120,
                            fit: BoxFit.contain,
                          ),
                        ),
                        Expanded(
                          child: Padding(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 12,
                              vertical: 10,
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  perfume.name,
                                  style: const TextStyle(
                                    fontWeight: FontWeight.bold,
                                    fontSize: 16,
                                  ),
                                ),
                                Text(
                                  perfume.description,
                                  style: const TextStyle(
                                    color: Colors.grey,
                                    fontSize: 13,
                                  ),
                                ),
                                const SizedBox(height: 6),
                                Text(
                                  'OMR ${perfume.price.toStringAsFixed(2)}',
                                  style: const TextStyle(
                                    color: Colors.pink,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                const SizedBox(height: 6),
                                Row(
                                  children: List.generate(5, (i) {
                                    return Icon(
                                      Icons.star,
                                      size: 16,
                                      color: i < perfume.rating.round()
                                          ? Colors.amber
                                          : Colors.grey[300],
                                    );
                                  }),
                                ),
                              ],
                            ),
                          ),
                        ),
                        Column(
                          children: [
                            IconButton(
                              icon: Icon(
                                isFavorite
                                    ? Icons.favorite
                                    : Icons.favorite_border,
                                color: isFavorite ? Colors.pink : Colors.grey,
                              ),
                              onPressed: () {
                                 favoritesProvider.toggleFavorite(perfume);
                              },
                            ),
                            IconButton(
                              icon: const Icon(
                                Icons.add_shopping_cart,
                                color: Colors.black54,
                              ),
                              onPressed: () {
                                cartProvider.addToCart(perfume);
                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(
                                    content: Text(
                                      '${perfume.name} added to cart',
                                    ),
                                    backgroundColor: Colors.pink[200],
                                    duration: const Duration(seconds: 1),
                                  ),
                                );
                              },
                            ),
                          ],
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
