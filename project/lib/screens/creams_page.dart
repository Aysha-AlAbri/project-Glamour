import 'package:flutter/material.dart';
import 'package:glamourbeautyproject/screens/cart_provider.dart';
import 'package:provider/provider.dart';
import 'cart_screen.dart';
import 'favorites_screen.dart';
import 'product.dart';
import 'favorites_provider.dart'; // ✅ تأكد من استيراد FavoritesProvider

class CreamsPage extends StatefulWidget {
  const CreamsPage({super.key});

  @override
  State<CreamsPage> createState() => _CreamsPageState();
}

class _CreamsPageState extends State<CreamsPage> {
  List<Product> creams = [
    Product(
      name: 'Moisturizing Cream',
      description: 'by Neutrogena',
      price: 25.00,
      imagePath: 'assets/cream1.png',
      rating: 4.2,
      id: '1',
    ),
    Product(
      name: 'Olay Regenerist Micro-Sculpting Cream',
      description:
          'A luxurious anti-aging cream that helps visibly reduce wrinkles.',
      price: 35.00,
      imagePath: 'assets/cream2.png',
      rating: 4.8,
      id: '2',
    ),
    Product(
      name: 'L\'Oreal Paris Revitalift Bright Reveal Moisturizer',
      description: 'Hydrating cream with Vitamin C to brighten skin.',
      price: 20.00,
      imagePath: 'assets/cream3.png',
      rating: 4.0,
      id: '3',
    ),
    Product(
      name: 'Pond\'s White Beauty Anti-Spot Cream',
      description: 'Reduces dark spots and uneven skin tone.',
      price: 15.00,
      imagePath: 'assets/cream4.png',
      rating: 3.5,
      id: '4',
    ),
    Product(
      name: 'Neutrogena Hydro Boost Water Gel',
      description: 'Provides intense moisture with hyaluronic acid.',
      price: 25.00,
      imagePath: 'assets/cream5.png',
      rating: 4.2,
      id: '5',
    ),
    Product(
      name: 'Olay Total Effects 7-in-1 Moisturizer',
      description: 'Fights 7 signs of aging while hydrating skin.',
      price: 28.99,
      imagePath: 'assets/cream6.png',
      rating: 4.7,
      id: '6',
    ),
    Product(
      name: 'L\'Oreal Paris Age Perfect Glow Oil',
      description: 'Deep hydration and enhances glow.',
      price: 22.00,
      imagePath: 'assets/cream7.png',
      rating: 4.3,
      id: '7',
    ),
    Product(
      name: 'Pond\'s Rejuveness Anti-Wrinkle Cream',
      description: 'Reduces fine lines and wrinkles.',
      price: 18.50,
      imagePath: 'assets/cream8.png',
      rating: 4.1,
      id: '8',
    ),
    Product(
      name: 'Olay Complete Moisturizer with SPF 15',
      description: 'Lightweight moisturizer with UV protection.',
      price: 14.99,
      imagePath: 'assets/cream9.png',
      rating: 4.5,
      id: '9',
    ),
    Product(
      name: 'Neutrogena Rapid Wrinkle Repair Cream',
      description: 'Uses Retinol to reduce wrinkles.',
      price: 32.00,
      imagePath: 'assets/cream10.png',
      rating: 4.4,
      id: '10',
    ),
    Product(
      name: 'QV Cream',
      description: 'Soft cream for body',
      price: 17.00,
      imagePath: 'assets/qv.png',
      rating: 5.0,
      id: '11',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final cartProvider = Provider.of<CartProvider>(context);
    final favoritesProvider = Provider.of<FavoritesProvider>(context);

    return Scaffold(
      backgroundColor: const Color(0xfff8f8f8),
      appBar: AppBar(
        title: const Text('Creams'),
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
                  builder: (_) => CartScreen(cartItems: cartProvider.cartItems),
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
                  builder:
                      (_) => FavoritesScreen(
                        favoriteProducts:
                            favoritesProvider
                                .favoriteItems, // ✅ استخدام FavoritesProvider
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
              'Cream Products',
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),
            Expanded(
              child: ListView.builder(
                itemCount: creams.length,
                itemBuilder: (context, index) {
                  final cream = creams[index];
                  final isFavorite = favoritesProvider.isFavorite(
                    cream,
                  ); // ✅ استخدام FavoritesProvider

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
                            cream.imagePath,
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
                                  cream.name,
                                  style: const TextStyle(
                                    fontWeight: FontWeight.bold,
                                    fontSize: 16,
                                  ),
                                ),
                                Text(
                                  cream.description,
                                  style: const TextStyle(
                                    color: Colors.grey,
                                    fontSize: 13,
                                  ),
                                ),
                                const SizedBox(height: 6),
                                Text(
                                  'OMR ${cream.price.toStringAsFixed(2)}',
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
                                      color:
                                          i < cream.rating.round()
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
                                favoritesProvider.toggleFavorite(
                                  cream,
                                ); // ✅ تفعيل الفافوريت
                              },
                            ),
                            IconButton(
                              icon: const Icon(
                                Icons.add_shopping_cart,
                                color: Colors.black54,
                              ),
                              onPressed: () {
                                cartProvider.addToCart(cream); // ✅ إضافة للسلة
                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(
                                    content: Text(
                                      '${cream.name} added to cart',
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
