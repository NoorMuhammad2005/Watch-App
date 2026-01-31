import 'package:flutter/material.dart';
import 'package:watch_hub/views/resetpassword.dart';
import 'package:watch_hub/widgets/elevatedbutton.dart';
import 'package:watch_hub/widgets/text.dart';
import 'package:watch_hub/widgets/textfield.dart';
import 'package:watch_hub/widgets/ui.dart';

class ForgotPassword_Screen extends StatelessWidget {
  ForgotPassword_Screen({super.key});

  TextEditingController emailController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          customUI(),
          Positioned(
              top: 150,
              right: 0,
              left: 0,
              bottom: 0,
              child: Container(
                decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.only(
                      topRight: Radius.circular(26),
                      topLeft: Radius.circular(26),
                    )),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    SizedBox(
                      height: 20,
                    ),
                    customBoldText(text: 'Forgot Password'),
                    SizedBox(
                      height: 5,
                    ),
                    customText(text: 'we need your registration email for'),
                    customText(text: 'reset password!'),
                    SizedBox(
                      height: 40,
                    ),
                    customTextfield(
                        hintText: 'Enter your Email',
                        labelText: 'Email',
                        controller: emailController),
                    SizedBox(
                      height: 30,
                    ),
                    customElevatedButton(
                        text: 'Submit',
                        onPressed: () {
                          Navigator.push(
                              context,
                              MaterialPageRoute(
                                  builder: (_) => ResetPassword_Screen()));
                        })
                  ],
                ),
              ))
        ],
      ),
    );
  }
}
