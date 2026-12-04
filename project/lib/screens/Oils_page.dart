import 'package:flutter/material.dart';
import 'package:glamourbeautyproject/screens/favorites_provider.dart';
import 'package:provider/provider.dart';
import 'cart_screen.dart';
import 'favorites_screen.dart';
import 'cart_provider.dart';
import 'product.dart';


class OilsScreen extends StatefulWidget {
  const OilsScreen({super.key});

  @override
  State<OilsScreen> createState() => _OilsScreenState();
}

class _OilsScreenState extends State<OilsScreen> {
  List<Product> products = [
    Product(
      name: 'Moroccan Argan Oil',
      description:
          'A deeply nourishing oil rich in essential fatty acids, antioxidants, and vitamin E. It helps moisturize, repair, and restore hair and skin.',
      price: 25.99,
      imagePath: 'assets/oil1.png',
      rating: 4.5, id: '1',
    ),
    Product(
      name: 'Tropic Isle Coconut Oil',
      description:
          '100% pure, organic coconut oil known for its moisturizing and soothing properties. Great for hair, skin, and a natural makeup remover.',
      price: 18.50,
      imagePath: 'assets/oil2.png',
      rating: 4.0,
       id: '2'
    ),
    Product(
      name: 'Heritage Store Castor Oil',
      description:
          'Cold-pressed castor oil that promotes healthy hair growth, moisturizes the skin, and can be used for lash and brow enhancement.',
      price: 14.75,
      imagePath: 'assets/oil3.png',
      rating: 3.5,
      id: '3'
    ),
    Product(
      name: 'Mielle Organics Rosemary Oil',
      description:
          'Rosemary essential oil known for stimulating hair growth and improving scalp health. It also provides an energizing and refreshing aroma.',
      price: 20.00,
      imagePath: 'assets/oil4.png',
      rating: 5.0,
      id: '4'
    ),
    Product(
      name: 'Tea Tree Oil',
      description:
          'A powerful oil with antibacterial and antifungal properties. Used for treating acne, dandruff, and promoting a clean, healthy scalp.',
      price: 15.00,
      imagePath: 'assets/oil5.png',
      rating: 4.2,
      id: '5'
    ),
    Product(
      name: 'Jojoba Oil',
      description:
          'A lightweight, non-greasy oil that mimics the skin\'s natural oils. It moisturizes, reduces inflammation, and can be used for hair and skin.',
      price: 18.99,
      imagePath: 'assets/oil6.png',
      rating: 4.4,
      id: '6'
    ),
    Product(
      name: 'Lavender Oil',
      description:
          'Known for its calming and relaxing properties, lavender oil is used to relieve stress, improve sleep, and promote hair growth.',
      price: 12.50,
      imagePath: 'assets/oil7.png',
      rating: 4.7,
      id: '7'
    ),
    Product(
      name: 'Grapeseed Oil',
      description:
          'A lightweight oil that helps with moisturizing and improving skin elasticity. It is also used to promote hair health and prevent hair loss.',
      price: 17.00,
      imagePath: 'assets/oil8.png',
      rating: 4.3,
      id: '8'
    ),
    Product(
      name: 'Vitamin E Oil',
      description:
          'Rich in antioxidants, Vitamin E oil is ideal for promoting healthy skin, reducing scars, and improving the appearance of aging skin.',
      price: 22.00,
      imagePath: 'assets/oil9.png',
      rating: 4.8,
      id: '9'
    ),
    Product(
      name: 'Olive Oil',
      description:
          'A deeply moisturizing oil packed with antioxidants. Perfect for hydrating dry skin and improving the strength and shine of hair.',
      price: 19.99,
      imagePath: 'assets/oil10.png',
      rating: 4.6,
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
        title: const Text('Oils'),
        backgroundColor: Colors.pink[100],
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.shopping_cart),
            onPressed: () {
              final cartItems = cartProvider.cartItems; 
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => CartScreen(cartItems: cartItems),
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
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            const Text(
              'Oil Products',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),
            Expanded(
              child: ListView.builder(
                itemCount: products.length,
                itemBuilder: (context, index) {
                  final product = products[index];
                  final isFavorite = favoritesProvider.isFavorite(product); // 

                  return Card(
                    elevation: 4,
                    margin: const EdgeInsets.symmetric(vertical: 8),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: ListTile(
                      leading: ClipRRect(
                        borderRadius: BorderRadius.circular(8),
                        child: Image.asset(product.imagePath, width: 60, height: 60, fit: BoxFit.cover),
                      ),
                      title: Text(
                        product.name,
                        style: const TextStyle(fontWeight: FontWeight.bold),
                      ),
                      subtitle: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(product.description, style: const TextStyle(fontSize: 12, color: Colors.grey)),
                          const SizedBox(height: 4),
                          Text('OMR ${product.price.toStringAsFixed(2)}', style: const TextStyle(color: Colors.pink, fontWeight: FontWeight.bold)),
                          Row(
                            children: List.generate(5, (i) {
                              return Icon(
                                Icons.star,
                                size: 16,
                                color: i < product.rating.round() ? Colors.amber : Colors.grey[300],
                              );
                            }),
                          ),
                        ],
                      ),
                      trailing: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          IconButton(
                            icon: Icon(
                              isFavorite ? Icons.favorite : Icons.favorite_border,
                              color: isFavorite ? Colors.pink : Colors.grey,
                            ),
                            onPressed: () {
                              favoritesProvider.toggleFavorite(product); 
                            },
                          ),
                          IconButton(
                            icon: const Icon(Icons.add_shopping_cart, color: Colors.black54),
                            onPressed: () {
                              cartProvider.addToCart(product);
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  content: Text('${product.name} added to cart'),
                                  backgroundColor: Colors.pink[200],
                                  duration: const Duration(seconds: 1),
                                ),
                              );
                            },
                          ),
                        ],
                      ),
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