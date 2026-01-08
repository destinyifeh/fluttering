import 'package:flutter/material.dart';
import 'package:learner/views/pages/dashboard_page.dart';
import 'package:learner/views/pages/forgot_pass_page.dart';
import 'package:local_auth/local_auth.dart';
import 'package:pinput/pinput.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  Future<void> onAuthenticateWithBiometric() async {
    final LocalAuthentication auth = LocalAuthentication();
    try {
      final bool canAuthenticateWithBiometrics = await auth.canCheckBiometrics;
      final bool canAuthenticate =
          canAuthenticateWithBiometrics || await auth.isDeviceSupported();
      print('Authenticator: $canAuthenticate');
      if (canAuthenticate) {}
      final bool didAuthenticate = await auth.authenticate(
        localizedReason: 'Please authenticate to show account balance',
      );
    } catch (err) {
      print('Biometric err $err');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        automaticallyImplyLeading: false,
        title: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Text(
              'Square',
              style: TextStyle(color: Color(0XFF000A4A), fontSize: 20),
            ),
            SizedBox(width: 10),
            Image.asset('assets/images/logo_square.png', fit: BoxFit.contain),
          ],
        ),
        actions: [
          IconButton(
            onPressed: () {},
            icon: Icon(Icons.info_outline, color: Color(0XFF120542), size: 20),
          ),
        ],
      ),
      body: Center(
        child: Container(
          color: Colors.white,
          width: double.infinity,
          height: double.infinity,
          child: Column(
            children: [
              Container(
                padding: EdgeInsets.only(top: 30, left: 15),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,

                  children: [
                    Text(
                      'Welcome back John',
                      style: TextStyle(
                        color: Color(0XFF120542),
                        fontSize: 20,
                        fontWeight: FontWeight.w500,
                        height: 1.40,
                        letterSpacing: -1.8,
                      ),
                    ),
                    Text(
                      'Enter your PIN to access your Squareme account',
                      style: TextStyle(
                        color: Color(0XFF120542),
                        fontSize: 15,
                        fontWeight: FontWeight.w400,
                        height: 1.45,
                        letterSpacing: 0,
                      ),
                    ),
                    Container(
                      padding: EdgeInsets.only(top: 20),
                      child: Pinput(
                        onCompleted: (pin) => print('myPin $pin'),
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
                    ),
                    Center(
                      child: TextButton(
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => ForgotPassPage(),
                            ),
                          );
                        },
                        child: Text(
                          'Forgot Pin?',
                          style: TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.w400,
                            height: 1.45,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              Spacer(),
              Padding(
                padding: EdgeInsetsGeometry.only(bottom: 30),
                child: Column(
                  children: [
                    IconButton(
                      onPressed: () {
                        onAuthenticateWithBiometric();
                      },
                      icon: Icon(Icons.fingerprint_sharp),
                      iconSize: 36,
                    ),
                    Text(
                      'Use Biometrics',
                      style: TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w400,
                        height: 1.45,
                        color: Color(0XFF222222),
                      ),
                    ),
                    SizedBox(height: 20),
                    SizedBox(
                      width: MediaQuery.of(context).size.width * 0.9,
                      child: FilledButton(
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => DashboardPage(),
                            ),
                          );
                        },
                        style: FilledButton.styleFrom(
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
                            color: Color(0XFFFFFFFF),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
