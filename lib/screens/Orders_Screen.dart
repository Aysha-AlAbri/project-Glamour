import 'package:flutter/material.dart';

class OrdersScreen extends StatelessWidget {
  const OrdersScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Orders'),
        backgroundColor: Colors.pink[100],
      ),
      body: ListView.builder(
        itemCount: 5, 
        itemBuilder: (context, index) {
          return Card(
            margin: const EdgeInsets.all(10),
            child: ListTile(
              leading: const Icon(Icons.shopping_bag),
              title: Text('Order #${1000 + index}'),
              subtitle: const Text('Status: Pending'),
              trailing: const Icon(Icons.arrow_forward_ios),
              onTap: () {
              },
            ),
          );
        },
      ),
    );
  }
}
