import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'login_page.dart';
import 'signup_page.dart';

class OnboardingPage extends StatefulWidget {
  const OnboardingPage({super.key});

  @override
  State<OnboardingPage> createState() => _OnboardingState();
}

class _OnboardingState extends State<OnboardingPage> {
  int _currentImageIndex = 0;

  @override
  Widget build(BuildContext context) {
    double screenWidth = MediaQuery.of(context).size.width;
    return Scaffold(
      extendBodyBehindAppBar: true,
      backgroundColor: Colors.white,
      appBar: AppBar(
        systemOverlayStyle: const SystemUiOverlayStyle(
          // Top Bar (Status Bar)
          statusBarColor: Colors.transparent,
          statusBarIconBrightness:
              Brightness.light, // White icons for dark blue background
          statusBarBrightness: Brightness.light, // For iOS (White icons)
          // Bottom Bar (Navigation Bar)
          systemNavigationBarColor: Colors.white, // Light grey
          systemNavigationBarIconBrightness:
              Brightness.dark, // Dark icons for light bar
        ),
        surfaceTintColor: Colors.transparent,
        backgroundColor: Colors.transparent,
        elevation: 0,
        automaticallyImplyLeading: false,
      ),
      body: Column(
        children: [
          CarouselSlider(
            options: CarouselOptions(
              height: MediaQuery.of(context).size.height * 0.6,
              viewportFraction: 1.0,
              autoPlay: true,
              autoPlayInterval: const Duration(seconds: 4),
              onPageChanged: (index, reason) {
                setState(() {
                  _currentImageIndex = index;
                });
              },
            ),
            items:
                [
                  'assets/images/caro.png',
                  'assets/images/caro2.png',
                  'assets/images/caro3.png',
                ].map((image) {
                  return Image.asset(
                    image,
                    //width: double.infinity,
                    width: screenWidth > 500 ? 420 : double.infinity,
                    fit: BoxFit.cover,
                  );
                }).toList(),
          ),

          // Image.asset(
          //   'assets/images/caro.png',
          //   width: double.infinity,
          //   fit: BoxFit.cover,
          // ),
          Expanded(
            child: LayoutBuilder(
              builder: (context, constraints) {
                return SingleChildScrollView(
                  child: Center(
                    child: ConstrainedBox(
                      constraints: BoxConstraints(
                        maxWidth: 420,
                        minHeight: constraints.maxHeight,
                      ),

                      child: Container(
                        color: Colors.white,

                        width: double.infinity,
                        child: Padding(
                          padding: EdgeInsets.symmetric(horizontal: 20),
                          child: Column(
                            children: [
                              Column(
                                children: [
                                  SizedBox(height: 10),
                                  Row(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: List.generate(3, (index) {
                                      return AnimatedContainer(
                                        duration: const Duration(
                                          milliseconds: 300,
                                        ),
                                        margin: const EdgeInsets.symmetric(
                                          horizontal: 4,
                                          vertical: 8,
                                        ),
                                        width: _currentImageIndex == index
                                            ? 24
                                            : 24,
                                        height: 5,
                                        decoration: BoxDecoration(
                                          color: _currentImageIndex == index
                                              ? const Color(0xFF000A4A)
                                              : Colors.grey.shade400,
                                          borderRadius: BorderRadius.circular(
                                            4,
                                          ),
                                        ),
                                      );
                                    }),
                                  ),

                                  SizedBox(height: 10),
                                  Column(
                                    children: [
                                      AnimatedContainer(
                                        duration: const Duration(
                                          milliseconds: 3,
                                        ),

                                        child: Text(
                                          _currentImageIndex == 0
                                              ? 'Spend your money easily without any complications'
                                              : _currentImageIndex == 1
                                              ? 'A super secure way to pay your bills'
                                              : _currentImageIndex == 2
                                              ? 'A virtual USD card for your payments'
                                              : '',
                                          textAlign: TextAlign.center,
                                          style: TextStyle(
                                            color: Color(0XFF120542),
                                            fontSize: 24,
                                            letterSpacing: 0,
                                            height: 1.35,
                                            //fontFamily: 'Poppins',
                                          ),
                                        ),
                                      ),

                                      SizedBox(height: 30),
                                      Text(
                                        'Receive funds sent to you in seconds.',
                                        style: TextStyle(
                                          color: Color(0XFF4C525E),
                                          fontSize: 14,
                                          letterSpacing: 0,
                                          height: 1.5,
                                          fontWeight: FontWeight.w400,
                                          fontFamily: 'Poppins',
                                        ),
                                      ),
                                    ],
                                  ),
                                  Container(
                                    padding: EdgeInsets.only(top: 20),
                                    child: Column(
                                      children: [
                                        SizedBox(
                                          width: screenWidth * 0.8,
                                          child: FilledButton(
                                            onPressed: () {
                                              Navigator.push(
                                                context,
                                                MaterialPageRoute(
                                                  builder: (context) =>
                                                      SignupPage(),
                                                ),
                                              );
                                            },
                                            style: FilledButton.styleFrom(
                                              backgroundColor: Color(
                                                0XFF000A4A,
                                              ),
                                              foregroundColor: Colors.white,
                                              padding: EdgeInsets.symmetric(
                                                vertical: 10,
                                              ),
                                              shape: RoundedRectangleBorder(
                                                borderRadius:
                                                    BorderRadiusGeometry.circular(
                                                      8,
                                                    ),
                                              ),
                                            ),
                                            child: Text(
                                              'Create an account ',
                                              style: TextStyle(
                                                fontWeight: FontWeight.w400,
                                                fontSize: 15,
                                                height: 1.45,
                                                letterSpacing: 0,
                                              ),
                                            ),
                                          ),
                                        ),
                                        SizedBox(height: 10),

                                        SizedBox(
                                          width: screenWidth * 0.8,
                                          child: OutlinedButton(
                                            onPressed: () {
                                              Navigator.push(
                                                context,
                                                MaterialPageRoute(
                                                  builder: (context) =>
                                                      LoginPage(),
                                                ),
                                              );
                                            },
                                            style: OutlinedButton.styleFrom(
                                              foregroundColor: Color(
                                                0XFF120542,
                                              ),
                                              backgroundColor: Colors.white,
                                              padding: EdgeInsets.symmetric(
                                                vertical: 10,
                                              ),
                                              shape: RoundedRectangleBorder(
                                                borderRadius:
                                                    BorderRadiusGeometry.circular(
                                                      8,
                                                    ),
                                              ),
                                              side: BorderSide(
                                                color: Color(0XFF120542),
                                                width: 1,
                                              ),
                                            ),

                                            child: Text(
                                              'I already have an account',
                                              style: TextStyle(
                                                fontWeight: FontWeight.w400,
                                                fontSize: 15,
                                                height: 1.45,
                                                letterSpacing: 0,
                                              ),
                                            ),
                                          ),
                                        ),
                                        SizedBox(height: 20),
                                      ],
                                    ),
                                  ),
                                ],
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
        ],
      ),
    );
  }
}
