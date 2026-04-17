import 'package:flutter/material.dart';
import '../models/product.dart';
import 'detail_screen.dart';

class HomeScreen extends StatelessWidget {
  final List<Product> products = [
    Product(
      name: "Điện thoại",
      description: "iPhone 15 Pro Max",
      image: "https://via.placeholder.com/150",
    ),
    Product(
      name: "Laptop",
      description: "Macbook M3",
      image: "https://via.placeholder.com/150",
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Danh sách sản phẩm")),
      body: ListView.builder(
        itemCount: products.length,
        itemBuilder: (context, index) {
          final product = products[index];

          return ListTile(
            leading: Image.network(product.image),
            title: Text(product.name),
            subtitle: Text(product.description),

            // 👉 NAVIGATOR (cách 1: MaterialPageRoute)
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => DetailScreen(product: product),
                ),
              );
            },
          );
        },
      ),
    );
  }
}