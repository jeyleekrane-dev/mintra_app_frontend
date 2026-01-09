import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:wiseme/features/homepage/product_page/product.dart';
import '../controller/product_details-controller.dart';
class ProductFile extends StatelessWidget {
  const ProductFile({super.key});

  @override
  Widget build(BuildContext context) {
    ProductController productController = Get.put(ProductController());
    // ProductDetailControllers productDetailControllers = Get.put(ProductDetailControllers());
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Own a Bike",
              style: TextStyle(fontSize: 12.0, fontWeight: FontWeight.bold),
            ),
            Text("1x334 items", style: TextStyle(fontSize: 10.0)),
          ],
        ),
        centerTitle: false,
        leading: IconButton(
          onPressed: () {},
          icon: Icon(Icons.arrow_back),
          color: Colors.black,
        ),
        actions: [
          IconButton(onPressed: (){}, icon: Icon(Icons.search, color: Colors.black,),),
          IconButton(onPressed: (){}, icon: Icon(Icons.favorite, color: Colors.black),),
          IconButton(onPressed: (){}, icon: Icon(Icons.shopping_cart, color: Colors.black, ),)
        ],
      ),
      body:Obx(() => productController.isLoading.value
          ? const Center(child: CircularProgressIndicator())
          : GridView.builder(
        padding: const EdgeInsets.all(12),
        itemCount: productController.productList.length,
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2, // 👈 two items per row
          mainAxisSpacing: 10,
          crossAxisSpacing: 10,
          childAspectRatio: 0.62, // adjust for card height
        ),
        itemBuilder: (context, index) {
          return Product(
            item: productController.productList[index],
          );
        },
      ),
      )

    );
  }
}
