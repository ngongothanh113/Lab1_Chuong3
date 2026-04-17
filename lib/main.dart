import 'package:flutter/material.dart';
import 'screens/home_screen.dart';
import 'screens/detail_screen.dart';
import 'models/product.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',

      // 👉 ROUTES (Named Routes)
      routes: {
        '/': (context) => HomeScreen(),
        '/detail': (context) {
          final product =
              ModalRoute.of(context)!.settings.arguments as Product;
          return DetailScreen(product: product);
        },
      },
    );
  }
}