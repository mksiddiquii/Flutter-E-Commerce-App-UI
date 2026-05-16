import 'package:e_commerce/screen/SplashScreen.dart';
import 'package:flutter/material.dart';
void main() {
  runApp(const ECommerce());
}

class ECommerce extends StatelessWidget {
  const ECommerce
({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      
      home:SplashScreen()
    );
  }
}