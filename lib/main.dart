import 'package:flutter/material.dart';
import 'package:glamourbeautyproject/screens/favorites_provider.dart';
import 'package:glamourbeautyproject/screens/sign_in_screen.dart';
import 'package:provider/provider.dart';
import 'screens/onboarding_screen.dart';
import 'screens/cart_provider.dart';
import 'package:firebase_core/firebase_core.dart';
import 'firebase_options.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);

  final favoritesProvider = FavoritesProvider();
  await favoritesProvider.loadFavorites();

  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => CartProvider()),
        ChangeNotifierProvider(create: (_) => favoritesProvider),
      ],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Happy Moment',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primaryColor: const Color.fromARGB(255, 145, 108, 120),
        fontFamily: 'Poppins',
        scaffoldBackgroundColor: Colors.white,
        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.pinkAccent,
          foregroundColor: Colors.white,
        ),
      ),
      home: OnboardingScreen(),
      routes: {
        '/sign_in_screen': (context) => SignInScreen(),
        '/sign_in_screen': (context) => OnboardingScreen(),
      },
    );
  }
}
