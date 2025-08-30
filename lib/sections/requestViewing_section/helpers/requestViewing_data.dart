import 'package:flutter/material.dart';

class ContactFormData {
  final formKey = GlobalKey<FormState>();
  final nameController = TextEditingController();
  final emailController = TextEditingController();
  final mobileController = TextEditingController();
  bool agreed = false;

  void dispose() {
    nameController.dispose();
    emailController.dispose();
    mobileController.dispose();
  }

  // Validators
  String? validateName(String? value) {
    if (value == null || value.isEmpty) return "Enter your name";
    return null;
  }

  String? validateEmail(String? value) {
    if (value == null || value.isEmpty) return "Enter your email";
    final regex = RegExp(r'^[^@]+@[^@]+\.[^@]+');
    if (!regex.hasMatch(value)) return "Enter a valid email";
    return null;
  }

  String? validateMobile(String? value) {
    if (value == null || value.isEmpty) return "Enter your mobile number";
    if (value.length != 10) return "Enter a valid mobile number";
    return null;
  }
}
