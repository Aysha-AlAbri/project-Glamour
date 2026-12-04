import 'package:flutter/material.dart';
import 'package:glamourbeautyproject/screens/favorites_provider.dart';
import 'package:provider/provider.dart';

import 'cart_screen.dart';
import 'favorites_screen.dart';
import 'product.dart';
import 'cart_provider.dart';

class MakeupScreen extends StatefulWidget {
  const MakeupScreen({super.key});

  @override
  State<MakeupScreen> createState() => _MakeupScreen();
}

class _MakeupScreen extends State<MakeupScreen> {
  final List<Product> products = [
    Product(name: 'Matte Lipstick', description: 'by Fenty Beauty', price: 29.99, imagePath: 'assets/lipstick.png', rating: 5, id: '1'),
    Product(name: 'Glow Highlighter', description: 'by Rare Beauty', price: 24.99, imagePath: 'assets/highlighter.png', rating: 2.5, id: '2'),
    Product(name: 'Brush', description: 'by Maybelline', price: 19.50, imagePath: 'assets/blush2.png', rating: 3, id: '3'),
    Product(name: 'Nude Eyeshadow', description: 'by Huda Beauty', price: 35.00, imagePath: 'assets/eyeshadow.png', rating: 4, id: '4'),
    Product(name: 'Eyeliner', description: 'by NYX', price: 12.00, imagePath: 'assets/eyeliner.png', rating: 4, id: '5'),
    Product(name: 'Blush', description: 'by Sephora', price: 18.75, imagePath: 'assets/blush.png', rating: 3.5, id: '6'),
    Product(name: 'Foundation', description: 'by NARS', price: 42.00, imagePath: 'assets/foundation.png', rating: 5, id: '7'),
    Product(name: 'Mascara', description: 'by L\'Oreal', price: 16.99, imagePath: 'assets/maskcara.png', rating: 4, id: '8'),
    Product(name: 'Lip Gloss', description: 'by Kylie Cosmetics', price: 22.00, imagePath: 'assets/lipgloss.png', rating: 3, id: '9'),
    Product(name: 'Compact Powder', description: 'by MAC', price: 30.00, imagePath: 'assets/powder.png', rating: 4, id: '10'),
  ];

  @override
  Widget build(BuildContext context) {
    final cartProvider = Provider.of<CartProvider>(context);
    final favoritesProvider = Provider.of<FavoritesProvider>(context);

    return Scaffold(
      backgroundColor: const Color(0xfff8f8f8),
      appBar: AppBar(
        title: const Text('Makeup'),
        backgroundColor: Colors.pink[100],
        centerTitle: true,
        elevation: 0,
        actions: [
          IconButton(
            icon: const Icon(Icons.shopping_cart),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const CartScreen(cartItems: [])),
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
              'Makeup Products',
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),
            Expanded(
              child: ListView.builder(
                itemCount: products.length,
                itemBuilder: (context, index) {
                  final makeup = products[index];
                  final isFavorite = favoritesProvider.isFavorite(makeup);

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
                            makeup.imagePath,
                            height: 120,
                            width: 120,
                            fit: BoxFit.contain,
                          ),
                        ),
                        Expanded(
                          child: Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  makeup.name,
                                  style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                                ),
                                Text(
                                  makeup.description,
                                  style: const TextStyle(color: Colors.grey, fontSize: 13),
                                ),
                                const SizedBox(height: 6),
                                Text(
                                  'OMR ${makeup.price.toStringAsFixed(2)}',
                                  style: const TextStyle(color: Colors.pink, fontWeight: FontWeight.bold),
                                ),
                                const SizedBox(height: 6),
                                Row(
                                  children: List.generate(5, (i) {
                                    return Icon(
                                      Icons.star,
                                      size: 16,
                                      color: i < makeup.rating.round()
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
                                isFavorite ? Icons.favorite : Icons.favorite_border,
                                color: isFavorite ? Colors.pink : Colors.grey,
                              ),
                              onPressed: () {
                                setState(() {
                                  favoritesProvider.toggleFavorite(makeup);
                                });
                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(
                                    content: Text(isFavorite
                                        ? '${makeup.name} removed from favorites'
                                        : '${makeup.name} added to favorites'),
                                    backgroundColor: Colors.pink[200],
                                    duration: const Duration(seconds: 1),
                                  ),
                                );
                              },
                            ),
                            IconButton(
                              icon: const Icon(Icons.add_shopping_cart, color: Colors.black54),
                              onPressed: () {
                                setState(() {
                                  cartProvider.addToCart(makeup);
                                });
                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(
                                    content: Text('${makeup.name} added to cart'),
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
