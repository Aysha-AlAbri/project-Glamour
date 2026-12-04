import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'creams_page.dart';
import 'makeup_page.dart';
import 'Perfumes_page.dart';
import 'Oils_page.dart';
import 'cart_screen.dart';
import 'favorites_screen.dart';
import 'product.dart';

class HomePage extends StatefulWidget {
  final String username;
  final String email;

  const HomePage({super.key, required this.username, required this.email});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  List<Product> cartItems = [];

  final List<Map<String, String>> categories = const [
    {'title': 'Creams', 'icon': '🧴', 'route': 'creams'},
    {'title': 'Makeup', 'icon': '💄', 'route': 'makeup'},
    {'title': 'Perfumes', 'icon': '🌸', 'route': 'perfumes'},
    {'title': 'Oils', 'icon': '🪔', 'route': 'oils'},
  ];

  void addToCart(Product product) {
    setState(() {
      cartItems.add(product);
    });
  }

  void removeFromCart(Product product) {
    setState(() {
      cartItems.remove(product);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: NavBar(
        cartItems: cartItems,
        username: widget.username,
        email: widget.email,
      ),
      appBar: AppBar(
        title: const Text(
          'Glamour Beauty',
          style: TextStyle(
            fontFamily: 'Poppins-Medium',
            fontSize: 25,
            fontWeight: FontWeight.bold,
            color: Color(0xFF3F2C38),
          ),
        ),
        centerTitle: true,
        backgroundColor: Color.fromARGB(255, 226, 190, 237),
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Search & Profile
              Row(
                children: [
                  Expanded(
                    child: TextField(
                      decoration: InputDecoration(
                        hintText: 'Search for a product...',
                        fillColor: Colors.grey[200],
                        filled: true,
                        contentPadding: const EdgeInsets.symmetric(
                          horizontal: 20,
                        ),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(30),
                          borderSide: BorderSide.none,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 10),
                  GestureDetector(
                    onTap: () {
                      print('Search tapped');
                    },
                    child: const CircleAvatar(
                      radius: 22,
                      backgroundColor: Color.fromARGB(255, 211, 127, 175),
                      child: Icon(
                        Icons.search,
                        color: Color.fromARGB(255, 63, 44, 56),
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 20),

              // Welcome
              Text(
                'Welcome, ${widget.username} 👋',
                style: const TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Text(
                'Good Evening, beauty!',
                style: TextStyle(fontSize: 16, color: Colors.grey[600]),
              ),
              const SizedBox(height: 20),

              // Categories
              const Text(
                'Categories',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 10),

              GridView.count(
                crossAxisCount: 4,
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                crossAxisSpacing: 10,
                mainAxisSpacing: 10,
                children:
                    categories.map((category) {
                      return GestureDetector(
                        onTap: () {
                          Widget page;
                          switch (category['route']) {
                            case 'creams':
                              page = const CreamsPage();
                              break;
                            case 'makeup':
                              page = const MakeupScreen();
                              break;
                            case 'perfumes':
                              page = const PerfumesPage();
                              break;
                            case 'oils':
                              page = const OilsScreen();
                              break;
                            default:
                              page = const Scaffold(
                                body: Center(child: Text('Not Found')),
                              );
                          }

                          Navigator.of(
                            context,
                          ).push(MaterialPageRoute(builder: (context) => page));
                        },
                        child: Container(
                          decoration: BoxDecoration(
                            color: const Color.fromARGB(255, 243, 228, 240),
                            borderRadius: BorderRadius.circular(15),
                            boxShadow: const [
                              BoxShadow(
                                color: Colors.black12,
                                blurRadius: 4,
                                offset: Offset(0, 2),
                              ),
                            ],
                          ),
                          padding: const EdgeInsets.all(10),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text(
                                category['icon'] ?? '',
                                style: const TextStyle(fontSize: 30),
                              ),
                              const SizedBox(height: 5),
                              Text(
                                category['title'] ?? '',
                                style: const TextStyle(
                                  fontSize: 14,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ],
                          ),
                        ),
                      );
                    }).toList(),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// Drawer
class NavBar extends StatelessWidget {
  final List<Product> cartItems;
  final String username;
  final String email;

  const NavBar({
    super.key,
    required this.cartItems,
    required this.username,
    required this.email,
  });

  @override
  Widget build(BuildContext context) {
    return Drawer(
      backgroundColor: const Color.fromARGB(255, 235, 226, 240),
      child: ListView(
        children: [
          UserAccountsDrawerHeader(
            accountName: Text(
              username,
              style: const TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 18,
                color: Color.fromARGB(255, 63, 8, 32),
              ),
            ),
            accountEmail: Text(
              email,
              style: const TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 18,
                color: Color.fromARGB(255, 63, 8, 32),
              ),
            ),
            currentAccountPicture: const CircleAvatar(
              backgroundColor: Color.fromARGB(255, 159, 134, 134),
              child: ClipOval(
                child: Image(
                  image: AssetImage('assets/profile.png'),
                  width: 90,
                  height: 90,
                  fit: BoxFit.cover,
                ),
              ),
            ),
            decoration: const BoxDecoration(
              image: DecorationImage(
                image: AssetImage('assets/background.png'),
                fit: BoxFit.cover,
              ),
            ),
          ),

          ListTile(
            leading: const Icon(Icons.shopping_cart),
            title: Text(
              'Cart',
              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
            ),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => CartScreen(cartItems: cartItems),
                ),
              );
            },
          ),
          ListTile(
            leading: const Icon(Icons.favorite),
            title: const Text(
              'Favorites',
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
            ),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => FavoritesScreen(favoriteProducts: []),
                ),
              );
            },
          ),
          ListTile(
            leading: const Icon(Icons.settings),
            title: const Text(
              'Settings',
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
            ),
            onTap: () {},
          ),
          const Divider(),
          ListTile(
            leading: const Icon(Icons.exit_to_app),
            title: const Text(
              'Exit',
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
            ),
            onTap: () async {
              await FirebaseAuth.instance.signOut();

              Navigator.pushReplacementNamed(context, '/sign_in_screen');
            },
          ),
        ],
      ),
    );
  }
}
