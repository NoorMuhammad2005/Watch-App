import 'package:flutter/material.dart';

Widget customBoldText({required String text}) {
  return Text(
    text,
    style: TextStyle(
        fontWeight: FontWeight.bold, color: Colors.black, fontSize: 26),
  );
}

Widget customText({required String text}) {
  return Text(
    text,
    style: TextStyle(color: Colors.grey),
  );
}
