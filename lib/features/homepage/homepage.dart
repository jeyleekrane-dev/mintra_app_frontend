import 'package:flutter/material.dart';
// import 'package:wiseme/features/homepage/product_page/product.dart';
import 'package:wiseme/features/homepage/product_page/product/product_file.dart';
class Homepage extends StatelessWidget {
  const Homepage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body:
     ProductFile(),
    );
  }
}
