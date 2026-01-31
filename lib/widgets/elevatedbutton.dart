import 'package:flutter/material.dart';

Widget customElevatedButton({required String text, required VoidCallback onPressed }) {
  return SizedBox(
    width: 300,
    height: 50,
    child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.brown,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10), // 👈 same radius
          ),
        ),
        onPressed: onPressed,
        child: Text(
          text,
          style: TextStyle(color: Colors.white, fontSize: 16),
        )),
  );
}
