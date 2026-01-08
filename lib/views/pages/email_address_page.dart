import 'package:flutter/material.dart';
import 'package:learner/views/pages/verify_email.dart';

class EmailAddressPage extends StatefulWidget {
  const EmailAddressPage({super.key});

  @override
  State<EmailAddressPage> createState() => _EmailAddressPageState();
}

class _EmailAddressPageState extends State<EmailAddressPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        title: Text(
          'Enter your email address',
          style: TextStyle(
            fontSize: 20,
            height: 1.40,
            fontWeight: FontWeight.w500,
            color: Color(0XFF120542),
          ),
        ),
      ),
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: Container(
                padding: EdgeInsets.symmetric(horizontal: 20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(height: 10),
                    Text(
                      'Please enter your email address',
                      style: TextStyle(
                        fontSize: 15,
                        height: 1.45,
                        fontWeight: FontWeight.w400,
                        color: Color(0XFF120542),
                        letterSpacing: 0,
                      ),
                    ),
                    SizedBox(height: 20),

                    Text(
                      'Email address',
                      style: TextStyle(
                        fontSize: 15,
                        height: 1.45,
                        fontWeight: FontWeight.w400,
                        color: Color(0XFF000000),
                        letterSpacing: 0,
                      ),
                    ),
                    SizedBox(height: 5),
                    Container(
                      color: Color(0XFFF3F4F7),
                      padding: EdgeInsets.all(0),
                      child: TextFormField(
                        keyboardType: TextInputType.emailAddress,
                        style: TextStyle(color: Colors.black),

                        decoration: InputDecoration(
                          focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(8),
                            borderSide: BorderSide(
                              width: 1,
                              color: Color(0XFFF3F4F7),
                            ),
                          ),

                          enabledBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(8),

                            borderSide: BorderSide(
                              width: 1,
                              color: Color(0XFFF3F4F7),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            Container(
              padding: EdgeInsets.symmetric(horizontal: 20, vertical: 30),
              child: FilledButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => VerifyEmail()),
                  );
                },

                style: FilledButton.styleFrom(
                  backgroundColor: Color(0XFF000A4A),
                  minimumSize: Size(double.infinity, 45),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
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
