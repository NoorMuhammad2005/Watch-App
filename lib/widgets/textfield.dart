import 'package:flutter/material.dart';

Widget customTextfield(
    {required String hintText,
    required String labelText,
    required TextEditingController controller}) {
  return Padding(
    padding: const EdgeInsets.symmetric(horizontal: 24),
    child: TextField(
      controller: controller,
      decoration: InputDecoration(
          hintText: hintText,
          hintStyle: TextStyle(color: Colors.grey),
          labelText: labelText,
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(12))),
    ),
  );
}
