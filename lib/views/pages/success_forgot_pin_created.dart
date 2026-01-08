import 'package:flutter/material.dart';
import 'package:learner/views/pages/login_page.dart';

class SuccessForgotPinCreatedPage extends StatelessWidget {
  const SuccessForgotPinCreatedPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      // bottomNavigationBar: Padding(
      //   padding: EdgeInsets.symmetric(vertical: 30, horizontal: 20),
      //   child: ElevatedButton(onPressed: () {}, child: Text('Login')),
      // ),
      appBar: AppBar(
        backgroundColor: Colors.white,
        automaticallyImplyLeading: false,
        surfaceTintColor: Colors.transparent,
      ),
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: LayoutBuilder(
                builder: (context, constraints) {
                  return SingleChildScrollView(
                    padding: const EdgeInsets.symmetric(vertical: 0),
                    child: ConstrainedBox(
                      constraints: BoxConstraints(
                        minHeight: constraints.maxHeight,
                      ),
                      child: Center(
                        child: ConstrainedBox(
                          constraints: BoxConstraints(maxWidth: 420),

                          child: Padding(
                            padding: EdgeInsets.symmetric(horizontal: 20),

                            child: Column(
                              children: [
                                Image.asset(
                                  'assets/images/verify.png',
                                  fit: BoxFit.contain,
                                ),
                                //   SizedBox(height: 20),
                                Text(
                                  'Pin Created Successfully!',
                                  style: TextStyle(
                                    fontSize: 20,
                                    fontWeight: FontWeight.w500,
                                    height: 1.40,
                                    letterSpacing: -1.8,
                                    color: Color(0XFF120542),
                                  ),
                                ),
                                // SizedBox(height: 10),
                                Text(
                                  'You have successfully created a new pin. Try Logging in again to use your new pin to access your account.',
                                  style: TextStyle(
                                    fontSize: 15,
                                    fontWeight: FontWeight.w400,
                                    height: 1.45,
                                    letterSpacing: 0,
                                    color: Color(0XFF120542),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
            SizedBox(height: 10),
            ConstrainedBox(
              constraints: BoxConstraints(maxWidth: 420),

              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 20, vertical: 0),
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => LoginPage()),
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
                    'Login',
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
            ),
            SizedBox(height: 30),
          ],
        ),
      ),
    );
  }
}
