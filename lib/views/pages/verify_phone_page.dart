import 'package:flutter/material.dart';
import 'package:pinput/pinput.dart';

import 'success_verify.dart';

class VerifyPhonePage extends StatefulWidget {
  const VerifyPhonePage({super.key});

  @override
  State<VerifyPhonePage> createState() => _VerifyPhonePageState();
}

class _VerifyPhonePageState extends State<VerifyPhonePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: Text(
          'Verify your phone number',
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.w500,
            height: 1.40,
            letterSpacing: -1.8,
            color: Color(0XFF120542),
          ),
        ),
        backgroundColor: Colors.white,
      ),
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                child: Padding(
                  padding: EdgeInsetsGeometry.symmetric(horizontal: 20),
                  child: Column(
                    children: [
                      Image.asset('assets/images/air.png', fit: BoxFit.contain),
                      SizedBox(height: 20),
                      Text('Check your WhatsApp'),
                      SizedBox(height: 5),
                      SizedBox(
                        width: 378,
                        child: Text(
                          'Please input the five (5) digit code that was sent to your Whatsapp below',
                        ),
                      ),
                      Container(
                        padding: EdgeInsets.only(top: 20),
                        child: Pinput(length: 5),
                      ),

                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Text(
                            '30:00',
                            style: TextStyle(
                              color: Color(0XFF9F56D4),
                              fontSize: 15,
                              fontWeight: FontWeight.w500,
                              height: 1.50,
                            ),
                          ),
                          TextButton(
                            onPressed: () {},
                            style: TextButton.styleFrom(
                              minimumSize: Size(0, 0),
                            ),
                            child: Text(
                              'Resend code',
                              style: TextStyle(
                                color: Color(0XFF9F56D4),
                                fontSize: 15,
                                fontWeight: FontWeight.w500,
                                height: 1.50,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ),
            Align(
              alignment: Alignment.center,
              child: Container(
                padding: EdgeInsets.only(bottom: 30),
                width: MediaQuery.of(context).size.width * 0.9,
                child: FilledButton(
                  onPressed: () {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(
                        builder: (context) => SuccessVerifyPage(),
                      ),
                    );
                  },

                  style: FilledButton.styleFrom(
                    backgroundColor: Color(0XFF000A4A),
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),

                  child: Text(
                    'Verify',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 15,
                      height: 1.45,
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
