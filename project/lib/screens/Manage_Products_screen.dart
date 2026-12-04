import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class Product {
  final String name;
  final String description;
  final double price;
  final String imagePath;
  final double rating;
  final String id;

  Product({
    required this.name,
    required this.description,
    required this.price,
    required this.imagePath,
    required this.rating,
    required this.id,
  });

  Map<String, dynamic> toMap() {
    return {
      'name': name,
      'description': description,
      'price': price,
      'imagePath': imagePath,
      'rating': rating,
      'id': id,
    };
  }

  factory Product.fromMap(Map<String, dynamic> map) {
    return Product(
      name: map['name'] ?? '',
      description: map['description'] ?? '',
      price: (map['price'] != null) ? (map['price'] as num).toDouble() : 0.0,
      imagePath: map['imagePath'] ?? '',
      rating: (map['rating'] != null) ? (map['rating'] as num).toDouble() : 0.0,
      id: map['id'] ?? '',
    );
  }

  Product copyWith({
    String? name,
    String? description,
    double? price,
    String? imagePath,
    double? rating,
  }) {
    return Product(
      name: name ?? this.name,
      description: description ?? this.description,
      price: price ?? this.price,
      imagePath: imagePath ?? this.imagePath,
      rating: rating ?? this.rating,
      id: this.id,
    );
  }
}

class ManageProductsScreen extends StatefulWidget {
  const ManageProductsScreen({super.key});

  @override
  _ManageProductsScreenState createState() => _ManageProductsScreenState();
}

