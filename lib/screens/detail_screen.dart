import 'package:flutter/material.dart';
import '../models/product.dart';

class DetailScreen extends StatelessWidget {
  final Product product;

  DetailScreen({required this.product});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Chi tiết sản phẩm")),
      body: Column(
        children: [
          Image.network(product.image),
          Text(product.name, style: TextStyle(fontSize: 24)),
          Text(product.description),
        ],
      ),
    );
  }
}