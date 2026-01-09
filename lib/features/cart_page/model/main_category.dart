// To parse this JSON data, do
//
//     final categoryModel = categoryModelFromJson(jsonString);

import 'dart:convert';

CategoryModel categoryModelFromJson(String str) => CategoryModel.fromJson(json.decode(str));

String categoryModelToJson(CategoryModel data) => json.encode(data.toJson());

class CategoryModel {
  bool success;
  String message;
  List<CategoryDetailItem> data;

  CategoryModel({
    required this.success,
    required this.message,
    required this.data,
  });

  factory CategoryModel.fromJson(Map<String, dynamic> json) => CategoryModel(
    success: json["success"],
    message: json["message"],
    data: List<CategoryDetailItem>.from(json["data"].map((x) => CategoryDetailItem.fromJson(x))),
  );

  Map<String, dynamic> toJson() => {
    "success": success,
    "message": message,
    "data": List<dynamic>.from(data.map((x) => x.toJson())),
  };
}

class CategoryDetailItem {
  int id;
  String name;
  String description;
  String image;
  String backgroundColor;
  bool isExpandable;
  List<CategoryDetailItem> children;

  CategoryDetailItem({
    required this.id,
    required this.name,
    required this.description,
    required this.image,
    required this.backgroundColor,
    required this.isExpandable,
    required this.children,
  });

  factory CategoryDetailItem.fromJson(Map<String, dynamic> json) => CategoryDetailItem(
    id: json["id"],
    name: json["name"],
    description: json["description"],
    image: json["image"],
    backgroundColor: json["background_color"],
    isExpandable: json["is_expandable"],
    children: List<CategoryDetailItem>.from(json["children"].map((x) => CategoryDetailItem.fromJson(x))),
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "name": name,
    "description": description,
    "image": image,
    "background_color": backgroundColor,
    "is_expandable": isExpandable,
    "children": List<dynamic>.from(children.map((x) => x.toJson())),
  };
}
