import 'package:flutter/material.dart';
import 'package:learner/views/pages/security_pin.dart';

class SuccessVerifyPage extends StatelessWidget {
  const SuccessVerifyPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        automaticallyImplyLeading: false,
        backgroundColor: Colors.white,
      ),

      body: Column(
        children: [
          Expanded(
            child: Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Image.asset('assets/images/verify.png', fit: BoxFit.contain),
                  SizedBox(height: 20),
                  Text(
                    'Verification Successful!',
                    style: TextStyle(
                      fontSize: 20,
                      height: 1.45,
                      fontWeight: FontWeight.w500,
                      color: Color(0XFF120542),
                    ),
                  ),
                  SizedBox(height: 5),
                  Text(
                    'Your phone number has been verified successfully.',

                    style: TextStyle(
                      fontSize: 14,
                      height: 1.45,
                      fontWeight: FontWeight.w400,
                      color: Color(0XFF120542),
                    ),
                  ),
                ],
              ),
            ),
          ),

          Container(
            padding: EdgeInsetsGeometry.only(bottom: 30),
            width: MediaQuery.of(context).size.width * 0.90,
            child: FilledButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => SecurityPin()),
                );
              },
              style: FilledButton.styleFrom(
                minimumSize: const Size(double.infinity, 45),
                backgroundColor: Color(0XFF000A4A),
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
              child: Text(
                'Continue',
                style: TextStyle(
                  fontSize: 15,
                  height: 1.45,
                  fontWeight: FontWeight.w400,
                  color: Colors.white,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
