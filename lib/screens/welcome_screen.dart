import 'package:flutter/material.dart';

import '../theme/app_theme.dart';
import 'login_screen.dart';

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            return SingleChildScrollView(
              padding: const EdgeInsets.all(16.0),
              child: ConstrainedBox(
                constraints: BoxConstraints(
                  minHeight: constraints.maxHeight,
                ),
                child: Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Image.asset(
                        'assets/logo.png', // Replace with your image path
                        width: 80,
                        height: 80,
                      ),

                      Text(
                        'SmartLaundry',
                        style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: AppTheme.primaryColor), // Replace with your desired color
                      ),

                      SizedBox(height: 30), // Add some spacing between the image and text

                      Image.asset(
                        'assets/laundry.png', // Replace with your image path
                        width: 350,
                      ),

                      SizedBox(height: 20), // Add some spacing between the image and text

                      Text(
                        'Kelola Laundry \nlebih mudah',
                        style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold), // Replace with your desired color
                      ),

                      SizedBox(height: 10), // Add some spacing between the image and text

                      Text(
                        'Transaksi cepat, opersional tertata',
                        style: TextStyle(fontSize: 20), // Replace with your desired color
                      ),

                      SizedBox(height: 20), 

                      ElevatedButton(
                        onPressed: () {
                          // Navigate to the next screen
                          Navigator.push(
                            context,
                            MaterialPageRoute(builder: (context) => const LoginScreen()), // Replace with your next screen
                          );
                        },
                        child: const Text('Masuk', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)), // Replace with your desired color
                      ),

                      SizedBox(height: 10),

                      Text(
                        'Untuk owner dan staff',
                        style: TextStyle(fontSize: 16), // Replace with your desired color
                      ),
                    ],
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}