import 'package:flutter/material.dart';

Widget customUI() {
  return Positioned(
      top: 0,
      right: 0,
      left: 0,
      child: Container(
        child: Center(child: Image.asset('assets/images/logo.png')),
        height: 180,
        color: Colors.brown,
      ));
}
