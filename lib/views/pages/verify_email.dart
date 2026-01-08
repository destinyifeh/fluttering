import 'package:flutter/material.dart';
import 'package:learner/views/pages/success_email.dart';
import 'package:pinput/pinput.dart';

class VerifyEmail extends StatefulWidget {
  const VerifyEmail({super.key});

  @override
  State<VerifyEmail> createState() => _VerifyEmailState();
}

class _VerifyEmailState extends State<VerifyEmail> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        title: Text(
          'Verify your email address',
          style: TextStyle(
            color: Color(0XFF120542),
            fontSize: 20,
            fontWeight: FontWeight.w500,
            height: 1.40,
            letterSpacing: -1.8,
          ),
        ),
      ),

      body: SafeArea(
        child: Column(
          children: [
            SizedBox(height: 30),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 20),
              child: Text(
                'Please input the five (5) digit code that was sent to your email address below',
                style: TextStyle(
                  color: Color(0XFF120542),
                  fontSize: 15,
                  fontWeight: FontWeight.w400,
                  height: 1.45,
                  letterSpacing: 0,
                ),
              ),
            ),
            SizedBox(height: 20),
            Pinput(
              length: 5,
              defaultPinTheme: PinTheme(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(8),
                  color: Color(0XFFF3F4F7),
                ),
                height: 55,
                width: 61,
              ),
            ),
            Container(
              padding: EdgeInsetsGeometry.symmetric(horizontal: 20),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Text(
                    '0.00',
                    style: TextStyle(
                      color: Color(0XFF9F56D4),
                      fontSize: 15,
                      fontWeight: FontWeight.w500,
                      height: 1.50,
                      letterSpacing: 0,
                    ),
                  ),
                  TextButton(
                    onPressed: () {},
                    child: Text(
                      'Resend code',
                      style: TextStyle(
                        color: Color(0XFF9F56D4),
                        fontSize: 15,
                        fontWeight: FontWeight.w500,
                        height: 1.50,
                        letterSpacing: 0,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            Spacer(),
            Container(
              padding: EdgeInsets.symmetric(horizontal: 20, vertical: 30),
              child: FilledButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (contex) => SuccessEmail()),
                  );
                },

                style: FilledButton.styleFrom(
                  elevation: 5,
                  backgroundColor: Color(0XFF000A4A),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                  minimumSize: Size(double.infinity, 45),
                ),
                child: Text('Continue'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
