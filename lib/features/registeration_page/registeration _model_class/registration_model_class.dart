import 'dart:convert';

UserRegistration userRegistrationFromJson(String str) => UserRegistration.fromJson(json.decode(str));

String userRegistrationToJson(UserRegistration data) => json.encode(data.toJson());

class UserRegistration {
  String username;
  String firstName;
  String lastName;
  String email;
  String password;
  String rePassword;

  UserRegistration({
    required this.username,
    required  this.firstName,
    required this.lastName,
    required  this.email,
    required this.password,
    required this.rePassword,
  });

  factory UserRegistration.fromJson(Map<String, dynamic> json) => UserRegistration(
    username: json["username"],
    firstName: json["first_name"],
    lastName: json["last_name"],
    email: json["email"],
    password: json["password"],
    rePassword: json["re_password"],
  );

  Map<String, dynamic> toJson() => {
    "username": username,
    "first_name": firstName,
    "last_name": lastName,
    "email": email,
    "password": password,
    "re_password": rePassword,
  };
}
