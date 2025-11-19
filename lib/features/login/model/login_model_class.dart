// To parse this JSON data, do
//
//     final registerModel = registerModelFromJson(jsonString);

import 'dart:convert';

RegisterModel registerModelFromJson(String str) => RegisterModel.fromJson(json.decode(str));

String registerModelToJson(RegisterModel data) => json.encode(data.toJson());

class RegisterModel {

  String email;
  String password;

  RegisterModel({
    required this.password,
    required this.email,

  });

  factory RegisterModel.fromJson(Map<String, dynamic> json) => RegisterModel(
      password: json["password"],
      email: json["email"],

  );

  Map<String, dynamic> toJson() => {

    "email": email,
    "password": password,

  };
}
