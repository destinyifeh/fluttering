import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:learner/views/pages/login_page.dart';
import 'package:learner/views/pages/verify_phone_page.dart';

class SignupPage extends StatefulWidget {
  const SignupPage({super.key});

  @override
  State<SignupPage> createState() => _SignupPageState();
}

class _SignupPageState extends State<SignupPage> {
  final phone = TextEditingController();
  final code = TextEditingController();
  String phoneErr = '';
  @override
  void initState() {
    super.initState();
    debugPrint('dezzz');
  }

  @override
  void dispose() {
    phone.dispose();
    code.dispose();
    super.dispose();
  }

  void onSubmit() {
    final payload = {
      'phoneNumber': phone.text.trim(),
      'promoCode': code.text.trim(),
    };

    if (payload['phoneNumber']?.length != 11) {
      setState(() {
        phoneErr = 'Phone number must 11 digits';
      });
      return;
    }

    Future.delayed(Duration(seconds: 2), () {
      phone.clear();
      code.clear();
    });

    debugPrint('mypaloaddd $payload');

    Navigator.push(
      context,
      MaterialPageRoute(builder: (conntext) => VerifyPhonePage()),
    );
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
        automaticallyImplyLeading: false,
        backgroundColor: Colors.white,
        surfaceTintColor: Colors.transparent,
        title: Center(
          child: ConstrainedBox(
            constraints: BoxConstraints(maxWidth: 420),

            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.center,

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
        //     padding: EdgeInsetsGeometry.only(right: 5),
        //     child: Icon(Icons.info_sharp, size: 20),
        //   ),
        // ],
      ),
      body: LayoutBuilder(
        builder: (context, constraints) {
          return SingleChildScrollView(
            padding: EdgeInsets.symmetric(horizontal: 20.0),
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
                        children: [
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              SizedBox(height: 30),
                              Text(
                                'Create an account',
                                style: TextStyle(
                                  color: Color(0XFF120542),
                                  fontSize: 20,
                                  fontWeight: FontWeight.w500,
                                  height: 1.45,
                                  letterSpacing: -1.8,
                                ),
                              ),
                              SizedBox(
                                width: MediaQuery.of(context).size.width * 0.9,
                                child: Text(
                                  'Enter your phone number and we’ll send an SMS with a code to verify your phone number.',
                                  style: TextStyle(
                                    fontSize: 15,
                                    fontWeight: FontWeight.w400,
                                    height: 1.45,
                                    letterSpacing: 0,
                                    color: Color(0XFF120542),
                                  ),
                                ),
                              ),
                              SizedBox(height: 30),
                              Container(
                                padding: EdgeInsets.only(bottom: 0),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      'Phone Number',
                                      style: TextStyle(
                                        color: Color(0XFF000000),
                                        fontSize: 15,
                                        fontWeight: FontWeight.w400,
                                        height: 1.45,
                                      ),
                                    ),
                                    SizedBox(height: 5),
                                    Container(
                                      color: Color(0XFFF3F4F7),
                                      child: SizedBox(
                                        child: TextFormField(
                                          validator: (value) {
                                            if (value!.length < 4) {
                                              setState(() {
                                                phoneErr = 'noooo';
                                              });
                                              debugPrint('valueee $value');
                                            }
                                          },
                                          onEditingComplete: () {},
                                          onFieldSubmitted: (value) {},
                                          keyboardType: TextInputType.phone,
                                          controller: phone,
                                          onChanged: (_) {
                                            setState(() {
                                              phoneErr = '';
                                            });
                                          },
                                          decoration: InputDecoration(
                                            prefixIcon: Image.asset(
                                              'assets/images/flag.png',
                                              width: 10,
                                              height: 10,
                                            ),
                                            isDense: true,
                                            hintText: '09033662731',
                                            hintStyle: TextStyle(
                                              fontSize: 17,
                                              color: Color(0XFF000000),
                                              fontWeight: FontWeight.w400,
                                              height: 1.60,
                                            ),
                                            // label: Padding(
                                            //   padding: EdgeInsets.only(bottom: 30),
                                            //   child: Text(
                                            //     'Phone Number',
                                            //     style: TextStyle(
                                            //       color: Color(0XFF000000),
                                            //       fontSize: 15,
                                            //       fontWeight: FontWeight.w400,
                                            //       height: 1.45,
                                            //     ),
                                            //   ),
                                            // ),
                                            floatingLabelBehavior:
                                                FloatingLabelBehavior.always,
                                            enabledBorder: OutlineInputBorder(
                                              borderRadius:
                                                  BorderRadius.circular(8),
                                              borderSide: BorderSide(
                                                width: 1,
                                                color: Color(0XFFF3F4F7),
                                              ),
                                            ),
                                            focusedBorder: OutlineInputBorder(
                                              borderRadius:
                                                  BorderRadius.circular(8),
                                              borderSide: BorderSide(
                                                width: 1,
                                                color: Color(0XFFF3F4F7),
                                              ),
                                            ),
                                          ),
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              Text(
                                phoneErr,
                                style: TextStyle(color: Colors.red),
                              ),
                              SizedBox(height: 20),
                              Container(
                                padding: EdgeInsets.only(bottom: 10),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      'Refferal Code (Optional)',
                                      style: TextStyle(
                                        color: Color(0XFF000000),
                                        fontSize: 15,
                                        fontWeight: FontWeight.w400,
                                        height: 1.45,
                                      ),
                                    ),
                                    SizedBox(height: 5),
                                    Container(
                                      color: Color(0XFFF3F4F7),
                                      child: SizedBox(
                                        child: TextFormField(
                                          keyboardType: TextInputType.text,
                                          maxLength: 6,

                                          controller: code,
                                          decoration: InputDecoration(
                                            isDense: true,
                                            counterText: '',
                                            hintStyle: TextStyle(
                                              fontSize: 17,
                                              color: Color(0XFF000000),
                                              fontWeight: FontWeight.w400,
                                              height: 1.60,
                                            ),

                                            //floatingLabelBehavior:
                                            //  FloatingLabelBehavior.always,
                                            enabledBorder: OutlineInputBorder(
                                              borderRadius:
                                                  BorderRadius.circular(8),
                                              borderSide: BorderSide(
                                                width: 1,
                                                color: Color(0XFFF3F4F7),
                                              ),
                                            ),
                                            focusedBorder: OutlineInputBorder(
                                              borderRadius:
                                                  BorderRadius.circular(8),
                                              borderSide: BorderSide(
                                                width: 1,
                                                color: Color(0XFFF3F4F7),
                                              ),
                                            ),
                                          ),
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),

                              Wrap(
                                crossAxisAlignment: WrapCrossAlignment.center,
                                spacing: 0,
                                children: [
                                  Text('By signing up, you accept our'),
                                  TextButton(
                                    onPressed: () {},
                                    style: TextButton.styleFrom(
                                      padding: EdgeInsets.only(left: 5),
                                      minimumSize: Size(0, 0),
                                    ),
                                    child: Text('Terms & Conditions'),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ],
                      ),
                      const Spacer(),
                      Padding(
                        padding: EdgeInsets.only(
                          bottom: MediaQuery.of(context).padding.bottom + 20,
                        ),
                        child: Column(
                          children: [
                            SizedBox(
                              width: double.infinity,
                              child: FilledButton(
                                onPressed: phone.text.length < 3
                                    ? null
                                    : () {
                                        onSubmit();
                                      },
                                style: FilledButton.styleFrom(
                                  // backgroundColor: phone.text.length < 3
                                  //     ? Colors.grey
                                  //     : Color(0XFF000A4A),
                                  backgroundColor: Color(0XFF000A4A),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(8),
                                  ),
                                ),
                                child: Text(
                                  'Next',
                                  style: TextStyle(
                                    color: Color(0XFFFFFFFF),
                                    fontSize: 15,
                                    height: 1.45,
                                    fontWeight: FontWeight.w400,
                                  ),
                                ),
                              ),
                            ),
                            SizedBox(height: 5),
                            Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Text(
                                  'Already have an account?',
                                  style: TextStyle(
                                    color: Color(0XFF4F4F4F),
                                    fontSize: 15,
                                    height: 1.45,
                                    fontWeight: FontWeight.w400,
                                  ),
                                ),
                                TextButton(
                                  onPressed: () {
                                    Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                        builder: (context) => LoginPage(),
                                      ),
                                    );
                                  },
                                  style: TextButton.styleFrom(
                                    padding: EdgeInsets.only(left: 5),
                                    //  tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                                    minimumSize: Size(0, 0),
                                  ),

                                  child: Text('Login here'),
                                ),
                              ],
                            ),
                            SizedBox(height: 10),
                            Text(
                              'v2.5.501',
                              style: TextStyle(
                                color: Color(0XFF000942),
                                fontSize: 15,
                                height: 1.45,
                                fontWeight: FontWeight.w400,
                              ),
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
