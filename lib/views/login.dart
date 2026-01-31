import 'package:flutter/material.dart';
import 'package:watch_hub/views/forgetpassword.dart';
import 'package:watch_hub/views/home.dart';
import 'package:watch_hub/widgets/elevatedbutton.dart';
import 'package:watch_hub/widgets/text.dart';
import 'package:watch_hub/widgets/textfield.dart';
import 'package:watch_hub/widgets/ui.dart';

class Login_Screen extends StatelessWidget {
  Login_Screen({super.key});

  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        resizeToAvoidBottomInset: false,
        body: Stack(
          children: [
            customUI(),
            Positioned(
                top: 150,
                right: 0,
                bottom: 0,
                left: 0,
                child: Container(
                    decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.only(
                            topLeft: Radius.circular(26),
                            topRight: Radius.circular(26))),
                    child: Column(
                        mainAxisAlignment: MainAxisAlignment.start,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          SizedBox(
                            height: 20,
                          ),
                          customBoldText(text: 'Login'),
                          SizedBox(
                            height: 5,
                          ),
                          customText(text: 'Welcome back to your account!'),
                          SizedBox(
                            height: 40,
                          ),
                          customTextfield(
                              hintText: 'Enter your Email',
                              labelText: 'Email',
                              controller: emailController),
                          SizedBox(
                            height: 20,
                          ),
                          customTextfield(
                              hintText: 'Enter your Password',
                              labelText: 'Password',
                              controller: passwordController),
                          Row(
                            children: [
                              SizedBox(
                                width: 5,
                              ),
                              Text(
                                'Remember me',
                                style: TextStyle(
                                    color: Colors.black,
                                    fontWeight: FontWeight.bold),
                              ),
                              Spacer(),
                              TextButton(
                                onPressed: () {
                                  Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                          builder: (_) => ForgotPassword_Screen()));
                                },
                                child: Text(
                                  'Forgot Password?',
                                  style: TextStyle(
                                      color: Colors.black,
                                      fontWeight: FontWeight.bold),
                                ),
                              )
                            ],
                          ),
                          SizedBox(
                            height: 20,
                          ),
                          customElevatedButton(
                              text: 'Login',
                              onPressed: () {
                                Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                        builder: (_) => Home_Screen()));
                              })
                        ])))
          ],
        ));
  }
}
