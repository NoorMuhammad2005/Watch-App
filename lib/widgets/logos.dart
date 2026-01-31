import 'package:flutter/material.dart';

Widget categoryBox(String logoPath, String name) {
  return Container(
    width: 80,
    margin: EdgeInsets.only(right: 12), // gap between boxes
    decoration: BoxDecoration(
      color: Colors.grey.shade200,
      borderRadius: BorderRadius.circular(12),
    ),
    child: Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Image.asset(
          logoPath,
          width: 100,
          height: 40,
          fit: BoxFit.contain,
        ),
        SizedBox(height: 6),
        Text(
          name,
          style: TextStyle(fontSize: 12, fontWeight: FontWeight.w500),
        ),
      ],
    ),
  );
}
