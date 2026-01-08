import 'package:flutter/material.dart';
import 'package:learner/views/pages/bvn_page.dart';

class SuccessPinPage extends StatelessWidget {
  const SuccessPinPage({super.key});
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
                mainAxisAlignment: MainAxisAlignment.center,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Padding(
                    padding: EdgeInsetsGeometry.only(bottom: 20),
                    child: Image.asset(
                      'assets/images/verify.png',
                      fit: BoxFit.contain,
                    ),
                  ),

                  Text(
                    'PIN Created Successfully!',
                    style: TextStyle(
                      height: 1.40,
                      fontSize: 20,
                      fontWeight: FontWeight.w500,
                      color: Color(0XFF120542),
                    ),
                  ),
                  SizedBox(height: 2),
                  Text(
                    'You have successfully created your security pin.',
                    style: TextStyle(
                      height: 1.45,
                      fontSize: 15,
                      fontWeight: FontWeight.w400,
                      color: Color(0XFF120542),
                    ),
                  ),
                ],
              ),
            ),
          ),

          Container(
            padding: EdgeInsetsGeometry.symmetric(horizontal: 20, vertical: 30),
            width: double.infinity,
            child: FilledButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => BvnPage()),
                );
              },
              style: FilledButton.styleFrom(
                backgroundColor: Color(0XFF000A4A),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
                minimumSize: Size(0, 45),
              ),
              child: Text(
                'Continue',
                style: TextStyle(
                  height: 1.45,
                  fontSize: 15,
                  fontWeight: FontWeight.w400,
                  color: Color(0XFFFFFFFF),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
