import 'package:flutter/material.dart';

class ContactModel {
  String userName;
  String userEmail;
  String userPhone;
  String imagePath;

  ContactModel({
    required this.userName,
    required this.userEmail,
    required this.userPhone,
    required this.imagePath,
  });

  Map<String, dynamic> toJson() => {
    'userName': userName,
    'userEmail': userEmail,
    'userPhone': userPhone,
    'imagePath': imagePath,
  };

  factory ContactModel.fromJson(Map<String, dynamic> json) => ContactModel(
    userName: json['userName'] ?? '',
    userEmail: json['userEmail'] ?? '',
    userPhone: json['userPhone'] ?? '',
    imagePath: json['imagePath'] ?? '',
  );

  static ValueNotifier<List<ContactModel>> contactsNotifier = ValueNotifier([]);
}
