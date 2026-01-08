import 'package:flutter/material.dart';
import 'package:learner/views/pages/success_pin.dart';
import 'package:pinput/pinput.dart';

class SecurityPin extends StatefulWidget {
  const SecurityPin({super.key});

  @override
  State<SecurityPin> createState() => _SecurityPinState();
}

class _SecurityPinState extends State<SecurityPin> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        title: Text(
          'Set your Security PIN',
          style: TextStyle(
            color: Color(0XFF120542),
            fontSize: 20,
            height: 1.40,
            fontWeight: FontWeight.w500,
          ),
        ),
      ),
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                child: Column(
                  children: [
                    Padding(
                      padding: EdgeInsetsGeometry.symmetric(horizontal: 20),
                      child: Column(
                        children: [
                          SizedBox(height: 30),
                          Text(
                            'Set a six (6) digit pin that you would use for all transactions',
                            style: TextStyle(
                              color: Color(0XFF120542),
                              fontSize: 15,
                              height: 1.45,
                              fontWeight: FontWeight.w400,
                            ),
                          ),
                          SizedBox(height: 30),
                          Container(
                            padding: EdgeInsets.all(0),
                            color: Color(0XFFF3F4F7),
                            child: Pinput(length: 6),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
            Padding(
              padding: EdgeInsetsGeometry.symmetric(
                horizontal: 20,
                vertical: 30,
              ),
              child: FilledButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => SuccessPinPage()),
                  );
                },
                style: FilledButton.styleFrom(
                  backgroundColor: Color(0XFF000A4A),

                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                  minimumSize: Size(double.infinity, 45),
                ),
                child: Text(
                  'Contiue',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 15,
                    height: 1.45,
                    fontWeight: FontWeight.w400,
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
