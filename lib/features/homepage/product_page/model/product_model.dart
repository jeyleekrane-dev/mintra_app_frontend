// To parse this JSON data, do
//
//     final productDetailModelClass = productDetailModelClassFromJson(jsonString);

import 'package:meta/meta.dart';
import 'dart:convert';

ProductDetailModelClass productDetailModelClassFromJson(String str) => ProductDetailModelClass.fromJson(json.decode(str));

String productDetailModelClassToJson(ProductDetailModelClass data) => json.encode(data.toJson());

class ProductDetailModelClass {
  bool success;
  String message;
  List<ProductDetailItem> data;

  ProductDetailModelClass({
    required this.success,
    required this.message,
    required this.data,
  });

  factory ProductDetailModelClass.fromJson(Map<String, dynamic> json) => ProductDetailModelClass(
    success: json["success"],
    message: json["message"],
    data: List<ProductDetailItem>.from(json["data"].map((x) => ProductDetailItem.fromJson(x))),
  );

  Map<String, dynamic> toJson() => {
    "success": success,
    "message": message,
    "data": List<dynamic>.from(data.map((x) => x.toJson())),
  };
}

class ProductDetailItem {
  int id;
  String name;
  String price;
  String description;
  DateTime createdAt;
  DateTime updatedAt;
  List<dynamic> wishlistedBy;
  String actualPrice;
  String discountedPrice;
  String discount;
  String category;
  String subCategory;
  String type;
  String genre;
  String brand;
  String rating;
  int noOfReviews;
  String picture;

  ProductDetailItem({
    required this.id,
    required this.name,
    required this.price,
    required this.description,
    required this.createdAt,
    required this.updatedAt,
    required this.wishlistedBy,
    required this.actualPrice,
    required this.discountedPrice,
    required this.discount,
    required this.category,
    required this.subCategory,
    required this.type,
    required this.genre,
    required this.brand,
    required this.rating,
    required this.noOfReviews,
    required this.picture,
  });

  factory ProductDetailItem.fromJson(Map<String, dynamic> json) => ProductDetailItem(
    id: json["id"],
    name: json["name"],
    price: json["price"],
    description: json["description"],
    createdAt: DateTime.parse(json["created_at"]),
    updatedAt: DateTime.parse(json["updated_at"]),
    wishlistedBy: List<dynamic>.from(json["wishlisted_by"].map((x) => x)),
    actualPrice: json["actual_price"],
    discountedPrice: json["discounted_price"],
    discount: json["discount"],
    category: json["category"],
    subCategory: json["sub_category"],
    type: json["type"],
    genre: json["genre"],
    brand: json["brand"],
    rating: json["rating"],
    noOfReviews: json["no_of_reviews"],
    picture: json["picture"],
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "name": name,
    "price": price,
    "description": description,
    "created_at": createdAt.toIso8601String(),
    "updated_at": updatedAt.toIso8601String(),
    "wishlisted_by": List<dynamic>.from(wishlistedBy.map((x) => x)),
    "actual_price": actualPrice,
    "discounted_price": discountedPrice,
    "discount": discount,
    "category": category,
    "sub_category": subCategory,
    "type": type,
    "genre": genre,
    "brand": brand,
    "rating": rating,
    "no_of_reviews": noOfReviews,
    "picture": picture,
  };
}
