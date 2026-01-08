import 'package:flutter/material.dart';
import 'package:learner/views/pages/success_forgot_pin_created.dart';
import 'package:pinput/pinput.dart';

class ConfirmSecurityPinPage extends StatefulWidget {
  const ConfirmSecurityPinPage({super.key});

  @override
  State<ConfirmSecurityPinPage> createState() => _ConfirmSecurityPinPageState();
}

class _ConfirmSecurityPinPageState extends State<ConfirmSecurityPinPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        title: Text(
          'Confirm  your Security PIN',
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.w500,
            height: 1.40,
            letterSpacing: -1.8,
            color: Color(0XFF120542),
          ),
        ),

        surfaceTintColor: Colors.transparent,
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.symmetric(vertical: 35),
        child: Center(
          child: ConstrainedBox(
            constraints: BoxConstraints(maxWidth: 420),

            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 20),

              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Input your six (6) digit PIN again',
                    style: TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w400,
                      height: 1.45,
                      letterSpacing: 0,
                      color: Color(0XFF120542),
                    ),
                  ),
                  SizedBox(height: 30),
                  Pinput(
                    onCompleted: (value) {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => SuccessForgotPinCreatedPage(),
                        ),
                      );
                    },
                    length: 6,
                    defaultPinTheme: PinTheme(
                      height: 56,
                      width: 50,
                      textStyle: TextStyle(color: Colors.black),
                      decoration: BoxDecoration(
                        color: Color(0XFFF3F4F7),
                        borderRadius: BorderRadius.circular(8),
                        border: Border.all(color: Color(0XFFF3F4F7)),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
