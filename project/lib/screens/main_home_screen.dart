import 'package:flutter/material.dart';
import 'home_page.dart';

class MainHomeScreen extends StatelessWidget {
  final String username;
  final String email;

  const MainHomeScreen({
    super.key,
    required this.username,
    required this.email,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(body: HomePage(username: username, email: email));
  }
}
