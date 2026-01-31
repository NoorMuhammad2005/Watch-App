import 'package:flutter/material.dart';
import 'package:watch_hub/views/login.dart';
import 'package:watch_hub/widgets/elevatedbutton.dart';
import 'package:watch_hub/widgets/text.dart';
import 'package:watch_hub/widgets/textfield.dart';
import 'package:watch_hub/widgets/ui.dart';

class ResetPassword_Screen extends StatelessWidget {
  ResetPassword_Screen({super.key});

  TextEditingController passwordController = TextEditingController();
  TextEditingController newpasswordController = TextEditingController();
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
                    customBoldText(text: 'Reset Password'),
                    SizedBox(
                      height: 5,
                    ),
                    customText(text: 'Enter New passwor!'),
                    SizedBox(
                      height: 40,
                    ),
                    customTextfield(
                        hintText: 'Enter your Password',
                        labelText: 'Password',
                        controller: passwordController),
                    SizedBox(
                      height: 20,
                    ),
                    customTextfield(
                        hintText: 'Enter New Password',
                        labelText: 'New Password',
                        controller: newpasswordController),
                    SizedBox(
                      height: 20,
                    ),
                    customTextfield(
                        hintText: 'Enter Confirm Password',
                        labelText: 'Confirm Password',
                        controller: confirmpasswordController),
                    SizedBox(
                      height: 30,
                    ),
                    customElevatedButton(
                        text: 'Change Password',
                        onPressed: () {
                          Navigator.push(
                              context,
                              MaterialPageRoute(
                                  builder: (_) => Login_Screen()));
                        })
                  ],
                ),
              ))
        ],
      ),
    );
  }
}
