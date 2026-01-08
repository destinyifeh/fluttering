import 'package:flutter/material.dart';

import 'onboarding_page.dart';

class WelcomePage extends StatelessWidget {
  const WelcomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: const Color(0XFF000A4A),
      height: double.infinity,
      width: double.infinity,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Container(
            padding: EdgeInsets.all(0),
            child: Text(
              'Square',
              style: TextStyle(color: Colors.white, fontSize: 36.0),
            ),
          ),
          IconButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => OnboardingPage()),
              );
            },
            icon: Image.asset(
              'assets/images/logo_square.png',
              fit: BoxFit.contain,
            ),
          ),
        ],
      ),
    );
  }
}
