import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'cart_provider.dart';
import 'product.dart';
import 'payment_screen.dart';

class CartScreen extends StatelessWidget {
  const CartScreen({super.key, required List<Product> cartItems});

  @override
  Widget build(BuildContext context) {
    final cart = Provider.of<CartProvider>(context);
    

    return Scaffold(
      appBar: AppBar(
        title: const Text('My Cart'),
        backgroundColor: Colors.pink[100],
      ),
      body: cart.items.isEmpty
          ? const Center(child: Text('Your cart is empty 😕'))
          : Column(
              children: [
                Expanded(
                  child: ListView.builder(
                    itemCount: cart.items.length,
                    itemBuilder: (context, index) {
                      final item = cart.items[index];
                      return ListTile(
                        leading: Image.asset(item.imagePath, height: 60, width: 60),
                        title: Text(item.name),
                        subtitle: Text('\OMR${item.price.toStringAsFixed(2)}'),
                        trailing: IconButton(
                          icon: const Icon(Icons.delete),
                          onPressed: () => cart.removeFromCart(item),
                        ),
                      );
                    },
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Text('Total: \OMR${cart.totalAmount.toStringAsFixed(2)}'),
                ),
                ElevatedButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => PaymentScreen(cartItems: cart.items),
                      ),
                    );
                  },
                  child: const Text('Pay Now'),
                ),
              ],
            ),
    );
  }
}
