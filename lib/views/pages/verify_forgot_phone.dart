import 'package:flutter/material.dart';
import 'package:learner/views/pages/create_new_pin.dart';
import 'package:pinput/pinput.dart';

class VerifyForgotPhone extends StatefulWidget {
  const VerifyForgotPhone({super.key});

  @override
  State<VerifyForgotPhone> createState() => _VerifyForgotPhone();
}

class _VerifyForgotPhone extends State<VerifyForgotPhone> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        // scrolledUnderElevation: 0,
        title: Text(
          'Verify your phone number',
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.w500,
            height: 1.40,
            color: Color(0XFF120542),
            letterSpacing: -1.8,
          ),
        ),
      ),

      body: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              padding: EdgeInsets.symmetric(vertical: 30),
              child: Center(
                child: ConstrainedBox(
                  constraints: BoxConstraints(maxWidth: 420),
                  child: Padding(
                    padding: EdgeInsets.symmetric(horizontal: 20),

                    child: Column(
                      children: [
                        Text(
                          'Please input the five (5) digit code that was sent to your phone number below',
                          style: TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.w400,
                            height: 1.45,
                            color: Color(0XFF120542),
                            letterSpacing: 0,
                          ),
                        ),

                        SizedBox(height: 15),
                        Pinput(length: 5),
                        SizedBox(height: 15),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            Text(
                              '0.00',
                              style: TextStyle(
                                fontSize: 15,
                                fontWeight: FontWeight.w500,
                                height: 1.50,
                                color: Color(0XFF9F56D4),
                                letterSpacing: 0,
                              ),
                            ),
                            TextButton(
                              onPressed: () {},
                              style: TextButton.styleFrom(
                                padding: EdgeInsets.zero,
                                minimumSize: Size(0, 0),
                                tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                              ),
                              child: Text(
                                'Resend code',
                                style: TextStyle(
                                  fontSize: 15,
                                  fontWeight: FontWeight.w500,
                                  height: 1.50,
                                  color: Color(0XFF9F56D4),
                                  letterSpacing: 0,
                                ),
                              ),
                            ),
                          ],
                        ),
                        SizedBox(height: 100),

                        Text(
                          'Having trouble receiving a code, kindly try other methods below',
                          style: TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.w400,
                            height: 1.45,
                            color: Color(0XFF414141),
                            letterSpacing: 0,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
          ConstrainedBox(
            constraints: BoxConstraints(maxWidth: 420),
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 20, vertical: 30),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  ElevatedButton(
                    onPressed: () {},
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                      side: BorderSide(width: 1, color: Color(0XFF120542)),
                      minimumSize: Size(180, 45),
                    ),

                    child: Text(
                      'Phone Call',
                      style: TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w400,
                        height: 1.45,
                        color: Color(0XFF120542),
                        letterSpacing: 0,
                      ),
                    ),
                  ),

                  FilledButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => CreateNewPinPage(),
                        ),
                      );
                    },
                    style: FilledButton.styleFrom(
                      backgroundColor: Color(0XFF000A4A),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                      minimumSize: Size(180, 45),
                    ),
                    child: Text(
                      'Whatsapp',
                      style: TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w400,
                        height: 1.45,
                        color: Color(0XFFFFFFFF),
                        letterSpacing: 0,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
