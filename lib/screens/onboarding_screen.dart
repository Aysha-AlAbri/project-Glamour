import 'package:flutter/material.dart';
import 'sign_in_screen.dart';

class OnboardingScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        fit: StackFit.expand, 
        children: [
          Opacity(
            opacity: 0.04, 
            child: Image.asset(
              'assets/img2.png', 
              fit: BoxFit.cover, 
            ),
          ),
         
          Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Image.asset('assets/img1.png', height: 300, width: 300),
                SizedBox(height: 20),
                Text(
                  'Make your Happy moment',
                  style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                ),
                Padding(
                  padding: const EdgeInsets.all(20.0),
                  child: Text(
                    '''Welcome to our luxurious world, where the finest products reflect your exquisite taste.
                       Enjoy an unparalleled shopping experience and indulge in the latest trends that combine elegance and quality.''',
                    textAlign: TextAlign.center,
                  ),
                ),
                ElevatedButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => SignInScreen()),
                    );
                  },
                  child: Text('Get Started'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Color.fromARGB(255, 145, 108, 120),
                    foregroundColor: Colors.black,
                    textStyle: TextStyle(
                      fontFamily: 'Poppins',
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
