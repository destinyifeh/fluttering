import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:learner/views/pages/verify_forgot_phone.dart';

class ForgotPassPage extends StatefulWidget {
  const ForgotPassPage({super.key});

  @override
  State<ForgotPassPage> createState() => _ForgotPassPageState();
}

class _ForgotPassPageState extends State<ForgotPassPage> {
  @override
  Widget build(BuildContext context) {
    double screenWidth = MediaQuery.of(context).size.width;
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        systemOverlayStyle: const SystemUiOverlayStyle(
          // Top Bar (Status Bar)
          statusBarColor: Colors.transparent,
          statusBarIconBrightness:
              Brightness.dark, // White icons for dark blue background
          statusBarBrightness: Brightness.dark, // For iOS (White icons)
          // Bottom Bar (Navigation Bar)
          systemNavigationBarColor: Colors.white, // Light grey
          systemNavigationBarIconBrightness:
              Brightness.dark, // Dark icons for light bar
        ),
        automaticallyImplyLeading: false,
        backgroundColor: Colors.white,
        surfaceTintColor: Colors.transparent,
        title: Center(
          child: ConstrainedBox(
            constraints: BoxConstraints(maxWidth: 420),

            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.center,
              spacing: 5,
              children: [
                Row(
                  spacing: 5,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Text(
                      'Square',
                      style: TextStyle(
                        fontSize: 25,
                        fontWeight: FontWeight.w500,
                        height: 1.40,
                        letterSpacing: -1.8,
                        color: Color(0XFF000A4A),
                      ),
                    ),
                    Image.asset(
                      'assets/images/logo_square.png',
                      fit: BoxFit.contain,
                    ),
                  ],
                ),
                InkWell(
                  onTap: () {},
                  borderRadius: BorderRadius.circular(12),
                  child: Icon(Icons.info, color: Color(0XFF120542), size: 20),
                ),
              ],
            ),
          ),
        ),
        // actions: [
        //   Padding(
        //     padding: EdgeInsets.only(right: 10),
        //     child: Icon(Icons.info, color: Color(0XFF120542), size: 20),
        //   ),
        // ],
      ),
      body: LayoutBuilder(
        builder: (context, constraints) {
          return SingleChildScrollView(
            padding: EdgeInsets.symmetric(horizontal: 20),
            child: Center(
              child: ConstrainedBox(
                constraints: BoxConstraints(
                  minHeight: constraints.maxHeight,
                  maxWidth: 420,
                ),
                child: IntrinsicHeight(
                  child: Column(
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          SizedBox(height: 40),
                          Text(
                            'Forgot PIN',
                            style: TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.w500,
                              height: 1.40,
                              letterSpacing: -1.8,
                              color: Color(0XFF120542),
                            ),
                          ),
                          SizedBox(height: 5),
                          Text(
                            'Enter your phone number and we’ll send an SMS with a code to verify your phone number.',
                            style: TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.w400,
                              height: 1.45,
                              letterSpacing: 0,
                              color: Color(0XFF120542),
                            ),
                          ),
                          SizedBox(height: 20),
                          Text(
                            'Phone Number',
                            style: TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.w400,
                              height: 1.45,
                              letterSpacing: 0,
                              color: Color(0XFF000000),
                            ),
                          ),
                          Container(
                            padding: EdgeInsets.only(top: 0),
                            color: Color(0XFFF3F4F7),
                            child: TextFormField(
                              keyboardType: TextInputType.phone,
                              decoration: InputDecoration(
                                hintText: '08033662732',
                                hintStyle: TextStyle(color: Colors.black),
                                enabledBorder: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(8),
                                  borderSide: BorderSide(
                                    width: 1,
                                    color: Color(0XFFF3F4F7),
                                  ),
                                ),
                                focusedBorder: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(9),
                                  borderSide: BorderSide(
                                    width: 1,
                                    color: Color(0XFFF3F4F7),
                                  ),
                                ),

                                prefixIcon: Image.asset(
                                  'assets/images/flag.png',
                                  height: 10,
                                  width: 10,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),

                      const Spacer(),
                      Padding(
                        padding: EdgeInsets.only(
                          bottom: MediaQuery.of(context).padding.bottom + 30,
                        ),
                        child: Column(
                          children: [
                            SizedBox(height: 30),
                            Container(
                              padding: EdgeInsets.only(bottom: 10),
                              child: ElevatedButton(
                                onPressed: () {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) => VerifyForgotPhone(),
                                    ),
                                  );
                                },
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: Color(0XFF000A4A),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(8),
                                  ),
                                  minimumSize: Size(double.infinity, 45),
                                ),

                                child: Text(
                                  'Next',
                                  style: TextStyle(
                                    fontSize: 15,
                                    fontWeight: FontWeight.w400,
                                    height: 1.45,
                                    letterSpacing: 0,
                                    color: Color(0XFFFFFFFF),
                                  ),
                                ),
                              ),
                            ),
                            Row(
                              spacing: 5,
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Text(
                                  'Already have an account?',
                                  style: TextStyle(
                                    fontSize: 15,
                                    fontWeight: FontWeight.w400,
                                    height: 1.45,
                                    letterSpacing: 0,
                                    color: Color(0XFF4F4F4F),
                                  ),
                                ),
                                TextButton(
                                  onPressed: () {
                                    Navigator.pop(context);
                                  },
                                  style: TextButton.styleFrom(
                                    padding: EdgeInsets.zero,
                                    minimumSize: Size.zero,
                                    tapTargetSize:
                                        MaterialTapTargetSize.shrinkWrap,
                                  ),
                                  child: Text(
                                    'Login here',
                                    style: TextStyle(
                                      fontSize: 15,
                                      fontWeight: FontWeight.w400,
                                      height: 1.45,
                                      letterSpacing: 0,
                                      color: Color(0XFF9F56D4),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
