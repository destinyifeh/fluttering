import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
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
  Future<void> onAuthenticateWithBiometric(context) async {
    final LocalAuthentication auth = LocalAuthentication();
    try {
      final bool canAuthenticateWithBiometrics = await auth.canCheckBiometrics;
      final bool canAuthenticate =
          canAuthenticateWithBiometrics || await auth.isDeviceSupported();
      print('Authenticator: $canAuthenticate');
      if (canAuthenticate) {}
      final bool didAuthenticate = await auth.authenticate(
        localizedReason: 'Confirm your identity to continue',
      );
      if (didAuthenticate) {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => DashboardPage()),
        );
        return;
      }
      print('Authenticator22: $didAuthenticate');
    } catch (err) {
      print('Biometric err $err');
    }
  }

  @override
  Widget build(BuildContext context) {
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
        backgroundColor: Colors.white,
        surfaceTintColor: Colors.transparent,
        automaticallyImplyLeading: false,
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
      ),

      body: LayoutBuilder(
        builder: (context, constraints) {
          return SingleChildScrollView(
            padding: EdgeInsets.symmetric(horizontal: 20, vertical: 0),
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
                          SizedBox(height: 20),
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

                      const Spacer(),

                      Column(
                        children: [
                          IconButton(
                            onPressed: () {
                              onAuthenticateWithBiometric(context);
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
                          Padding(
                            padding: EdgeInsets.only(
                              bottom:
                                  MediaQuery.of(context).padding.bottom + 30,
                            ),
                            child: SizedBox(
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
                          ),
                        ],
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