class _ManageProductsScreenState extends State<ManageProductsScreen> {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  final List<Product> products = [
    Product(
      name: 'Moroccan Argan Oil',
      description:
          'A deeply nourishing oil rich in essential fatty acids, antioxidants, and vitamin E. It helps moisturize, repair, and restore hair and skin.',
      price: 25.99,
      imagePath: 'assets/oil1.png',
      rating: 4.5,
      id: '1',
    ),
    Product(
      name: 'Tropic Isle Coconut Oil',
      description:
          '100% pure, organic coconut oil known for its moisturizing and soothing properties. Great for hair, skin, and a natural makeup remover.',
      price: 18.50,
      imagePath: 'assets/oil2.png',
      rating: 4.0,
      id: '2',
    ),
    Product(
      name: 'Heritage Store Castor Oil',
      description:
          'Cold-pressed castor oil that promotes healthy hair growth, moisturizes the skin, and can be used for lash and brow enhancement.',
      price: 14.75,
      imagePath: 'assets/oil3.png',
      rating: 3.5,
      id: '3',
    ),
    Product(
      name: 'Mielle Organics Rosemary Oil',
      description:
          'Rosemary essential oil known for stimulating hair growth and improving scalp health. It also provides an energizing and refreshing aroma.',
      price: 20.00,
      imagePath: 'assets/oil4.png',
      rating: 5.0,
      id: '4',
    ),
    Product(
      name: 'Tea Tree Oil',
      description:
          'A powerful oil with antibacterial and antifungal properties. Used for treating acne, dandruff, and promoting a clean, healthy scalp.',
      price: 15.00,
      imagePath: 'assets/oil5.png',
      rating: 4.2,
      id: '5',
    ),
    Product(
      name: 'Jojoba Oil',
      description:
          'A lightweight, non-greasy oil that mimics the skin\'s natural oils. It moisturizes, reduces inflammation, and can be used for hair and skin.',
      price: 18.99,
      imagePath: 'assets/oil6.png',
      rating: 4.4,
      id: '6',
    ),
    Product(
      name: 'Lavender Oil',
      description:
          'Known for its calming and relaxing properties, lavender oil is used to relieve stress, improve sleep, and promote hair growth.',
      price: 12.50,
      imagePath: 'assets/oil7.png',
      rating: 4.7,
      id: '7',
    ),
    Product(
      name: 'Grapeseed Oil',
      description:
          'A lightweight oil that helps with moisturizing and improving skin elasticity. It is also used to promote hair health and prevent hair loss.',
      price: 17.00,
      imagePath: 'assets/oil8.png',
      rating: 4.3,
      id: '8',
    ),
    Product(
      name: 'Vitamin E Oil',
      description:
          'Rich in antioxidants, Vitamin E oil is ideal for promoting healthy skin, reducing scars, and improving the appearance of aging skin.',
      price: 22.00,
      imagePath: 'assets/oil9.png',
      rating: 4.8,
      id: '9',
    ),
    Product(
      name: 'Olive Oil',
      description:
          'A deeply moisturizing oil packed with antioxidants. Perfect for hydrating dry skin and improving the strength and shine of hair.',
      price: 19.99,
      imagePath: 'assets/oil10.png',
      rating: 4.6,
      id: '10',
    ),
    Product(
      name: 'Dior Sauvage',
      description: 'A fresh, woody fragrance...',
      price: 120.00,
      imagePath: 'assets/miss dior.png',
      rating: 4.5,
      id: '11',
    ),
    Product(
      name: 'Chanel No. 5',
      description: 'A timeless floral-aldehyde fragrance...',
      price: 150.00,
      imagePath: 'assets/prada.png',
      rating: 5.0,
      id: '12',
    ),
    Product(
      name: 'Tom Ford Black Orchid',
      description: 'An oriental floral fragrance...',
      price: 200.00,
      imagePath: 'assets/women.png',
      rating: 4.0,
      id: '13',
    ),
    Product(
      name: 'Creed Aventus',
      description: 'A powerful, sophisticated fragrance...',
      price: 300.00,
      imagePath: 'assets/si.png',
      rating: 4.8,
      id: '14',
    ),
    Product(
      name: 'Yves Saint Laurent La Nuit',
      description: 'A spicy, woody fragrance...',
      price: 120.00,
      imagePath: 'assets/YL.png',
      rating: 4.3,
      id: '15',
    ),
    Product(
      name: 'Chanel No. 5 L\'Eau',
      description: 'A modern interpretation of the classic...',
      price: 150.00,
      imagePath: 'assets/per.png',
      rating: 4.7,
      id: '16',
    ),
    Product(
      name: 'Tom Ford Black Orchid Parfum',
      description: 'A deeper, richer version...',
      price: 250.00,
      imagePath: 'assets/per1.png',
      rating: 4.6,
      id: '17',
    ),
    Product(
      name: 'Creed Aventus for Her',
      description: 'A feminine version of the iconic...',
      price: 300.00,
      imagePath: 'assets/cucc.png',
      rating: 5.0,
      id: '18',
    ),
    Product(
      name: 'Giorgio Armani Acqua di Gioia',
      description: 'A fresh, aquatic fragrance...',
      price: 110.00,
      imagePath: 'assets/chanel.png',
      rating: 4.4,
      id: '19',
    ),
    Product(
      name: 'Viktor & Rolf Flowerbomb',
      description: 'A rich floral fragrance...',
      price: 180.00,
      imagePath: 'assets/wper.png',
      rating: 4.9,
      id: '20',
    ),
    Product(
      name: 'Matte Lipstick',
      description: 'by Fenty Beauty',
      price: 29.99,
      imagePath: 'assets/lipstick.png',
      rating: 5.0,
      id: '21',
    ),
    Product(
      name: 'Glow Highlighter',
      description: 'by Rare Beauty',
      price: 24.99,
      imagePath: 'assets/highlighter.png',
      rating: 2.5,
      id: '22',
    ),
    Product(
      name: 'Brush',
      description: 'by Maybelline',
      price: 19.50,
      imagePath: 'assets/blush2.png',
      rating: 3.0,
      id: '23',
    ),
    Product(
      name: 'Nude Eyeshadow',
      description: 'by Huda Beauty',
      price: 35.00,
      imagePath: 'assets/eyeshadow.png',
      rating: 4.0,
      id: '24',
    ),
    Product(
      name: 'Eyeliner',
      description: 'by NYX',
      price: 12.00,
      imagePath: 'assets/eyeliner.png',
      rating: 4.0,
      id: '25',
    ),
    Product(
      name: 'Blush',
      description: 'by Sephora',
      price: 18.75,
      imagePath: 'assets/blush.png',
      rating: 3.5,
      id: '26',
    ),
    Product(
      name: 'Foundation',
      description: 'by NARS',
      price: 42.00,
      imagePath: 'assets/foundation.png',
      rating: 5.0,
      id: '27',
    ),
    Product(
      name: 'Mascara',
      description: 'by L\'Oreal',
      price: 16.99,
      imagePath: 'assets/maskcara.png',
      rating: 4.0,
      id: '28',
    ),
    Product(
      name: 'Lip Gloss',
      description: 'by Kylie Cosmetics',
      price: 22.00,
      imagePath: 'assets/lipgloss.png',
      rating: 3.0,
      id: '29',
    ),
    Product(
      name: 'Compact Powder',
      description: 'by MAC',
      price: 30.00,
      imagePath: 'assets/skincare2.png',
      rating: 4.0,
      id: '30',
    ),
    Product(
      name: 'Moisturizing Cream',
      description: 'by Neutrogena',
      price: 25.00,
      imagePath: 'assets/skincare.png',
      rating: 4.2,
      id: '31',
    ),
    Product(
      name: 'Olay Regenerist Micro-Sculpting Cream',
      description:
          'A luxurious anti-aging cream that helps visibly reduce wrinkles.',
      price: 35.00,
      imagePath: 'assets/cream2.png',
      rating: 4.8,
      id: '32',
    ),
    Product(
      name: 'Vaseline Intensive Care Lotion',
      description:
          'Provides intensive hydration to the skin for all-day moisture.',
      price: 12.99,
      imagePath: 'assets/cream3.png',
      rating: 4.0,
      id: '33',
    ),
    Product(
      name: 'QV Cream',
      description: 'Soft cream for body',
      price: 17.00,
      imagePath: 'assets/qv.png',
      rating: 5.0,
      id: '34',
    ),
  ];

