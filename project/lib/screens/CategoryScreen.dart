import 'package:flutter/material.dart';

class CategoryScreen extends StatelessWidget {
  final String categoryRoute;

  const CategoryScreen({super.key, required this.categoryRoute});

  @override
  Widget build(BuildContext context) {
    // هنا يمكنك إضافة المحتوى الذي سيظهر عند الانتقال إلى الصفحة
    return Scaffold(
      appBar: AppBar(title: Text(categoryRoute)),
      body: Center(
        child: Text(
          'This is the $categoryRoute category',
          style: TextStyle(fontSize: 24),
        ),
      ),
    );
  }
}
