import 'package:flutter/material.dart';
import 'package:learner/views/pages/confirm_security_pin.dart';
import 'package:pinput/pinput.dart';

class CreateNewPinPage extends StatefulWidget {
  const CreateNewPinPage({super.key});

  @override
  State<CreateNewPinPage> createState() => _CreateNewPinPageState();
}

class _CreateNewPinPageState extends State<CreateNewPinPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        surfaceTintColor: Colors.transparent,
        title: Text(
          'Create new PIN',
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.w500,
            color: Color(0XFF120542),
            height: 1.40,
            letterSpacing: -1.8,
          ),
        ),
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.symmetric(vertical: 35),
        child: Center(
          child: ConstrainedBox(
            constraints: BoxConstraints(maxWidth: 420),

            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                children: [
                  Text(
                    'Enter a new a six (6) digit pin that you would use for all transactions',
                    style: TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w400,
                      color: Color(0XFF120542),
                      height: 1.45,
                    ),
                  ),
                  SizedBox(height: 30),
                  Pinput(
                    onCompleted: (value) {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => ConfirmSecurityPinPage(),
                        ),
                      );
                    },
                    length: 6,
                    defaultPinTheme: PinTheme(
                      height: 53,
                      width: 53,
                      textStyle: TextStyle(
                        color: Color(0XFF120542),
                        fontSize: 17,
                        height: 1.50,
                        fontWeight: FontWeight.w500,
                      ),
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
