import 'package:flutter/material.dart';
import 'package:watch_hub/views/forgetpassword.dart';
import 'package:watch_hub/views/home.dart';
import 'package:watch_hub/views/login.dart';
import 'package:watch_hub/views/otp.dart';
import 'package:watch_hub/views/resetpassword.dart';
import 'package:watch_hub/views/signup.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: SignUp_Screen(),
    );
  }
}
