import 'package:flutter/material.dart';
import 'package:watch_hub/views/home.dart';
import 'package:watch_hub/widgets/elevatedbutton.dart';
import 'package:watch_hub/widgets/text.dart';
import 'package:watch_hub/widgets/ui.dart';

class Otp_Screen extends StatelessWidget {
  const Otp_Screen({super.key});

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
                        topLeft: Radius.circular(26),
                        topRight: Radius.circular(26))),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    SizedBox(
                      height: 20,
                    ),
                    customBoldText(text: 'Verify'),
                    SizedBox(
                      height: 5,
                    ),
                    customText(text: 'Enter code sent to your mobile number'),
                    SizedBox(
                      height: 30,
                    ),
                    Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: List.generate(5, (index) {
                          return Padding(
                            padding: EdgeInsets.symmetric(horizontal: 6),
                            child: SizedBox(
                              width: 45,
                              height: 50,
                              child: TextField(
                                textAlign: TextAlign.center,
                                keyboardType: TextInputType.number,
                                maxLength: 1,
                                decoration: InputDecoration(
                                    counterText: '',
                                    border: OutlineInputBorder(
                                        borderRadius:
                                            BorderRadius.circular(8))),
                              ),
                            ),
                          );
                        })),
                    SizedBox(
                      height: 20,
                    ),
                    Center(
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text("Don't receive code?"),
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
                              onPressed: () {},
                              child: Text(
                                'Resend',
                                style: TextStyle(
                                    color: Colors.black,
                                    fontWeight: FontWeight.bold),
                              ))
                        ],
                      ),
                    ),
                    SizedBox(
                      height: 40,
                    ),
                    customElevatedButton(
                        text: 'Verify & Proceed',
                        onPressed: () {
                          Navigator.push(context,
                              MaterialPageRoute(builder: (_) => Home_Screen()));
                        })
                  ],
                ),
              ))
        ],
      ),
    );
  }
}