  void editProduct(Product product) async {
    final nameController = TextEditingController(text: product.name);
    final descController = TextEditingController(text: product.description);
    final priceController = TextEditingController(
      text: product.price.toString(),
    );
    final imageController = TextEditingController(text: product.imagePath);
    final ratingController = TextEditingController(
      text: product.rating.toString(),
    );

    final updatedProduct = await showDialog<Product>(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text("Edit Product"),
          content: SingleChildScrollView(
            child: Column(
              children: [
                TextField(
                  controller: nameController,
                  decoration: const InputDecoration(labelText: "Name"),
                ),
                TextField(
                  controller: descController,
                  decoration: const InputDecoration(labelText: "Description"),
                ),
                TextField(
                  controller: priceController,
                  decoration: const InputDecoration(labelText: "Price"),
                  keyboardType: TextInputType.number,
                ),
                TextField(
                  controller: imageController,
                  decoration: const InputDecoration(labelText: "Image Path"),
                ),
                TextField(
                  controller: ratingController,
                  decoration: const InputDecoration(labelText: "Rating"),
                  keyboardType: TextInputType.number,
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text("Cancel"),
            ),
            ElevatedButton(
              onPressed: () {
                Navigator.pop(
                  context,
                  product.copyWith(
                    name: nameController.text,
                    description: descController.text,
                    price:
                        double.tryParse(priceController.text) ?? product.price,
                    imagePath: imageController.text,
                    rating:
                        double.tryParse(ratingController.text) ??
                        product.rating,
                  ),
                );
              },
              child: const Text("Save"),
            ),
          ],
        );
      },
    );

    if (updatedProduct != null) {
      setState(() {
        final index = products.indexWhere((p) => p.id == updatedProduct.id);
        if (index != -1) {
          products[index] = updatedProduct;
        }
      });
    }
  }

  void deleteProduct(Product product) {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text("Confirm Deletion"),
          content: const Text("Are you sure you want to delete this product?"),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.of(context).pop(); // Close the dialog
              },
              child: const Text("Cancel"),
            ),
            TextButton(
              onPressed: () {
                setState(() {
                  products.removeWhere((p) => p.id == product.id);
                });
                Navigator.of(context).pop(); // Close the dialog
              },
              child: const Text("Delete"),
            ),
          ],
        );
      },
    );
  }

  void addNewProduct() async {
    final nameController = TextEditingController();
    final descController = TextEditingController();
    final priceController = TextEditingController();
    final imageController = TextEditingController();
    final ratingController = TextEditingController();

    final newProduct = await showDialog<Product>(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text("Add New Product"),
          content: SingleChildScrollView(
            child: Column(
              children: [
                TextField(
                  controller: nameController,
                  decoration: const InputDecoration(labelText: "Name"),
                ),
                TextField(
                  controller: descController,
                  decoration: const InputDecoration(labelText: "Description"),
                ),
                TextField(
                  controller: priceController,
                  decoration: const InputDecoration(labelText: "Price"),
                  keyboardType: TextInputType.number,
                ),
                TextField(
                  controller: imageController,
                  decoration: const InputDecoration(labelText: "Image Path"),
                ),
                TextField(
                  controller: ratingController,
                  decoration: const InputDecoration(labelText: "Rating"),
                  keyboardType: TextInputType.number,
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text("Cancel"),
            ),
            ElevatedButton(
              onPressed: () async {
                final product = Product(
                  name: nameController.text,
                  description: descController.text,
                  price: double.tryParse(priceController.text) ?? 0.0,
                  imagePath: imageController.text,
                  rating: double.tryParse(ratingController.text) ?? 0.0,
                  id: DateTime.now().millisecondsSinceEpoch.toString(),
                );

                // Save to Firestore collection "products"
                await _firestore.collection('products').add(product.toMap());

                Navigator.pop(context, product);
              },
              child: const Text("Add"),
            ),
          ],
        );
      },
    );

    if (newProduct != null) {
      setState(() {
        products.add(newProduct);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Manage Products'),
        backgroundColor: Colors.pink[100],
      ),
      body: ListView.builder(
        itemCount: products.length,
        itemBuilder: (context, index) {
          final product = products[index];
          return ListTile(
            leading: Image.asset(
              product.imagePath,
              width: 50,
              height: 50,
              fit: BoxFit.cover,
            ),
            title: Text(product.name),
            subtitle: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Price: \OMR${product.price}'),
                Text('Rating: ${product.rating}'),
                Text('Description: ${product.description}'),
              ],
            ),
            trailing: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                IconButton(
                  icon: const Icon(
                    Icons.edit,
                    color: Color.fromARGB(255, 190, 147, 182),
                  ),
                  onPressed: () => editProduct(product),
                ),
                IconButton(
                  icon: const Icon(
                    Icons.delete,
                    color: Color.fromARGB(255, 164, 80, 74),
                  ),
                  onPressed: () => deleteProduct(product),
                ),
              ],
            ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.pink[200],
        child: const Icon(Icons.add),
        onPressed: () {
          addNewProduct();
        },
      ),
    );
  }
}
