import 'package:flutter/material.dart';
import 'package:watch_hub/views/login.dart';
import 'package:watch_hub/views/otp.dart';
import 'package:watch_hub/widgets/elevatedbutton.dart';
import 'package:watch_hub/widgets/text.dart';
import 'package:watch_hub/widgets/textfield.dart';
import 'package:watch_hub/widgets/ui.dart';

class SignUp_Screen extends StatelessWidget {
  SignUp_Screen({super.key});

  TextEditingController nameController = TextEditingController();
  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  TextEditingController confirmpasswordController = TextEditingController();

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
                    customBoldText(text: 'Sign Up'),
                    SizedBox(
                      height: 5,
                    ),
                    customText(text: 'Create a account'),
                    SizedBox(
                      height: 40,
                    ),
                    customTextfield(
                        hintText: 'Enter full name',
                        labelText: 'Full name',
                        controller: nameController),
                    SizedBox(
                      height: 20,
                    ),
                    customTextfield(
                        hintText: 'Enter your Email',
                        labelText: 'Email address',
                        controller: emailController),
                    SizedBox(
                      height: 20,
                    ),
                    customTextfield(
                        hintText: 'Enter your Password',
                        labelText: 'Password',
                        controller: passwordController),
                    SizedBox(
                      height: 20,
                    ),
                    customTextfield(
                        hintText: 'Enetr confirm password',
                        labelText: 'Confirm password',
                        controller: confirmpasswordController),
                    SizedBox(
                      height: 40,
                    ),
                    customElevatedButton(
                        text: 'Sign Up',
                        onPressed: () {
                          Navigator.push(
                              context,
                              MaterialPageRoute(
                                  builder: (_) => Otp_Screen()));
                        }),
                    Spacer(),
                    Center(
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text('Already have an account?'),
                          SizedBox(
                            width: 4,
                          ),
                          TextButton(
                              style: TextButton.styleFrom(
                                padding:
                                    EdgeInsets.zero, // 👈 extra padding hatao
                                minimumSize: Size(0, 0),
                                tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                              ),
                              onPressed: () {
                                Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                        builder: (_) => Login_Screen()));
                              },
                              child: Text(
                                'Login',
                                style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                    color: Colors.black),
                              ))
                        ],
                      ),
                    ),
                    SizedBox(
                      height: 20,
                    )
                  ],
                ),
              ))
        ],
      ),
    );
  }
}
